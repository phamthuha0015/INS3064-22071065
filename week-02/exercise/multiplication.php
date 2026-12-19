<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 02 - Exercise B (Multiplication Table)
 * Date: 2026-12-19
 */


$max = 9;


function isPerfectSquare(int $n): bool
{
    $root = (int) sqrt($n);
    return $root * $root === $n;
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Multiplication Table</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 30px; }
        h1 { text-align: center; color: #2c6fbb; }
        table { border-collapse: collapse; margin: 0 auto; background: #fff; }
        th, td { border: 1px solid #ccd3dc; padding: 8px 12px; text-align: center; }
        th { background: #2c6fbb; color: #fff; }
        tr:nth-child(even) td { background: #eef3fa; }
        td.special { background: #ffe08a !important; font-weight: bold; }
        p { text-align: center; }
    </style>
</head>
<body>
    <h1>Multiplication Table (2 to <?= $max ?>)</h1>
    <table>
        <tr>
            <th>x</th>
            <?php for ($col = 2; $col <= $max; $col++): ?>
                <th><?= $col ?></th>
            <?php endfor; ?>
        </tr>
        <?php for ($row = 1; $row <= 10; $row++): ?>
            <tr>
                <th><?= $row ?></th>
                <?php for ($col = 2; $col <= $max; $col++): ?>
                    <?php
                    $result = $row * $col;
                    $class = ($result % 10 === 0 || isPerfectSquare($result)) ? 'special' : '';
                    ?>
                    <td class="<?= $class ?>"><?= "$col × $row = $result" ?></td>
                <?php endfor; ?>
            </tr>
        <?php endfor; ?>
    </table>
    <p>Highlighted: multiples of 10 and perfect squares.</p>
</body>
</html>