<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Date: 2026-12-19
 */


$hour = (int) date("G");

// Choose greeting and background color based on the hour
if ($hour >= 5 && $hour < 12) {
    $greeting = "Good Morning! ☀️";
    $bg = "#fff59d";
} elseif ($hour >= 12 && $hour < 18) {
    $greeting = "Good Afternoon! 🌤️";
    $bg = "#ffcc80";
} elseif ($hour >= 18 && $hour < 22) {
    $greeting = "Good Evening! 🌅";
    $bg = "#ce93d8";
} else {
    $greeting = "Good Night! 🌙";
    $bg = "#1a237e";
}
$textColor = ($hour >= 22 || $hour < 5) ? "#fff" : "#222";
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Greeting</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding-top: 100px;
               background: <?php echo $bg; ?>; color: <?php echo $textColor; ?>; }
    </style>
</head>
<body>
    <h1><?php echo $greeting; ?></h1>
    <p>Current hour: <?php echo $hour; ?></p>
</body>
</html>