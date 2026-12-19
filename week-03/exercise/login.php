<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 03 - Exercise C (Login Form)
 * Date: 2026-12-19
 */
session_start();


$validUser = "admin";
$validPass = "123456";
$maxAttempts = 3;


if (isset($_GET['reset'])) {
    $_SESSION['attempts'] = 0;
    header('Location: login.php');
    exit;
}

if (!isset($_SESSION['attempts'])) {
    $_SESSION['attempts'] = 0;
}

$message = '';
$type = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if ($_SESSION['attempts'] >= $maxAttempts) {
        $message = 'Account locked. Too many failed attempts.';
        $type = 'err';
    } else {
        $user = $_POST['username'] ?? '';
        $pass = $_POST['password'] ?? '';
        if ($user === $validUser && $pass === $validPass) {
            $_SESSION['attempts'] = 0;
            $message = 'Login successful! Welcome, ' . htmlspecialchars($user) . '.';
            $type = 'ok';
        } else {
            $_SESSION['attempts']++;
            $left = $maxAttempts - $_SESSION['attempts'];
            $message = $left > 0
                ? "Wrong username or password. You have $left attempt(s) left."
                : 'Account locked. Too many failed attempts.';
            $type = 'err';
        }
    }
}
$locked = $_SESSION['attempts'] >= $maxAttempts;
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login Form</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 30px; }
        .card { background: #fff; max-width: 380px; margin: auto; padding: 20px; border-radius: 8px; }
        h1 { color: #2c6fbb; }
        input { padding: 8px; margin: 6px 0; width: 100%; box-sizing: border-box; }
        .ok { background: #e6f6ea; color: #1b6b30; padding: 10px; border-radius: 4px; }
        .err { background: #fdeaea; color: #a11d1d; padding: 10px; border-radius: 4px; }
        button { background: #2c6fbb; color: #fff; border: 0; padding: 10px 20px; border-radius: 4px; cursor: pointer; }
        button:disabled, input:disabled { background: #ddd; cursor: not-allowed; }
    </style>
</head>
<body>
<div class="card">
    <h1>Login</h1>
    <?php if ($message !== ''): ?><div class="<?= $type ?>"><?= $message ?></div><?php endif; ?>
    <p>Failed attempts: <?= $_SESSION['attempts'] ?> / <?= $maxAttempts ?></p>
    <form method="post" action="">
        <input type="text" name="username" placeholder="Username" <?= $locked ? 'disabled' : '' ?>>
        <input type="password" name="password" placeholder="Password" <?= $locked ? 'disabled' : '' ?>>
        <button type="submit" <?= $locked ? 'disabled' : '' ?>>Login</button>
    </form>
    <p><a href="login.php?reset=1">Reset Attempts</a></p>
</div>
</body>
</html>