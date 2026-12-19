<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 03 - Homework 03 (register.php)
 * Date: 2026-12-19
 */
session_start();

$errors = [];


if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name     = trim($_POST['name'] ?? '');
    $email    = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';
    $confirm  = $_POST['confirm'] ?? '';
    $age      = trim($_POST['age'] ?? '');
    $gender   = $_POST['gender'] ?? '';

  
    if ($name === '') {
        $errors['name'] = 'Full name is required.';
    }
    if ($email === '') {
        $errors['email'] = 'Email is required.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors['email'] = 'Email format is not valid.';
    }
    if (strlen($password) < 6) {
        $errors['password'] = 'Password must be at least 6 characters.';
    }
    if ($confirm !== $password) {
        $errors['confirm'] = 'Passwords do not match.';
    }
    if (!is_numeric($age) || $age < 10 || $age > 100) {
        $errors['age'] = 'Age must be a number between 10 and 100.';
    }
    if (!in_array($gender, ['Male', 'Female', 'Other'], true)) {
        $errors['gender'] = 'Please select a gender.';
    }

    
    if (empty($errors)) {
        $_SESSION['registration'] = [
            'name'   => $name,
            'email'  => $email,
            'age'    => (int) $age,
            'gender' => $gender,
        ];
        header('Location: survey.php');
        exit;
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Register</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #eef2f7; padding: 30px; }
        .card { background: #fff; max-width: 480px; margin: auto; padding: 25px; border-radius: 8px; box-shadow: 0 1px 4px rgba(0,0,0,.15); }
        h1 { color: #2c6fbb; margin-top: 0; }
        label { display: block; margin-top: 12px; font-weight: bold; }
        input[type=text], input[type=email], input[type=password], input[type=number] {
            width: 100%; padding: 8px; box-sizing: border-box; border: 1px solid #ccd3dc; border-radius: 4px; }
        .error { color: #d62828; font-size: 14px; margin-top: 3px; }
        .radio label { display: inline; font-weight: normal; margin-right: 12px; }
        button { margin-top: 18px; background: #2c6fbb; color: #fff; border: 0; padding: 10px 20px; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
<div class="card">
    <h1>Step 1: Registration</h1>
    <form method="post" action="">
        <label>Full Name</label>
        <input type="text" name="name" value="<?= htmlspecialchars($_POST['name'] ?? '') ?>">
        <?php if (isset($errors['name'])): ?><div class="error"><?= $errors['name'] ?></div><?php endif; ?>

        <label>Email</label>
        <input type="email" name="email" value="<?= htmlspecialchars($_POST['email'] ?? '') ?>">
        <?php if (isset($errors['email'])): ?><div class="error"><?= $errors['email'] ?></div><?php endif; ?>

        <label>Password</label>
        <input type="password" name="password">
        <?php if (isset($errors['password'])): ?><div class="error"><?= $errors['password'] ?></div><?php endif; ?>

        <label>Confirm Password</label>
        <input type="password" name="confirm">
        <?php if (isset($errors['confirm'])): ?><div class="error"><?= $errors['confirm'] ?></div><?php endif; ?>

        <label>Age</label>
        <input type="number" name="age" value="<?= htmlspecialchars($_POST['age'] ?? '') ?>">
        <?php if (isset($errors['age'])): ?><div class="error"><?= $errors['age'] ?></div><?php endif; ?>

        <label>Gender</label>
        <div class="radio">
            <?php foreach (['Male', 'Female', 'Other'] as $g): ?>
                <label>
                    <input type="radio" name="gender" value="<?= $g ?>" <?= (($_POST['gender'] ?? '') === $g) ? 'checked' : '' ?>>
                    <?= $g ?>
                </label>
            <?php endforeach; ?>
        </div>
        <?php if (isset($errors['gender'])): ?><div class="error"><?= $errors['gender'] ?></div><?php endif; ?>

        <button type="submit">Next</button>
    </form>
</div>
</body>
</html>