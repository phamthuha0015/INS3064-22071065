<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 01 - Homework 01 (Portfolio)
 * Date: 2026-12-19
 */


$fullName  = "Pham Thi Thu Ha";
$studentId = "22071065";
$bio = "I am an Information Systems student at VNU International School. "
     . "I enjoy building web applications. I am currently learning PHP and MySQL.";


$education = [
    ["school" => "Your High School Name", "years" => "2019 - 2022"],
    ["school" => "VNU International School", "years" => "2022 - present"],
];


$skills = [
    "HTML/CSS" => "Intermediate",
    "PHP"      => "Beginner",
    "SQL"      => "Beginner",
    "Git"      => "Beginner",
];


$hobbies = ["Reading", "Listening to music", "Traveling"];


$headline = "Hi, I'm $fullName";
$idLine   = "Student ID: " . $studentId;
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Portfolio - <?= $fullName ?></title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #eef2f7; margin: 0; color: #333; }
        header { background: #2c6fbb; color: #fff; text-align: center; padding: 30px 10px; }
        .photo { width: 100px; height: 100px; border-radius: 50%; background: #cfd8e3;
                 margin: 0 auto 10px; line-height: 100px; font-size: 40px; }
        main { max-width: 700px; margin: 20px auto; padding: 0 15px; }
        section { background: #fff; border-radius: 8px; padding: 15px 20px; margin-bottom: 15px;
                  box-shadow: 0 1px 4px rgba(0,0,0,.1); }
        h2 { color: #2c6fbb; margin-top: 0; }
        footer { text-align: center; color: #777; padding: 15px; }
    </style>
</head>
<body>
    <header>
        <div class="photo">👤</div>
        <h1><?= $headline ?></h1>
        <p><?= $idLine ?></p>
    </header>

    <main>
        <section>
            <h2>About me</h2>
            <p><?= $bio ?></p>
        </section>

        <section>
            <h2>🎓 Education</h2>
            <ul>
                <?php foreach ($education as $e): ?>
                    <li><?= $e["school"] ?> (<?= $e["years"] ?>)</li>
                <?php endforeach; ?>
            </ul>
        </section>

        <section>
            <h2>💻 Skills</h2>
            <ul>
                <?php foreach ($skills as $skill => $level): ?>
                    <li><?= $skill ?>: <strong><?= $level ?></strong></li>
                <?php endforeach; ?>
            </ul>
        </section>

        <section>
            <h2>⭐ Hobbies</h2>
            <ul>
                <?php foreach ($hobbies as $h): ?>
                    <li><?= $h ?></li>
                <?php endforeach; ?>
            </ul>
        </section>
    </main>

    <footer>Last updated: <?= date('d M Y, H:i') ?></footer>
</body>
</html>