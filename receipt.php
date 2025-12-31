<?php
include "connection.php";

if (isset($_GET['bookid'])) {
    $bookid = $_GET['bookid'];
    $query = "SELECT bookname, price, ISBN FROM books WHERE bookid = '$bookid'";
    $result = mysqli_query($db, $query);
    $book = mysqli_fetch_assoc($result);
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Receipt</title>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <link rel="stylesheet" href="receipt.css">
</head>
<body>
    <div class="receipt-container">
        <h1>Order Receipt</h1>
        <?php if ($book): ?>
            <p><b>Book Name:</b> <?php echo htmlspecialchars($book['bookname']); ?></p>
            <p><b>Price:</b> <?php echo htmlspecialchars($book['price']); ?> Rs.</p>
            <p><b>ISBN:</b> <?php echo htmlspecialchars($book['ISBN']); ?></p>
            <p><b>Date:</b> <?php echo date('Y-m-d H:i:s'); ?></p>
        <?php else: ?>
            <p>Book details not found. Please check the Book ID.</p>
        <?php endif; ?>

        <?php if ($book): ?>
            <h3>Choose Payment Method:</h3>
            <form id="payment-form" onsubmit="handleFormSubmit(event)">
                <select name="payment-method" id="payment-method" required onchange="toggleCardDetails()">
                    <option value="" disabled selected>Select Payment Method</option>
                    <option value="credit-card">Credit Card</option>
                    <option value="paypal">PayPal</option>
                    <option value="bank-transfer">Bank Transfer</option>
                </select>

                <div id="card-details" style="display: none; margin-top: 10px;">
                    <label for="card-number">Card Number:</label>
                    <input type="text" id="card-number" name="card-number" placeholder="Enter card number" required>
                    <br>
                    <label for="expiry-date">Expiry Date:</label>
                    <input type="month" id="expiry-date" name="expiry-date" required>
                    <br>
                    <label for="cvv">CVV:</label>
                    <input type="text" id="cvv" name="cvv" placeholder="Enter CVV" required>
                </div>

                <button type="submit">Submit & Download Receipt</button>
            </form>
        <?php endif; ?>
    </div>
                <style>
                    #card-details {
                border: 1px solid #ddd;
                padding: 15px;
                margin-top: 10px;
                border-radius: 5px;
                background-color: #f9f9f9;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            }

            #card-details label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
                color: #333;
            }

            #card-details input {
                width: 100%;
                padding: 10px;
                margin-bottom: 15px;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
                font-size: 14px;
            }

            #card-details input:focus {
                border-color:  #800000;
                outline: none;
                box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
            }

            #payment-form button {
                background-color: #800000;
                color: white;
                border: none;
                padding: 10px 20px;
                font-size: 16px;
                border-radius: 4px;
                cursor: pointer;
                transition: background-color 0.3s ease;
            }

            #payment-form button:hover {
                background-color: #0056b3;
            }

            </style>

    <script>
        function toggleCardDetails() {
            const paymentMethod = document.getElementById('payment-method').value;
            const cardDetails = document.getElementById('card-details');

            // Show card details only for credit card payment
            if (paymentMethod === "credit-card") {
                cardDetails.style.display = "block";
            } else {
                cardDetails.style.display = "none";
            }
        }

        async function handleFormSubmit(event) {
            event.preventDefault(); // Prevent form submission

            const { jsPDF } = window.jspdf;

            const bookName = "<?php echo htmlspecialchars($book['bookname'] ?? 'N/A'); ?>";
            const price = "<?php echo htmlspecialchars($book['price'] ?? 'N/A'); ?> Rs.";
            const isbn = "<?php echo htmlspecialchars($book['ISBN'] ?? 'N/A'); ?>";
            const date = "<?php echo date('Y-m-d H:i:s'); ?>";
            const paymentMethod = document.getElementById('payment-method').value;

            if (!paymentMethod) {
                alert("Please select a payment method!");
                return;
            }

            // Check for card details if credit card is selected
            if (paymentMethod === "credit-card") {
                const cardNumber = document.getElementById('card-number').value;
                const expiryDate = document.getElementById('expiry-date').value;
                const cvv = document.getElementById('cvv').value;

                if (!cardNumber || !expiryDate || !cvv) {
                    alert("Please fill in all card details!");
                    return;
                }
            }

            const doc = new jsPDF();
            doc.setFontSize(12);
            doc.text("Order Receipt", 105, 10, { align: "center" });
            doc.text(`Book Name: ${bookName}`, 10, 20);
            doc.text(`Price: ${price}`, 10, 30);
            doc.text(`ISBN: ${isbn}`, 10, 40);
            doc.text(`Date: ${date}`, 10, 50);
            doc.text(`Payment Method: ${paymentMethod}`, 10, 60);

            if (paymentMethod === "credit-card") {
                const cardNumber = document.getElementById('card-number').value;
                const maskedCardNumber = cardNumber.replace(/\d(?=\d{4})/g, "*"); // Mask card number except last 4 digits
                doc.text(`Card Number: ${maskedCardNumber}`, 10, 70);
            }

            doc.save("Receipt.pdf");
        }
    </script>
</body>
</html>
