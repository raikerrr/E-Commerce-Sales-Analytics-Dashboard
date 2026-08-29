$rawCsvPath = "..\data\sales_transactions.csv"
$cleanCsvPath = "..\data\clean_sales_transactions.csv"
$kpisPath = "..\data\vw_executive_kpis.csv"
$monthlyPath = "..\data\vw_monthly_revenue_trend.csv"
$productPath = "..\data\vw_product_performance.csv"
$customerPath = "..\data\vw_customer_segmentation.csv"
$returnRatesPath = "..\data\vw_category_return_rates.csv"

Write-Host "1. Reading Raw Data..."
$rawData = Import-Csv $rawCsvPath

Write-Host "2. Cleaning Data (Removing Duplicates & Fixing Null Revenue)..."
# Deduplicate by picking the first occurrence of each transaction_id
$cleanData = $rawData | Group-Object transaction_id | ForEach-Object { $_.Group[0] }

# Fix Missing Revenue
foreach ($row in $cleanData) {
    if ([string]::IsNullOrWhiteSpace($row.revenue)) {
        $row.revenue = [math]::Round([double]$row.quantity * [double]$row.price, 2)
    } else {
        $row.revenue = [math]::Round([double]$row.revenue, 2)
    }
}

$cleanData | Export-Csv $cleanCsvPath -NoTypeInformation
Write-Host "   -> Saved Cleaned Data: $cleanCsvPath"

Write-Host "3. Generating vw_executive_kpis..."
$completedSales = $cleanData | Where-Object { $_.status -eq 'Completed' }
$totalRev = ($completedSales | Measure-Object -Property revenue -Sum).Sum
$totalOrders = ($completedSales | Group-Object transaction_id).Count
$uniqueCustomers = ($completedSales | Group-Object customer_id).Count
$avgOrderValue = $totalRev / $totalOrders

[PSCustomObject]@{
    total_revenue = $totalRev
    total_orders = $totalOrders
    avg_order_value = [math]::Round($avgOrderValue, 2)
    unique_customers = $uniqueCustomers
} | Export-Csv $kpisPath -NoTypeInformation

Write-Host "4. Generating vw_monthly_revenue_trend..."
$completedSales | Group-Object { [datetime]::ParseExact($_.transaction_date, 'yyyy-MM-dd', $null).ToString('yyyy-MM') } | ForEach-Object {
    [PSCustomObject]@{
        month = $_.Name + "-01"
        monthly_revenue = ($_.Group | Measure-Object -Property revenue -Sum).Sum
        total_sales = $_.Group.Count
    }
} | Sort-Object month | Export-Csv $monthlyPath -NoTypeInformation

Write-Host "5. Generating vw_product_performance..."
$completedSales | Group-Object product_name, category | ForEach-Object {
    [PSCustomObject]@{
        product_name = $_.Group[0].product_name
        category = $_.Group[0].category
        total_units_sold = ($_.Group | Measure-Object -Property quantity -Sum).Sum
        total_revenue = ($_.Group | Measure-Object -Property revenue -Sum).Sum
    }
} | Sort-Object total_revenue -Descending | Export-Csv $productPath -NoTypeInformation

Write-Host "6. Generating vw_customer_segmentation..."
$completedSales | Group-Object customer_id | ForEach-Object {
    $totalSpent = ($_.Group | Measure-Object -Property revenue -Sum).Sum
    $segment = if ($totalSpent -gt 2000) { 'High Value' } elseif ($totalSpent -ge 500) { 'Medium Value' } else { 'Low Value' }
    
    [PSCustomObject]@{
        customer_id = $_.Name
        last_purchase_date = ($_.Group | Sort-Object transaction_date -Descending)[0].transaction_date
        total_purchases = $_.Group.Count
        total_spent = $totalSpent
        customer_segment = $segment
    }
} | Export-Csv $customerPath -NoTypeInformation

Write-Host "7. Generating vw_category_return_rates..."
$cleanData | Group-Object category | ForEach-Object {
    $totalOrders = $_.Group.Count
    $failedOrders = ($_.Group | Where-Object { $_.status -in @('Returned', 'Canceled') }).Count
    $returnRate = ($failedOrders * 100.0) / $totalOrders
    
    [PSCustomObject]@{
        category = $_.Name
        failed_orders = $failedOrders
        total_orders = $totalOrders
        return_rate_percentage = [math]::Round($returnRate, 2)
    }
} | Sort-Object return_rate_percentage -Descending | Export-Csv $returnRatesPath -NoTypeInformation

Write-Host "Processing Complete! All files are ready for Power BI."
