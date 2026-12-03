<?php
// HAPUS FILE INI SETELAH SELESAI TES.
header('Content-Type: text/plain; charset=utf-8');
header('Cache-Control: no-store, no-cache, must-revalidate, max-age=0');

$checks = [
    'index.php' => __DIR__ . '/index.php',
    'assets/logo.png' => __DIR__ . '/assets/logo.png',
    'uploads/' => __DIR__ . '/uploads',
    'uploads/products/' => __DIR__ . '/uploads/products',
    'uploads/products/coffe1.jpeg' => __DIR__ . '/uploads/products/coffe1.jpeg',
    'uploads/products/makanan.jpeg' => __DIR__ . '/uploads/products/makanan.jpeg',
];

echo "HOMIECOZIE - TES LOKASI FILE\n";
echo "=============================\n";
echo "Skrip berhasil dijalankan dari folder website.\n\n";

foreach ($checks as $label => $path) {
    if (is_dir($path)) {
        echo "[ADA FOLDER]  {$label}\n";
    } elseif (is_file($path)) {
        $size = filesize($path);
        echo "[ADA FILE]    {$label} | " . ($size !== false ? $size . ' byte' : 'ukuran tidak terbaca') . " | " . (is_readable($path) ? 'bisa dibaca' : 'tidak bisa dibaca') . "\n";
    } else {
        echo "[TIDAK ADA]   {$label}\n";
    }
}

echo "\nCATATAN: Setelah hasil tes dicatat, hapus file cek_gambar_homiecozie.php dari htdocs.\n";
