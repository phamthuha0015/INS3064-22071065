<?php
/*
 * Name: Pham Thi Thu Ha
 * Student ID: 22071065
 * Assignment: Week 02 - Homework 02 (Grade Calculator)
 * Date: 2026-12-19
 */


$students = [
    ['name' => 'Alice Nguyen', 'scores' => [85, 92, 78, 90]],
    ['name' => 'Bob Tran',     'scores' => [70, 65, 80, 72]],
    ['name' => 'Chi Le',       'scores' => [100, 100, 100, 100]], 
    ['name' => 'Dung Pham',    'scores' => [0, 0, 0, 0]],         
    ['name' => 'Emi Hoang',    'scores' => [75, 75, 75, 75]],     
    ['name' => 'Giang Vo',     'scores' => [90, 90, 90, 90]],     
];


function calculateAverage(array $scores): float
{
    $sum = 0;
    foreach ($scores as $score) {
        $sum += $score;
    }
    return round($sum / count($scores), 1);
}


function findHighest(array $scores): int
{
    $max = $scores[0];
    for ($i = 1; $i < count($scores); $i++) {
        if ($scores[$i] > $max) {
            $max = $scores[$i];
        }
    }
    return $max;
}


function findLowest(array $scores): int
{
    $min = $scores[0];
    for ($i = 1; $i < count($scores); $i++) {
        if ($scores[$i] < $min) {
            $min = $scores[$i];
        }
    }
    return $min;
}


function assignGrade(float $average): string
{
    if ($average >= 90) {
        return 'A';
    } elseif ($average >= 80) {
        return 'B';
    } elseif ($average >= 70) {
        return 'C';
    } elseif ($average >= 60) {
        return 'D';
    } else {
        return 'F';
    }
}


$results = [];
foreach ($students as $student) {
    $average = calculateAverage($student['scores']);
    $results[] = [
        'name'    => $student['name'],
        'scores'  => $student['scores'],
        'average' => $average,
        'highest' => findHighest($student['scores']),
        'lowest'  => findLowest($student['scores']),
        'grade'   => assignGrade($average),
    ];
}


usort($results, function ($a, $b) {
    return $b['average'] <=> $a['average'];
});
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Grade Calculator</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #eef2f7; margin: 0; padding: 30px; color: #333; }
        h1 { text-align: center; color: #2c6fbb; }
        table { border-collapse: collapse; margin: 20px auto; background: #fff; box-shadow: 0 1px 4px rgba(0,0,0,.15); }
        th, td { border: 1px solid #ccd3dc; padding: 10px 14px; text-align: center; }
        th { background: #2c6fbb; color: #fff; }
        tr:nth-child(even) { background: #f5f8fc; }
        .grade-a { color: #1b8a3a; font-weight: bold; }
        .grade-b { color: #6aa800; font-weight: bold; }
        .grade-c { color: #d9a400; font-weight: bold; }
        .grade-d { color: #e67300; font-weight: bold; }
        .grade-f { color: #d62828; font-weight: bold; }
    </style>
</head>
<body>
    <h1>Student Grade Calculator</h1>
    <table>
        <tr>
            <th>Rank</th>
            <th>Name</th>
            <th>Scores</th>
            <th>Average</th>
            <th>Highest</th>
            <th>Lowest</th>
            <th>Grade</th>
        </tr>
        <?php foreach ($results as $index => $r): ?>
            <?php
            
            $gradeClass = match ($r['grade']) {
                'A' => 'grade-a',
                'B' => 'grade-b',
                'C' => 'grade-c',
                'D' => 'grade-d',
                default => 'grade-f',
            };
            ?>
            <tr>
                <td><?= $index + 1 ?></td>
                <td><?= htmlspecialchars($r['name']) ?></td>
                <td><?= implode(', ', $r['scores']) ?></td>
                <td><?= number_format($r['average'], 1) ?></td>
                <td><?= $r['highest'] ?></td>
                <td><?= $r['lowest'] ?></td>
                <td class="<?= $gradeClass ?>"><?= $r['grade'] ?></td>
            </tr>
        <?php endforeach; ?>
    </table>
</body>
</html>