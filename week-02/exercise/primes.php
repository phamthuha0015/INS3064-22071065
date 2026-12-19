<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 02 - Exercise C (Prime Numbers)
 * Date: 2026-12-19
 */


function isPrime(int $n): bool
{
    if ($n < 2) {
        return false;
    }
    for ($i = 2; $i <= sqrt($n); $i++) {
        if ($n % $i === 0) {
            return false;
        }
    }
    return true;
}


$primes = [];
for ($i = 1; $i <= 100; $i++) {
    if (isPrime($i)) {
        $primes[] = $i;
    }
}


$twin = [];
foreach ($primes as $p) {
    if (isPrime($p + 2)) {
        $twin[] = $p;
        $twin[] = $p + 2;
    }
}

$perRow = 5;
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Prime Numbers</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 30px; text-align: center; }
        h1 { color: #2c6fbb; }
        table { border-collapse: collapse; margin: 0 auto; background: #fff; }
        td { border: 1px solid #ccd3dc; padding: 12px 20px; font-size: 18px; }
        td.twin { color: #d62828; font-weight: bold; }
    </style>
</head>
<body>
    <h1>Prime Numbers from 1 to 100</h1>
    <p>Total primes found: <strong><?= count($primes) ?></strong></p>
    <table>
        <?php foreach (array_chunk($primes, $perRow) as $rowPrimes): ?>
            <tr>
                <?php foreach ($rowPrimes as $p): ?>
                    <td class="<?= in_array($p, $twin) ? 'twin' : '' ?>"><?= $p ?></td>
                <?php endforeach; ?>
            </tr>
        <?php endforeach; ?>
    </table>
    <p style="color:#d62828;">Red numbers are twin primes (for example 3 and 5, 11 and 13).</p>
</body>
</html>