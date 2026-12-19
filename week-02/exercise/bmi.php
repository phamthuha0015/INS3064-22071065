<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 02 - Exercise A (BMI Calculator)
 * Date: 2026-12-19
 */


function calculateBmi(float $height, float $weight): float
{
    return round($weight / ($height * $height), 2);
}


function bmiCategory(float $bmi): string
{
    if ($bmi < 18.5) {
        return "Underweight";
    } elseif ($bmi < 25.0) {
        return "Normal weight";
    } elseif ($bmi < 30.0) {
        return "Overweight";
    } else {
        return "Obese";
    }
}


$height = 1.60;
$weight = 52;
$bmi = calculateBmi($height, $weight);
$category = bmiCategory($bmi);


$tests = [
    ['height' => 1.75, 'weight' => 50],
    ['height' => 1.65, 'weight' => 60],
    ['height' => 1.70, 'weight' => 80],
    ['height' => 1.68, 'weight' => 95],
];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>BMI Calculator</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 30px; }
        .card { background: #fff; max-width: 550px; margin: 0 auto 20px; padding: 20px; border-radius: 8px; }
        h1, h2 { color: #2c6fbb; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccd3dc; padding: 8px; text-align: center; }
        th { background: #2c6fbb; color: #fff; }
    </style>
</head>
<body>
    <div class="card">
        <h1>BMI Calculator</h1>
        <p>Height: <?= $height ?> m</p>
        <p>Weight: <?= $weight ?> kg</p>
        <p>BMI: <strong><?= $bmi ?></strong></p>
        <p>Category: <strong><?= $category ?></strong></p>
    </div>

    <div class="card">
        <h2>Test cases (bonus)</h2>
        <table>
            <tr><th>Height (m)</th><th>Weight (kg)</th><th>BMI</th><th>Category</th></tr>
            <?php foreach ($tests as $t): ?>
                <?php $b = calculateBmi($t['height'], $t['weight']); ?>
                <tr>
                    <td><?= $t['height'] ?></td>
                    <td><?= $t['weight'] ?></td>
                    <td><?= $b ?></td>
                    <td><?= bmiCategory($b) ?></td>
                </tr>
            <?php endforeach; ?>
        </table>
    </div>
</body>
</html>