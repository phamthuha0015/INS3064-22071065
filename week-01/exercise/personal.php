<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Date: 2026-12-19
 */


$name = "Pham Thi Thu Ha";
$age = 20;
$hobbies = ["Reading", "Listening to music", "Traveling"];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Personal Information</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 30px; }
        .card { background: #fff; max-width: 500px; margin: auto; padding: 20px; border-radius: 8px; }
        h1 { color: #2c6fbb; }
    </style>
</head>
<body>
    <div class="card">
        <h1>My Personal Info</h1>
        <p>Name: <?php echo $name; ?></p>
        <p>Age: <?php echo $age; ?></p>
        <h3>Hobbies</h3>
        <ul>
            <?php foreach ($hobbies as $hobby): ?>
                <li><?php echo $hobby; ?></li>
            <?php endforeach; ?>
        </ul>
        <p>Date: <?php echo date("d M Y"); ?></p>
        <p>Time: <?php echo date("H:i:s"); ?></p>
    </div>
</body>
</html>