<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 03 - Exercise A (Contact Form)
 * Date: 2026-12-19
 */
$errors = [];
$success = false;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name    = trim($_POST['name'] ?? '');
    $email   = trim($_POST['email'] ?? '');
    $phone   = trim($_POST['phone'] ?? '');
    $message = trim($_POST['message'] ?? '');

    if ($name === '' || strlen($name) < 2) {
        $errors[] = 'Full name is required (at least 2 characters).';
    }
    if ($email === '') {
        $errors[] = 'Email is required.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Email format is not valid.';
    }
    if ($phone === '') {
        $errors[] = 'Phone number is required.';
    } elseif (!preg_match('/^[0-9]{10,11}$/', $phone)) {
        $errors[] = 'Phone must contain 10 to 11 digits.';
    }
    if ($message === '' || strlen($message) < 10) {
        $errors[] = 'Message is required (at least 10 characters).';
    }

    if (empty($errors)) {
        $success = true;
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Contact Form</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 30px; }
        .card { background: #fff; max-width: 500px; margin: auto; padding: 20px; border-radius: 8px; }
        h1 { color: #2c6fbb; }
        label { display: block; margin-top: 10px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; box-sizing: border-box; border: 1px solid #ccd3dc; border-radius: 4px; }
        .ok { background: #e6f6ea; border: 1px solid #1b8a3a; color: #1b6b30; padding: 12px; border-radius: 4px; margin-bottom: 12px; }
        .err { background: #fdeaea; border: 1px solid #d62828; color: #a11d1d; padding: 12px; border-radius: 4px; margin-bottom: 12px; }
        button { margin-top: 14px; background: #2c6fbb; color: #fff; border: 0; padding: 10px 20px; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
<div class="card">
    <h1>Contact Us</h1>

    <?php if ($success): ?>
        <div class="ok">
            <strong>Message sent successfully!</strong>
            <p>Name: <?= htmlspecialchars($name) ?></p>
            <p>Email: <?= htmlspecialchars($email) ?></p>
            <p>Phone: <?= htmlspecialchars($phone) ?></p>
            <p>Message: <?= htmlspecialchars($message) ?></p>
        </div>
    <?php endif; ?>

    <?php if (!empty($errors)): ?>
        <div class="err">
            <ul>
                <?php foreach ($errors as $e): ?><li><?= htmlspecialchars($e) ?></li><?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>

    <form method="post" action="">
        <label>Full Name</label>
        <input type="text" name="name" value="<?= htmlspecialchars($_POST['name'] ?? '') ?>">
        <label>Email</label>
        <input type="text" name="email" value="<?= htmlspecialchars($_POST['email'] ?? '') ?>">
        <label>Phone Number</label>
        <input type="text" name="phone" value="<?= htmlspecialchars($_POST['phone'] ?? '') ?>">
        <label>Message</label>
        <textarea name="message" rows="4"><?= htmlspecialchars($_POST['message'] ?? '') ?></textarea>
        <button type="submit">Send</button>
    </form>
</div>
</body>
</html>