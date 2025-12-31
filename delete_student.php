<?php
    // Include the database connection
    include "connection.php";

    // Check if the ID is set in the URL
    if (isset($_GET['id'])) {
        $student_id = $_GET['id'];

        // Retrieve the student's picture for deletion
        $query = "SELECT studentpic FROM `student` WHERE studentid = '$student_id'";
        $result = mysqli_query($db, $query);

        if ($result && mysqli_num_rows($result) > 0) {
            $row = mysqli_fetch_assoc($result);
            $student_pic = $row['studentpic'];

            // Delete the student record
            $delete_query = "DELETE FROM `student` WHERE studentid = '$student_id'";
            if (mysqli_query($db, $delete_query)) {
                // Remove the picture file if it exists
                $file_path = "images/" . $student_pic;
                if (file_exists($file_path)) {
                    unlink($file_path);
                }
                echo "<script>
                    alert('Student deleted successfully.');
                    window.location.href = 'student_info.php'; // Redirect to admin panel or previous page
                </script>";
            } else {
                echo "<script>
                    alert('Error deleting student.');
                    window.location.href = 'student_info.php';
                </script>";
            }
        } else {
            echo "<script>
                alert('Student not found.');
                window.location.href = 'student_info.php';
            </script>";
        }
    } else {
        echo "<script>
            alert('Invalid request.');
            window.location.href = 'student_info.php';
        </script>";
    }
?>
