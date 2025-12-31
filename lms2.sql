-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 28, 2024 at 06:20 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lms2`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `adminid` int(111) NOT NULL,
  `username` varchar(111) NOT NULL,
  `fullname` varchar(111) NOT NULL,
  `adminemail` varchar(111) NOT NULL,
  `password` varchar(111) NOT NULL,
  `pic` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`adminid`, `username`, `fullname`, `adminemail`, `password`, `pic`) VALUES
(1, 'admin', 'Tahmid', 'tahmid@gmail.com', 'admin', 'user2.png');

-- --------------------------------------------------------

--
-- Table structure for table `authors`
--

CREATE TABLE `authors` (
  `authorid` int(111) NOT NULL,
  `authorname` varchar(111) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `authors`
--

INSERT INTO `authors` (`authorid`, `authorname`) VALUES
(14, 'E. Balagurusamy'),
(15, 'Ken Liu'),
(16, 'A.G Riddle'),
(17, 'Rakib Hassan'),
(18, 'Rob Boffard'),
(19, 'Khaled Hosseini'),
(20, 'Sandra Block'),
(21, 'J.R.R. Tolkien'),
(22, 'William Goldman'),
(24, 'Md. Zafar Iqbal Hassan'),
(29, 'James Patterson'),
(30, 'J.K . Rowling'),
(31, 'LEE');

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `bookid` int(100) NOT NULL,
  `bookpic` varchar(500) NOT NULL,
  `bookname` varchar(100) NOT NULL,
  `authorid` int(100) NOT NULL,
  `categoryid` int(100) NOT NULL,
  `ISBN` varchar(100) NOT NULL,
  `price` int(100) NOT NULL,
  `quantity` int(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `pdf` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`bookid`, `bookpic`, `bookname`, `authorid`, `categoryid`, `ISBN`, `price`, `quantity`, `status`, `pdf`) VALUES
(28, 'c.jpg', 'C Programming in ANSI', 14, 2, '24512', 200, 19, 'available', ''),
(29, 'sf1.jpg', 'Borken Stars', 15, 1, '2487', 300, 3, 'Available', ''),
(30, 'sf2.jpg', 'The Solar War', 16, 1, '27899', 200, 3, 'Available', ''),
(31, 'sf3.jpg', 'Star Wars', 17, 1, '254789', 600, 7, 'Available', ''),
(32, 'sf4.jpg', 'Adrift', 18, 1, '24569', 500, 8, 'Available', ''),
(33, 'nv1.jpg', 'The Kite Runner', 19, 3, '23658', 600, 7, 'available', ''),
(34, 'nv2.jpg', 'The Girl Without a Name', 20, 3, '21569', 300, 7, 'available', ''),
(35, 'nv3.jpg', 'The Hobbit', 21, 3, '21569', 600, 9, 'available', ''),
(36, 'nv4.jpg', 'The Princess Bride', 22, 11, '21456', 500, 5, 'Available', ''),
(40, 'java.jpg', 'Java', 29, 2, '24512', 500, 5, 'available', ''),
(41, 'A Soul of Ash and Blood.jpg', 'Phantom', 18, 3, '12569', 2300, 89, 'out of stock', ''),
(43, 'One Dark Window.jpg', 'One Dark Window', 18, 11, '7896', 2000, 10, 'available', ''),
(44, 'Onyx Storm Cover Fan Art.jpg', 'Onyx Storm', 29, 3, '8884', 5000, 19, 'available', ''),
(45, 'nv2.jpg', 'The girl without a name', 16, 3, '85544', 5000, 20, 'available', 'book.pdf'),
(46, 'promotion1.jpg', 'One Dark Window', 17, 3, '12569', 1800, 2, '', 'book.pdf'),
(47, 'The book of bill gravity falls.jpg', 'The book of bill gravity falls', 22, 11, '4367', 6000, 20, '', 'book.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `categoryid` int(111) NOT NULL,
  `categoryname` varchar(111) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`categoryid`, `categoryname`) VALUES
(2, 'Computer Programming'),
(3, 'Novel'),
(4, 'History'),
(11, 'Science Fiction'),
(12, 'Action'),
(13, 'Horror');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `stdid` int(100) NOT NULL,
  `rating` int(100) NOT NULL,
  `comment` varchar(1000) NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`stdid`, `rating`, `comment`, `date`) VALUES
(1, 5, 'I just love it', '2021-04-23'),
(3, 4, 'I just like it', '2021-04-23'),
(4, 3, 'It is awesome. Overall good', '2021-04-23'),
(1, 2, 'I dont like it', '2021-04-23'),
(23, 5, 'These books are so lovely . i like the smoothness of this website', '2024-11-16'),
(23, 5, 'its fantastic', '2024-11-19'),
(25, 5, 'The books are so great and easy to purchase...\r\n', '2024-11-23'),
(24, 4, 'i like how this platform works\r\n', '2024-11-23'),
(26, 5, 'wow this is great.', '2024-11-23');

-- --------------------------------------------------------

--
-- Table structure for table `issueinfo`
--

CREATE TABLE `issueinfo` (
  `studentid` int(100) NOT NULL,
  `bookid` int(100) NOT NULL,
  `issuedate` date NOT NULL,
  `returndate` date NOT NULL,
  `approve` varchar(200) NOT NULL,
  `fine` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `issueinfo`
--

INSERT INTO `issueinfo` (`studentid`, `bookid`, `issuedate`, `returndate`, `approve`, `fine`) VALUES
(3, 20, '0000-00-00', '0000-00-00', '', 0),
(1, 22, '2021-04-19', '2021-04-21', '<p style=\"color:yellow; background-color:red;\">EXPIRED</p>', 20),
(23, 30, '2024-11-16', '2024-11-30', 'approve', 0),
(23, 31, '2024-11-16', '2024-11-16', '<p style=\"color:yellow; background-color:red;\">EXP...', 0),
(23, 29, '2024-11-20', '2024-11-20', 'approve', 0),
(23, 29, '2024-11-20', '2024-11-23', 'approve', 0),
(24, 29, '2024-11-20', '2024-11-23', 'approve', 0),
(24, 30, '2024-11-23', '2024-11-30', 'approve', 0),
(23, 29, '0000-00-00', '0000-00-00', '', 0),
(23, 30, '0000-00-00', '0000-00-00', '', 0),
(23, 31, '0000-00-00', '0000-00-00', '', 0),
(24, 40, '0000-00-00', '0000-00-00', '', 0),
(26, 40, '2024-11-27', '2024-11-28', 'approve', 0),
(26, 33, '2024-11-23', '2024-11-24', 'approve', 0),
(25, 44, '2024-11-27', '2024-11-28', 'approve', 0),
(25, 40, '2024-11-13', '2024-11-27', '<p style=\"color:yellow; background-color:green;\">RETURNED</p>', 0),
(25, 33, '2024-11-06', '2024-11-27', '<p style=\"color:yellow; background-color:green;\">RETURNED</p>', 0),
(25, 40, '0000-00-00', '0000-00-00', '', 0),
(25, 28, '2024-11-06', '2024-11-20', '<p style=\"color:yellow; background-color:red;\">EXPIRED</p>', 0);

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `id` int(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `message` varchar(1000) NOT NULL,
  `status` varchar(100) NOT NULL,
  `sender` varchar(100) NOT NULL,
  `date` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `message`
--

INSERT INTO `message` (`id`, `username`, `message`, `status`, `sender`, `date`) VALUES
(13, 'shamla', 'hey\r\n', 'yes', 'student', '11/16/2024 Saturday, 07:59 PM'),
(14, 'shamla', 'can i purchase a book\r\n', 'yes', 'student', '11/19/2024 Tuesday, 10:26 PM'),
(15, 'shamla', 'yes', 'yes', 'admin', '11/19/2024 Tuesday, 10:28 PM'),
(16, '', 'hi', 'no', 'admin', '11/20/2024 Wednesday, 10:33 AM'),
(17, 'shamla', 'hi', 'yes', 'student', '11/20/2024 Wednesday, 10:35 AM'),
(18, '', 'hey\r\n', 'no', 'admin', '11/20/2024 Wednesday, 10:48 AM'),
(19, 'shamla', 'hi\r\n', 'yes', 'admin', '11/20/2024 Wednesday, 10:48 AM'),
(20, 'shamla', 'hi\r\n', 'yes', 'admin', '11/27/2024 Wednesday, 06:45 PM'),
(21, 'shamla', 'hi\r\n', 'yes', 'admin', '11/27/2024 Wednesday, 06:45 PM');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `studentid` int(111) NOT NULL,
  `student_username` varchar(111) NOT NULL,
  `FullName` varchar(111) NOT NULL,
  `Email` varchar(111) NOT NULL,
  `Password` varchar(111) NOT NULL,
  `PhoneNumber` varchar(111) NOT NULL,
  `studentpic` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`studentid`, `student_username`, `FullName`, `Email`, `Password`, `PhoneNumber`, `studentpic`) VALUES
(25, 'shamla', 'shamla', 'shamlasadikeen4@gmail.com', '123456', '0998787656', 'user2.png'),
(26, 'Vicky', 'Vicky', 'Vicky@gmail.com', '123456', '0779865365', 'user2.png');

-- --------------------------------------------------------

--
-- Table structure for table `timer`
--

CREATE TABLE `timer` (
  `stdid` int(100) NOT NULL,
  `bid` int(100) NOT NULL,
  `date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `timer`
