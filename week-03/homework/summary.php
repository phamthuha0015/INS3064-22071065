<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 03 - Homework 03 (summary.php)
 * Date: 2026-12-19
 */
session_start();


if (isset($_GET['action']) && $_GET['action'] === 'restart') {
    session_unset();
    session_destroy();
    header('Location: register.php');
    exit;
}


if (!isset($_SESSION['registration']) || !isset($_SESSION['survey'])) {
    header('Location: register.php');
    exit;
}

$reg    = $_SESSION['registration'];
$survey = $_SESSION['survey'];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Summary</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #eef2f7; padding: 30px; }
        .card { background: #fff; max-width: 480px; margin: auto; padding: 25px; border-radius: 8px; box-shadow: 0 1px 4px rgba(0,0,0,.15); }
        h1 { color: #2c6fbb; margin-top: 0; }
        h2 { color: #2c6fbb; font-size: 18px; border-bottom: 1px solid #ccd3dc; padding-bottom: 4px; }
        table { width: 100%; border-collapse: collapse; }
        td { padding: 6px 4px; }
        td:first-child { font-weight: bold; width: 40%; }
        .thanks { background: #e6f6ea; color: #1b8a3a; padding: 12px; border-radius: 4px; margin-bottom: 10px; }
        a.btn { display: inline-block; margin-top: 18px; background: #d62828; color: #fff; padding: 10px 20px; border-radius: 4px; text-decoration: none; }
    </style>
</head>
<body>
<div class="card">
    <h1>Summary</h1>
    <div class="thanks">Thank you, <strong><?= htmlspecialchars($reg['name']) ?></strong>! Your answers were saved.</div>

    <h2>Registration</h2>
    <table>
        <tr><td>Full name</td><td><?= htmlspecialchars($reg['name']) ?></td></tr>
        <tr><td>Email</td><td><?= htmlspecialchars($reg['email']) ?></td></tr>
        <tr><td>Age</td><td><?= (int) $reg['age'] ?></td></tr>
        <tr><td>Gender</td><td><?= htmlspecialchars($reg['gender']) ?></td></tr>
    </table>

    <h2>Survey</h2>
    <table>
        <tr><td>Favorite language</td><td><?= htmlspecialchars($survey['language']) ?></td></tr>
        <tr><td>Experience level</td><td><?= htmlspecialchars($survey['level']) ?></td></tr>
        <tr><td>Interests</td><td><?= htmlspecialchars(implode(', ', $survey['interests'])) ?></td></tr>
    </table>

    <a class="btn" href="summary.php?action=restart">Start Over</a>
</div>
</body>
</html>