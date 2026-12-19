<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 03 - Homework 03 (survey.php)
 * Date: 2026-12-19
 */
session_start();


if (!isset($_SESSION['registration'])) {
    header('Location: register.php');
    exit;
}

$languages = ['PHP', 'JavaScript', 'Python', 'Java', 'C++', 'Other'];
$levels    = ['Beginner', 'Intermediate', 'Advanced'];
$interestOptions = ['Web Development', 'Mobile Apps', 'Data Science', 'Cybersecurity', 'AI/ML', 'Game Development'];

$errors = [];
$postedInterests = $_POST['interests'] ?? [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $language = $_POST['language'] ?? '';
    $level    = $_POST['level'] ?? '';

    if (!in_array($language, $languages, true)) {
        $errors['language'] = 'Please choose a language.';
    }
    if (!in_array($level, $levels, true)) {
        $errors['level'] = 'Please choose your experience level.';
    }
    if (empty($postedInterests)) {
        $errors['interests'] = 'Select at least one interest.';
    }

    
    if (empty($errors)) {
        $_SESSION['survey'] = [
            'language'  => $language,
            'level'     => $level,
            'interests' => $postedInterests,
        ];
        header('Location: summary.php');
        exit;
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Survey</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #eef2f7; padding: 30px; }
        .card { background: #fff; max-width: 480px; margin: auto; padding: 25px; border-radius: 8px; box-shadow: 0 1px 4px rgba(0,0,0,.15); }
        h1 { color: #2c6fbb; margin-top: 0; }
        label.title { display: block; margin-top: 14px; font-weight: bold; }
        select { width: 100%; padding: 8px; border: 1px solid #ccd3dc; border-radius: 4px; }
        .opt { display: block; margin: 4px 0; }
        .error { color: #d62828; font-size: 14px; margin-top: 3px; }
        button { margin-top: 18px; background: #2c6fbb; color: #fff; border: 0; padding: 10px 20px; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
<div class="card">
    <h1>Step 2: Survey</h1>
    <p>Hello, <?= htmlspecialchars($_SESSION['registration']['name']) ?>!</p>
    <form method="post" action="">
        <label class="title">Favorite Programming Language</label>
        <select name="language">
            <option value="">-- Select --</option>
            <?php foreach ($languages as $l): ?>
                <option value="<?= $l ?>" <?= (($_POST['language'] ?? '') === $l) ? 'selected' : '' ?>><?= $l ?></option>
            <?php endforeach; ?>
        </select>
        <?php if (isset($errors['language'])): ?><div class="error"><?= $errors['language'] ?></div><?php endif; ?>

        <label class="title">Experience Level</label>
        <?php foreach ($levels as $lv): ?>
            <label class="opt">
                <input type="radio" name="level" value="<?= $lv ?>" <?= (($_POST['level'] ?? '') === $lv) ? 'checked' : '' ?>>
                <?= $lv ?>
            </label>
        <?php endforeach; ?>
        <?php if (isset($errors['level'])): ?><div class="error"><?= $errors['level'] ?></div><?php endif; ?>

        <label class="title">Interests</label>
        <?php foreach ($interestOptions as $i): ?>
            <label class="opt">
                <input type="checkbox" name="interests[]" value="<?= $i ?>" <?= in_array($i, $postedInterests) ? 'checked' : '' ?>>
                <?= $i ?>
            </label>
        <?php endforeach; ?>
        <?php if (isset($errors['interests'])): ?><div class="error"><?= $errors['interests'] ?></div><?php endif; ?>

        <button type="submit">Finish</button>
    </form>
</div>
</body>
</html>