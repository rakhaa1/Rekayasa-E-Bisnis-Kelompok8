<?php
require_once 'includes/session.php';
require_once 'includes/db.php';
require_once 'includes/functions.php';
require_once 'includes/cart.php';
header('Content-Type: application/json');
if (!isLoggedIn()) {
    http_response_code(401);
    echo json_encode(['ok' => false, 'message' => 'Silakan login terlebih dahulu.']);
    exit;
}
$action    = $_POST['action'] ?? '';
if ($action === 'reorder') {
    // "Beli Lagi": hanya pesanan milik user, hanya produk yang masih aktif/tersedia dan ada stoknya.
    $st = $pdo->prepare('SELECT oi.id_produk, oi.qty, p.stok FROM order_items oi
                         JOIN orders o ON o.id_order = oi.id_order JOIN products p ON p.id = oi.id_produk
                         WHERE o.id_order = ? AND o.id_user = ? AND p.is_active = 1 AND p.tersedia = 1 AND p.deleted_at IS NULL');
    $st->execute([(int)($_POST['order_id'] ?? 0), (int)$_SESSION['user_id']]);
    $added = 0; $skipped = 0;
    foreach ($st->fetchAll() as $r) {
        if ((int)$r['stok'] > 0) { cartAdd((int)$r['id_produk'], max(1, min((int)$r['qty'], (int)$r['stok']))); $added++; } else { $skipped++; }
    }
    echo json_encode(['ok' => $added > 0, 'count' => cartCount(), 'added' => $added, 'skipped' => $skipped,
        'message' => $added > 0 ? '' : 'Produk pada pesanan ini sedang habis atau sudah tidak tersedia.']);
    exit;
}
$productId = (int)($_POST['product_id'] ?? 0);
$qty       = (int)($_POST['qty'] ?? 1);
if (!$productId && $action !== 'count') {
    echo json_encode(['ok' => false, 'message' => 'Produk tidak valid.']);
    exit;
}
// Validasi stok ke DB langsung supaya tidak bisa menambah melebihi stok
if (in_array($action, ['add', 'update'], true)) {
    $stmt = $pdo->prepare("SELECT IF(is_active = 1 AND tersedia = 1 AND deleted_at IS NULL, stok, 0) AS stok FROM products WHERE id = ?");
    $stmt->execute([$productId]);
    $produk = $stmt->fetch();
    if (!$produk) {
        echo json_encode(['ok' => false, 'message' => 'Produk tidak ditemukan.']);
        exit;
    }
    if ((int)$produk['stok'] <= 0) {
        echo json_encode(['ok' => false, 'message' => 'Stok produk habis.']);
        exit;
    }
}
switch ($action) {
    case 'add':
        cartAdd($productId, $qty > 0 ? $qty : 1);
        break;
    case 'update':
        cartSetQty($productId, $qty);
        break;
    case 'remove':
        cartRemove($productId);
        break;
    case 'clear':
        cartClear();
        break;
    case 'count':
        // no-op, hanya untuk ambil jumlah
        break;
    default:
        echo json_encode(['ok' => false, 'message' => 'Aksi tidak dikenal.']);
        exit;
}
echo json_encode([
    'ok'    => true,
    'count' => cartCount(),
]);