--

INSERT INTO `timer` (`stdid`, `bid`, `date`) VALUES
(1, 22, '2021-04-21 23:22:00'),
(23, 30, '2024-11-24 18:10:00'),
(23, 30, '2024-11-30 17:10:00'),
(23, 31, '2024-11-16 14:14:00'),
(23, 29, '2024-11-20 15:26:00'),
(23, 29, '2024-11-23 22:00:00'),
(24, 29, '2024-11-23 10:02:00'),
(24, 30, '2024-11-30 13:55:00'),
(26, 33, '2024-11-23 17:05:00'),
(26, 40, '2024-11-28 01:13:00'),
(25, 44, '2024-12-28 20:00:00'),
(25, 28, '2024-11-20 15:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `trendingbook`
--

CREATE TABLE `trendingbook` (
  `bookid` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trendingbook`
--

INSERT INTO `trendingbook` (`bookid`) VALUES
(20),
(35),
(43),
(28);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`adminid`);

--
-- Indexes for table `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`authorid`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`bookid`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`categoryid`);

--
-- Indexes for table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`studentid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `adminid` int(111) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `authors`
--
ALTER TABLE `authors`
  MODIFY `authorid` int(111) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `bookid` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `categoryid` int(111) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `message`
--
ALTER TABLE `message`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `studentid` int(111) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
