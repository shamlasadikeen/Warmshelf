<?php
    include "connection.php";
    include "admin_navbar.php";
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.2/css/all.min.css" integrity="sha512-HK5fgLBL+xu6dm/Ii3z4xhlSUyZgTT9tuc/hSrtw6uzJOvgRr2a9jyxxT1ely+B+xFAmJKVSTbpM/CuL7qxO8w==" crossorigin="anonymous" />
    <link rel="stylesheet" href="style.css?v=<?php echo time(); ?>">
</head>
<body>
    <div class="search-bar admin-search">
        <form action="" method='post'>
            <input type="search" name='search' placeholder='Search by Student ID' required>
            <button type='submit' name='submit'><i class="fas fa-search"></i></button>
        </form>
    </div>
    <div class="request-table">
        <div class="request-container">
            <h2 class="request-title student-info-title">List of Students</h2>
            <?php

            if (isset($_POST['submit'])) {
                $q = mysqli_query($db, "SELECT studentid, FullName, Email, PhoneNumber, studentpic FROM `student` WHERE studentid = '$_POST[search]';");
                if (mysqli_num_rows($q) == 0) {
                    echo "Sorry! No student found. Try searching again.";
                } else {
                    displayTable($q);
                }
            } else {
                $res = mysqli_query($db, "SELECT studentid, FullName, Email, PhoneNumber, studentpic FROM `student`;");
                displayTable($res);
            }

            function displayTable($result) {
                echo "<table class='rtable'>";
                echo "<tr style='background-color: teal;'>";
                echo "<th>Students</th>";
                echo "<th>Email</th>";
                echo "<th>Phone Number</th>";
                echo "<th>Actions</th>";
                echo "</tr>";

                while ($row = mysqli_fetch_assoc($result)) {
                    echo "<tr>";
                    echo "<td>
                        <div class='table-info'>
                            <img src='images/" . $row['studentpic'] . "'>
                            <div>
                                <p>Student ID: " . $row['studentid'] . "</p>
                                <p>" . $row['FullName'] . "</p><br>
                            </div>
                        </div>
                    </td>";
                    echo "<td>" . $row['Email'] . "</td>";
                    echo "<td>" . $row['PhoneNumber'] . "</td>";
                    echo "<td>
                    
                        <a href='delete_student.php?id=" . $row['studentid'] . "' onclick='return confirm(\"Are you sure you want to delete this student?\");' class='delete-btn'>Delete</a>
                    </td>";
                    echo "</tr>";
                }
                echo "</table>";
            }
            ?>
        </div>
    </div>
</body>
</html>
