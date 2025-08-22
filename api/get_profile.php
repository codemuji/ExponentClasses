<?php
// Enable CORS and set content type
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");
header("Content-Type: application/json; charset=UTF-8");

// Handle preflight requests
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

// Ensure only GET requests are processed
if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    http_response_code(405);
    echo json_encode([
        'status' => 'error', 
        'message' => 'Method Not Allowed'
    ]);
    exit();
}

// Include database connection
require_once '../settings/connection.php';

// Validate input
if (!isset($_GET['user_id']) || empty(trim($_GET['user_id']))) {
    http_response_code(400);
    echo json_encode([
        'status' => 'error', 
        'message' => 'Missing required field: user_id'
    ]);
    exit();
}

// Sanitize and validate inputs
$userId = filter_var($_GET['user_id'], FILTER_VALIDATE_INT);
if (!$userId) {
    http_response_code(400);
    echo json_encode([
        'status' => 'error', 
        'message' => 'Invalid user ID format'
    ]);
    exit();
}

try {
    // Fetch user data
    $fetchStmt = $pdo->prepare("
        SELECT UserID, Name, Email, Userphone, address, UserType, class, college
        FROM Users 
        WHERE UserID = :user_id
    ");
    $fetchStmt->execute([':user_id' => $userId]);
    $user = $fetchStmt->fetch(PDO::FETCH_ASSOC);

    if ($user) {
        http_response_code(200);
        echo json_encode([
            'status' => 'success', 
            'user' => $user
        ]);
    } else {
        http_response_code(404);
        echo json_encode([
            'status' => 'error', 
            'message' => 'User not found'
        ]);
    }
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        'status' => 'error', 
        'message' => 'Database error: ' . $e->getMessage()
    ]);
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode([
        'status' => 'error', 
        'message' => 'Unexpected error: ' . $e->getMessage()
    ]);
}
