<?php
    include "connection.php";
    include "index_navbar.php";
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - WarmShelf</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.2/css/all.min.css" integrity="sha512-HK5fgLBL+xu6dm/Ii3z4xhlSUyZgTT9tuc/hSrtw6uzJOvgRr2a9jyxxT1ely+B+xFAmJKVSTbpM/CuL7qxO8w==" crossorigin="anonymous" />
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Kaushan+Script&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="style.css?v=<?php echo time(); ?>">
</head>
<body>
    
  <!-- Welcome Section -->
  <section class="welcome-section">
    <div class="welcome-text">Learn More About Us</div>
  </section>

  <!-- About Us Section -->
  <section class="about-us">
  <div class="about-card">
    <div class="about-text">
      <h2>About WarmShelf</h2>
      <p>Welcome to WarmShelf, your online library dedicated to fostering a love for books. Our platform offers an easy-to-use interface for discovering and exploring a wide range of books across different genres. Whether you’re an avid reader or just starting your journey, we have something for everyone.</p>
      <p>Our mission is to provide a cozy and user-friendly space where readers can access their favorite books, discover new ones, and share their passion for literature with others. At WarmShelf, we believe in the power of books to inspire, educate, and entertain.</p>
    </div>
    <div class="about-image">
      <img src="images/booksabout.jpg" alt="Library Image">
    </div>
  </div>
</section>

<div class="footer">
        <div class="footer-row">
            <div class="footer-left">
                <h1>Explore Us</h1>
                <a href="index_books.php" style="text-decoration: none; color: inherit;">
                <p><i class="fa fa-desktop"></i> Books</p>
            </a>
                <a href="about.php" style="text-decoration: none; color: inherit;">
                <p><i class="fa fa-desktop"></i> About us</p>
            </a>
                <a href="student.php" style="text-decoration: none; color: inherit;">
                <p><i class="fa fa-desktop"></i> Subscribe</p>
            </a>
            </div>
         
            <div class="footer-right">
                <h1>Get In Touch</h1>
                <p> WarmShelf online Library<i class="fas fa-map-marker-alt"></i></p>
                <p>www.warmshelf.com<i class="fas fa-paper-plane"></i></p>
                <p>011 123 4567<i class="fas fa-phone-alt"></i></p>
            </div>
        </div>
        <div class="social-links">
            <i class="fab fa-facebook-f"></i>
            <i class="fab fa-twitter"></i>
            <i class="fab fa-instagram-square"></i>
            <i class="fab fa-youtube"></i>
            <p>&copy; 2024
                Copyright by Pulse Tech</p>
        </div>
    </div>

</body>
</html>
