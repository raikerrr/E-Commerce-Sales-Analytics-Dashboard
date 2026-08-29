$OutputFile = "..\data\sales_transactions.csv"
$NumRecords = 50000

$Categories = @("Electronics", "Clothing", "Home & Kitchen", "Sports", "Books")
$Products = @{
    "Electronics" = @(@("Laptop", 1200.00), @("Smartphone", 800.00), @("Headphones", 150.00), @("Monitor", 300.00))
    "Clothing" = @(@("T-Shirt", 20.00), @("Jeans", 50.00), @("Jacket", 100.00), @("Sneakers", 80.00))
    "Home & Kitchen" = @(@("Coffee Maker", 60.00), @("Blender", 40.00), @("Vacuum Cleaner", 200.00))
    "Sports" = @(@("Yoga Mat", 25.00), @("Dumbbells", 45.00), @("Tennis Racket", 120.00))
    "Books" = @(@("Fiction Novel", 15.00), @("Business Guide", 25.00), @("Cookbook", 30.00))
}
$Statuses = @("Completed", "Completed", "Completed", "Completed", "Completed", "Returned", "Canceled")

$StartDate = [datetime]"2023-01-01"
$EndDate = [datetime]"2023-12-31"
$DaysRange = ($EndDate - $StartDate).Days

Write-Host "Generating $NumRecords records... This may take a minute or two."

# Use a StreamWriter for faster file writing
$stream = [System.IO.StreamWriter]::new((Resolve-Path "..\data").Path + "\sales_transactions.csv")
$stream.WriteLine("transaction_id,customer_id,product_name,category,transaction_date,quantity,price,revenue,status")

$Random = New-Object System.Random

for ($i = 0; $i -lt $NumRecords; $i++) {
    $TransactionId = [guid]::NewGuid().ToString()
    $CustomerId = $Random.Next(1000, 5000)
    
    $Category = $Categories[$Random.Next($Categories.Length)]
    $ProductArr = $Products[$Category]
    $Product = $ProductArr[$Random.Next($ProductArr.Length)]
    $ProductName = $Product[0]
    $BasePrice = $Product[1]
    
    # 0.9 to 1.1 multiplier
    $Multiplier = 0.9 + ($Random.NextDouble() * 0.2)
    $Price = [math]::Round($BasePrice * $Multiplier, 2)
    $Quantity = $Random.Next(1, 6)
    
    $Revenue = $Price * $Quantity
    
    # Inject 1% missing revenue
    if ($Random.Next(100) -lt 1) {
        $RevenueStr = ""
    } else {
        $RevenueStr = $Revenue
    }
    
    $RandomDays = $Random.Next(0, $DaysRange)
    $TransactionDate = $StartDate.AddDays($RandomDays).ToString("yyyy-MM-dd")
    
    $Status = $Statuses[$Random.Next($Statuses.Length)]
    
    $Line = "$TransactionId,$CustomerId,$ProductName,$Category,$TransactionDate,$Quantity,$Price,$RevenueStr,$Status"
    $stream.WriteLine($Line)
    
    # Inject 2% duplicates (write the same line again)
    if ($Random.Next(100) -lt 2) {
        $stream.WriteLine($Line)
    }
    
    if ($i % 5000 -eq 0 -and $i -gt 0) {
        Write-Host "Generated $i records..."
    }
}

$stream.Close()
Write-Host "Done! Data saved to data\sales_transactions.csv"
