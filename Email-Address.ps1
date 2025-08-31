$FirstName = "John"
$LastName = "Doe"
$Domain = "example.com"
$EmailAddress = $FirstName.TrimStart().Substring(0,1).ToLower() + $($LastName.Trim().ToLower()) + '@' + $Domain
Write-Output "Generated Email Address: $EmailAddress"