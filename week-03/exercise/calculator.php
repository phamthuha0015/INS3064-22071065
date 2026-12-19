<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 03 - Exercise B (Calculator Form)
 * Date: 2026-12-19
 */
$errors = [];
$result = null;


$symbols = ['add' => '+', 'sub' => '−', 'mul' => '×', 'div' => '÷'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $n1 = trim($_POST['num1'] ?? '');
    $n2 = trim($_POST['num2'] ?? '');
    $op = $_POST['op'] ?? 'add';

    if (!is_numeric($n1) || !is_numeric($n2)) {
        $errors[] = 'Both inputs must be numbers.';
    } elseif (!isset($symbols[$op])) {
        $errors[] = 'Invalid operation.';
    } elseif ($op === 'div' && (float) $n2 == 0) {
        $errors[] = 'Division by zero is not allowed.';
    } else {
        $a = (float) $n1;
        $b = (float) $n2;
        $value = match ($op) {
            'add' => $a + $b,
            'sub' => $a - $b,
            'mul' => $a * $b,
            'div' => $a / $b,
        };
        $result = "$a {$symbols[$op]} $b = " . round($value, 4);
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Calculator Form</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 30px; }
        .card { background: #fff; max-width: 420px; margin: auto; padding: 20px; border-radius: 8px; }
        h1 { color: #2c6fbb; }
        input, select { padding: 8px; margin: 6px 0; width: 100%; box-sizing: border-box; }
        .ok { background: #e6f6ea; color: #1b6b30; padding: 12px; border-radius: 4px; font-size: 20px; text-align: center; }
        .err { background: #fdeaea; color: #a11d1d; padding: 12px; border-radius: 4px; }
        button { background: #2c6fbb; color: #fff; border: 0; padding: 10px 20px; border-radius: 4px; cursor: pointer; margin-top: 8px; }
    </style>
</head>
<body>
<div class="card">
    <h1>Calculator</h1>
    <?php if ($result !== null): ?><div class="ok"><?= htmlspecialchars($result) ?></div><?php endif; ?>
    <?php foreach ($errors as $e): ?><div class="err"><?= htmlspecialchars($e) ?></div><?php endforeach; ?>

    <form method="post" action="">
        <input type="text" name="num1" placeholder="Number 1" value="<?= htmlspecialchars($_POST['num1'] ?? '') ?>">
        <select name="op">
            <?php foreach ($symbols as $key => $sym): ?>
                <option value="<?= $key ?>" <?= (($_POST['op'] ?? 'add') === $key) ? 'selected' : '' ?>><?= $sym ?></option>
            <?php endforeach; ?>
        </select>
        <input type="text" name="num2" placeholder="Number 2" value="<?= htmlspecialchars($_POST['num2'] ?? '') ?>">
        <button type="submit">Calculate</button>
    </form>
</div>
</body>
</html>