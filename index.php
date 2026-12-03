<?php
require_once 'includes/session.php';
require_once 'includes/db.php';
require_once 'includes/functions.php';
require_once 'includes/cart.php';

// Jika sudah login, arahkan ke beranda khusus user
if (isset($_SESSION['user_id'])) {
    header('Location: user/indexUser.php');
    exit;
}

// =====================================================
// AMBIL DATA TESTIMONI
// =====================================================
$stmtTestimoni = $pdo->prepare("
    SELECT nama, rating, isi
    FROM testimonials
    WHERE status = 'Tampil'
    ORDER BY created_at DESC
");

$stmtTestimoni->execute();
$testimonials = $stmtTestimoni->fetchAll(PDO::FETCH_ASSOC);

// =====================================================
// AMBIL DATA PRODUK
// =====================================================
$stmtProduk = $pdo->prepare("
    SELECT
        p.*,
        c.nama AS kategori
    FROM products p
    LEFT JOIN categories c ON p.category_id = c.id
    WHERE p.deleted_at IS NULL AND p.is_active = 1
    ORDER BY p.id DESC
");

$stmtProduk->execute();
$products = $stmtProduk->fetchAll(PDO::FETCH_ASSOC);

// =====================================================
// AMBIL DATA KATEGORI
// =====================================================
$stmtKategori = $pdo->query("
    SELECT *
    FROM categories
");

$categories = $stmtKategori->fetchAll(PDO::FETCH_ASSOC);

// Produk untuk bagian pilihan HomieCozie
$featuredProducts = array_slice($products, 0, 4);

// Produk untuk bagian koleksi
$collectionProducts = array_slice($products, 0, 8);

// =====================================================
// GAMBAR KATEGORI
// =====================================================
$categoryImages = [
    'coffee' => 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=900&q=85',
    'coffe' => 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=900&q=85',
    'non-coffee' => 'https://images.unsplash.com/photo-1517701550927-30cf4ba1dba5?auto=format&fit=crop&w=900&q=85',
    'non coffee' => 'https://images.unsplash.com/photo-1517701550927-30cf4ba1dba5?auto=format&fit=crop&w=900&q=85',
    'food' => 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?auto=format&fit=crop&w=900&q=85',
    'dessert' => 'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=900&q=85',
    'desert' => 'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=900&q=85',
    'kue' => 'https://images.unsplash.com/photo-1578981930553-7c9b6f1b1b4e?auto=format&fit=crop&w=900&q=85'
];

// Fungsi untuk membersihkan teks
function hocoEscape($value)
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

// Fungsi untuk mendapatkan gambar kategori
function hocoCategoryImage($categoryName, $categoryImages)
{
    $categoryName = strtolower(trim((string) $categoryName));

    return $categoryImages[$categoryName]
        ?? 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=900&q=85';
}

// Fungsi untuk menentukan gambar produk
function hocoProductImage($product)
{
    $gambar = $product['gambar'] ?? '';

    if ($gambar !== '') {
        return 'uploads/products/' . $gambar;
    }

    return 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=900&q=85';
}

?>

<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">

    <meta
        name="viewport"
        content="width=device-width, initial-scale=1.0">

    <title>HomieCozie — Teman Nyaman di Setiap Suasana</title>
    <?php require __DIR__ . '/includes/head_icons.php'; ?>

    <meta
        name="description"
        content="Temukan minuman dan makanan favoritmu di HomieCozie. Dari coffee, non-coffee, makanan, hingga dessert yang menemani setiap suasana.">
    
    <!-- WHATSAPP LINK PREVIEW -->
<meta property="og:type" content="website">
<meta property="og:locale" content="id_ID">
<meta property="og:site_name" content="HomieCozie">

<meta property="og:title"
      content="HomieCozie - Teman Nyaman di Setiap Suasana">

<meta property="og:description"
      content="Temukan minuman dan makanan favoritmu di HomieCozie. Coffee, non-coffee, makanan, dan dessert.">

<meta property="og:url"
      content="https://homeciozie.free.nf/">

<meta property="og:image"
      content="https://homeciozie.free.nf/assets/logo.png">

<meta property="og:image:alt"
      content="Logo HomieCozie Coffee & Kitchen">

<meta name="twitter:card" content="summary_large_image">
    
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link
        href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
        rel="stylesheet">

    <style>
        :root {
            --cream: #fffaf2;
            --cream-dark: #f5ead8;
            --brown: #5b3826;
            --brown-dark: #382116;
            --brown-soft: #8c6044;
            --orange: #c9824b;
            --text: #4b382b;
            --muted: #8c7a6b;
            --white: #ffffff;
        }

        * {
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            margin: 0;
            background: var(--cream);
            color: var(--text);
            font-family: 'DM Sans', sans-serif;
            overflow-x: hidden;
        }

        a {
            text-decoration: none;
        }

        img {
            max-width: 100%;
        }

        .section-space {
            padding: 90px 0;
        }

        .section-heading {
            margin-bottom: 38px;
        }

        .section-label {
            display: inline-block;
            color: var(--orange);
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 2.5px;
            text-transform: uppercase;
            margin-bottom: 12px;
        }

        .section-title {
            color: var(--brown-dark);
            font-family: 'Playfair Display', serif;
            font-size: clamp(30px, 4vw, 46px);
            line-height: 1.2;
            margin-bottom: 12px;
        }

        .section-description {
            max-width: 550px;
            color: var(--muted);
            font-size: 15px;
            line-height: 1.8;
        }

        .hoco-button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 14px 25px;
            border: 1px solid var(--brown);
            border-radius: 50px;
            background: var(--brown);
            color: white;
            font-size: 14px;
            font-weight: 600;
            transition: .3s ease;
        }

        .hoco-button:hover {
            background: var(--brown-dark);
            border-color: var(--brown-dark);
            color: white;
            transform: translateY(-3px);
        }

        .hoco-button-outline {
            background: transparent;
            color: var(--brown);
        }

        .hoco-button-outline:hover {
            color: white;
        }



        /* =========================================
   HOMIECOZIE — HERO SLIDER
   Dark Chocolate Gradient
========================================= */

        .hero {
            position: relative;
            width: 100%;
            height: 700px;
            min-height: 650px;
            overflow: hidden;

            background: linear-gradient(115deg,
                    #281710 0%,
                    #4a2b1e 45%,
                    #80543a 100%);
        }

        /* SLIDE */

        .hero-slide {
            position: absolute;
            inset: 0;

            display: flex;
            align-items: center;

            opacity: 0;
            visibility: hidden;

            transition:
                opacity .6s ease,
                visibility .6s ease;
        }

        .hero-slide.active {
            opacity: 1;
            visibility: visible;
        }

        /* LAYOUT */

        .hero-inner {
            position: relative;
            z-index: 2;

            display: grid;
            grid-template-columns: 1.05fr .95fr;
            align-items: center;
            gap: 50px;

            width: 100%;
            padding: 0;

            transform: translateY(-40px);
        }

        /* TEXT CONTENT */

        .hero-content {
            position: relative;
            max-width: 560px;
            padding: 0;

            color: #fffaf2;
        }

        .hero-eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 10px;

            margin-bottom: 22px;

            color: #e6b184;

            font-size: 11px;
            font-weight: 700;
            letter-spacing: 2.5px;
            text-transform: uppercase;
        }

        .hero-eyebrow::before {
            content: "";

            width: 28px;
            height: 2px;

            background: #d99a6b;
        }

        .hero-title {
            margin-bottom: 22px;

            color: #fffaf2;

            font-family: 'Playfair Display', serif;
            font-size: clamp(42px, 5vw, 68px);
            font-weight: 600;
            line-height: 1.12;
        }

        .hero-title span {
            display: block;

            color: #e4ad7d;
            font-style: italic;
        }

        .hero-description {
            max-width: 450px;

            margin-bottom: 30px;

            color: #e0c9b4;

            font-size: 14px;
            line-height: 1.9;
        }

        /* BUTTONS */

        .hero-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 13px;
        }

        .hero .hoco-button {
            background: #f2d6b7;
            border-color: #f2d6b7;
            color: #382116;
        }

        .hero .hoco-button:hover {
            background: #fff0dd;
            border-color: #fff0dd;
            color: #382116;
        }

        .hero .hoco-button-outline {
            background: transparent;
            border-color: rgba(255, 250, 242, .45);
            color: #fffaf2;
        }

        .hero .hoco-button-outline:hover {
            background: rgba(255, 250, 242, .12);
            border-color: #fffaf2;
            color: #fffaf2;
        }

        /* HERO IMAGE */

        .hero-visual {
            position: relative;

            display: flex;
            align-items: center;
            justify-content: center;

            min-width: 0;
        }

        .hero-image-frame {
            position: relative;

            width: 100%;
            height: 450px;

            overflow: hidden;

            border-radius: 45% 45% 24px 24px;

            background: #5a3828;

            box-shadow:
                0 25px 60px rgba(0, 0, 0, .25),
                0 0 0 1px rgba(255, 255, 255, .08);
        }

        .hero-image {
            position: absolute;
            inset: 0;

            width: 100%;
            height: 100%;

            object-fit: cover;
            object-position: center;

            filter: brightness(.88) saturate(1.08);

            transform: scale(1);

            transition: transform 5s ease;
        }

        .hero-slide.active .hero-image {
            transform: scale(1.07);
        }

        /* FLOATING DECORATION */

        .hero-decoration {
            position: absolute;
            z-index: 3;

            display: flex;
            align-items: center;
            gap: 9px;

            padding: 13px 18px;

            border: 1px solid rgba(255, 255, 255, .15);
            border-radius: 50px;

            background: rgba(255, 250, 242, .96);

            color: #5b3826;

            font-size: 12px;
            font-weight: 700;

            box-shadow: 0 10px 30px rgba(0, 0, 0, .15);

            animation: hocoFloat 3s ease-in-out infinite;
        }

        .hero-decoration i {
            color: #c9824b;
            font-size: 16px;
        }

        .hero-decoration-top {
            top: 35px;
            right: -10px;
        }

        .hero-decoration-bottom {
            bottom: 35px;
            left: -15px;

            animation-delay: .6s;
        }

        @keyframes hocoFloat {

            0%,
            100% {
                transform: translateY(0);
            }

            50% {
                transform: translateY(-8px);
            }
        }

        /* SLIDER CONTROLS */

        .hero-controls {
            position: absolute;
            z-index: 5;

            right: 6%;
            bottom: 25px;

            display: flex;
            align-items: center;
            gap: 10px;
        }

        .hero-arrow {
            display: flex;
            align-items: center;
            justify-content: center;

            width: 40px;
            height: 40px;

            border: 1px solid rgba(255, 250, 242, .35);
            border-radius: 50%;

            background: transparent;

            color: #fffaf2;

            transition: .3s ease;
        }

        .hero-arrow:hover {
            background: #f2d6b7;
            border-color: #f2d6b7;
            color: #382116;
        }

        .hero-dots {
            display: flex;
            align-items: center;
            gap: 7px;

            margin: 0 5px;
        }

        .hero-dot {
            width: 7px;
            height: 7px;

            padding: 0;

            border: none;
            border-radius: 50px;

            background: rgba(255, 250, 242, .4);

            transition: .3s ease;
        }

        .hero-dot.active {
            width: 22px;

            background: #f2d6b7;
        }

        /* =========================================
   HERO — TABLET
========================================= */

        @media (max-width: 991px) {

            .hero {
                height: 680px;
                min-height: 650px;
            }

            .hero-inner {
                gap: 30px;
            }

            .hero-title {
                font-size: 46px;
            }

            .hero-image-frame {
                height: 350px;
            }

            .hero-decoration-top {
                right: 0;
            }

            .hero-decoration-bottom {
                left: 0;
            }
        }

        /* =========================================
   HERO — MOBILE
========================================= */

        @media (max-width: 767px) {

            .hero {
                height: 850px;
                min-height: 850px;
            }

            .hero-slide {
                align-items: flex-start;
            }

            .hero-inner {
                grid-template-columns: 1fr;
                gap: 30px;

                padding: 45px 0 70px;
            }

            .hero-content {
                max-width: 100%;
            }

            .hero-eyebrow {
                margin-bottom: 15px;
                font-size: 10px;
            }

            .hero-title {
                font-size: 42px;
            }

            .hero-description {
                max-width: 100%;

                margin-bottom: 22px;

                font-size: 13px;
            }

            .hero-visual {
                width: 100%;
            }

            .hero-image-frame {
                width: 80%;
                height: 280px;
            }

            .hero-decoration-top {
                top: 15px;
                right: 0;
            }

            .hero-decoration-bottom {
                bottom: 15px;
                left: 0;
            }

            .hero-controls {
                right: 20px;
                bottom: 18px;
            }
        }

        /* =========================================
   HERO — SMALL MOBILE
========================================= */

        @media (max-width: 480px) {

            .hero {
                height: 820px;
                min-height: 820px;
            }

            .hero-inner {
                padding-top: 35px;
                gap: 25px;
            }

            .hero-title {
                font-size: 36px;
            }

            .hero-image-frame {
                width: 85%;
                height: 240px;
            }

            .hero-decoration {
                padding: 9px 12px;
                font-size: 10px;
            }

            .hero-actions {
                flex-direction: column;
                align-items: flex-start;
            }

            .hero-actions .hoco-button {
                width: 100%;
            }
        }

        /* =================================================
           CATEGORY
        ================================================= */

        .category-section {
            background: var(--cream);
        }

        .category-card {
            position: relative;
            display: block;
            height: 310px;
            overflow: hidden;
            border-radius: 18px;
            color: white;
            isolation: isolate;
        }

        .category-card img {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform .6s ease;
            z-index: -2;
        }

        .category-card::after {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(180deg,
                    rgba(0, 0, 0, .02) 15%,
                    rgba(0, 0, 0, .72) 100%);
            z-index: -1;
        }

        .category-card:hover img {
            transform: scale(1.08);
        }

        .category-card-content {
            position: absolute;
            left: 25px;
            right: 25px;
            bottom: 25px;
        }

        .category-card h3 {
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            margin-bottom: 8px;
        }

        .category-card p {
            margin: 0;
            color: rgba(255, 255, 255, .8);
            font-size: 13px;
        }

        .category-arrow {
            position: absolute;
            top: 20px;
            right: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: rgba(255, 255, 255, .9);
            color: var(--brown);
            transition: .3s;
        }

        .category-card:hover .category-arrow {
            background: var(--orange);
            color: white;
            transform: rotate(-45deg);
        }

        /* =================================================
           PRODUCT
        ================================================= */

        .product-section {
            background: #f7efe3;
        }

        .product-card {
            position: relative;
            height: 100%;
            overflow: hidden;
            border: 1px solid rgba(91, 56, 38, .08);
            border-radius: 18px;
            background: white;
            transition: transform .3s ease, box-shadow .3s ease;
        }

        .product-card:hover {
            transform: translateY(-7px);
            box-shadow: 0 15px 35px rgba(70, 42, 25, .1);
        }

        .product-image-wrap {
            position: relative;
            height: 245px;
            overflow: hidden;
            background: var(--cream-dark);
        }

        .product-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform .5s ease;
        }

        .product-card:hover .product-image {
            transform: scale(1.06);
        }

        .product-category {
            position: absolute;
            top: 15px;
            left: 15px;
            padding: 7px 12px;
            border-radius: 30px;
            background: rgba(255, 250, 242, .95);
            color: var(--brown);
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .7px;
        }

        .product-favorite {
            position: absolute;
            top: 14px;
            right: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 38px;
            height: 38px;
            border: none;
            border-radius: 50%;
            background: white;
            color: var(--brown);
            font-size: 17px;
            transition: .3s;
        }

        .product-favorite:hover,
        .product-favorite.active {
            background: #f8e5df;
            color: #c45c50;
        }

        .product-content {
            padding: 20px;
        }

        .product-name {
            color: var(--brown-dark);
            font-size: 16px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .product-description {
            display: -webkit-box;
            overflow: hidden;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            color: var(--muted);
            font-size: 12px;
            line-height: 1.7;
            min-height: 40px;
            margin-bottom: 15px;
        }

        .product-bottom {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
        }

        .product-price {
            color: var(--brown);
            font-size: 16px;
            font-weight: 700;
        }

        .product-link {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--brown);
            color: white;
            transition: .3s;
        }

        .product-link:hover {
            background: var(--orange);
            color: white;
            transform: rotate(-45deg);
        }

        .product-filter {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 10px;
            margin-bottom: 35px;
        }

        .filter-button {
            padding: 10px 20px;
            border: 1px solid #dfd0bd;
            border-radius: 50px;
            background: transparent;
            color: var(--brown);
            font-size: 13px;
            font-weight: 600;
            transition: .3s;
        }

        .filter-button:hover,
        .filter-button.active {
            background: var(--brown);
            border-color: var(--brown);
            color: white;
        }

        .product-item.hidden {
            display: none;
        }

        /* =================================================
           PROMO BANNER
        ================================================= */

        .promo-section {
            padding: 75px 0;
            background: var(--cream);
        }

        .promo-banner {
            position: relative;
            display: flex;
            align-items: center;
            min-height: 350px;
            overflow: hidden;
            border-radius: 24px;
            background: var(--brown-dark);
            color: white;
        }

        .promo-image {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            opacity: .45;
        }

        .promo-banner::after {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(90deg,
                    rgba(45, 27, 17, .95),
                    rgba(45, 27, 17, .4));
        }

        .promo-content {
            position: relative;
            z-index: 2;
            max-width: 600px;
            padding: 55px;
        }

        .promo-label {
            display: inline-block;
            margin-bottom: 18px;
            color: #e9b783;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        .promo-title {
            font-family: 'Playfair Display', serif;
            font-size: clamp(32px, 4vw, 48px);
            line-height: 1.2;
            margin-bottom: 18px;
        }

        .promo-description {
            color: rgba(255, 255, 255, .8);
            line-height: 1.8;
            margin-bottom: 25px;
        }

        /* =================================================
           WHY HOMIECOZIE
        ================================================= */

        .why-section {
            background: #f3e7d7;
        }

        .why-card {
            height: 100%;
            padding: 30px;
            border: 1px solid rgba(91, 56, 38, .08);
            border-radius: 18px;
            background: rgba(255, 250, 242, .75);
            transition: .3s;
        }

        .why-card:hover {
            transform: translateY(-5px);
            background: white;
        }

        .why-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 58px;
            height: 58px;
            margin-bottom: 22px;
            border-radius: 16px;
            background: #ead6bf;
            color: var(--brown);
            font-size: 25px;
        }

        .why-card h3 {
            color: var(--brown-dark);
            font-size: 17px;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .why-card p {
            color: var(--muted);
            font-size: 13px;
            line-height: 1.8;
            margin: 0;
        }

        /* =================================================
           TESTIMONIAL
        ================================================= */

        .testimonial-section {
            overflow: hidden;
            background: var(--cream);
        }

        .testimonial-track {
            display: flex;
            width: max-content;
            gap: 20px;
            animation: testimonialMove 35s linear infinite;
        }

        .testimonial-track:hover {
            animation-play-state: paused;
        }

        .testimonial-marquee {
            overflow: hidden;
            width: 100%;
        }

        .testimonial-card {
            width: 340px;
            min-height: 220px;
            padding: 28px;
            border: 1px solid #eadfce;
            border-radius: 18px;
            background: white;
        }

        .testimonial-stars {
            color: #d99a48;
            margin-bottom: 15px;
            letter-spacing: 2px;
        }

        .testimonial-text {
            color: var(--text);
            font-size: 14px;
            line-height: 1.8;
            margin-bottom: 22px;
        }

        .testimonial-name {
            color: var(--brown);
            font-size: 13px;
            font-weight: 700;
        }

        .testimonial-empty {
            padding: 35px;
            border-radius: 18px;
            background: #f7efe3;
            color: var(--muted);
            text-align: center;
        }

        @keyframes testimonialMove {
            from {
                transform: translateX(0);
            }

            to {
                transform: translateX(-50%);
            }
        }

        /* =================================================
           SCROLL ANIMATION
        ================================================= */

        .reveal {
            opacity: 0;
            transform: translateY(25px);
            transition: opacity .7s ease, transform .7s ease;
        }

        .reveal.show {
            opacity: 1;
            transform: translateY(0);
        }

        /* =================================================
           BACK TO TOP
        ================================================= */

        .back-to-top {
            position: fixed;
            right: 25px;
            bottom: 25px;
            z-index: 1000;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 48px;
            height: 48px;
            border: none;
            border-radius: 50%;
            background: var(--brown);
            color: white;
            font-size: 20px;
            opacity: 0;
            visibility: hidden;
            transform: translateY(10px);
            transition: .3s;
            box-shadow: 0 5px 20px rgba(0, 0, 0, .12);
        }

        .back-to-top.show {
            opacity: 1;
            visibility: visible;
            transform: translateY(0);
        }

        .back-to-top:hover {
            background: var(--orange);
        }

        /* =================================================
           RESPONSIVE
        ================================================= */

        @media (max-width: 991px) {
            .section-space {
                padding: 70px 0;
            }


            .hero-content {
                max-width: 600px;
            }

            .category-card {
                height: 280px;
            }

            .product-image-wrap {
                height: 220px;
            }

            .promo-content {
                padding: 40px;
            }
        }

        @media (max-width: 767px) {
            .section-space {
                padding: 55px 0;
            }



            .category-card {
                height: 250px;
            }

            .category-card h3 {
                font-size: 24px;
            }

            .product-image-wrap {
                height: 190px;
            }

            .product-content {
                padding: 15px;
            }

            .product-name {
                font-size: 14px;
            }

            .product-price {
                font-size: 14px;
            }

            .promo-banner {
                min-height: 400px;
            }

            .promo-content {
                padding: 30px;
            }

            .testimonial-card {
                width: 290px;
            }
        }

        @media (max-width: 480px) {

            .product-image-wrap {
                height: 165px;
            }

            .product-description {
                font-size: 11px;
            }

            .product-link {
                width: 34px;
                height: 34px;
            }

            .product-favorite {
                width: 33px;
                height: 33px;
                font-size: 15px;
            }

            .filter-button {
                padding: 8px 14px;
                font-size: 12px;
            }
        }

        @media (prefers-reduced-motion: reduce) {

            *,
            *::before,
            *::after {
                animation-duration: .01ms !important;
                animation-iteration-count: 1 !important;
                scroll-behavior: auto !important;
                transition-duration: .01ms !important;
            }
        }
    </style>
</head>

<body>

    <?php
    $base = '';
    $activeNav = 'beranda';

    include 'includes/navbar.php';
    ?>

    <!-- =================================================
         HERO SLIDER
    ================================================== -->

    <!-- =========================================
     HOMIECOZIE HERO
========================================= -->

    <section class="hero" id="heroSlider">

        <!-- SLIDE 1 -->
        <div class="hero-slide active">

            <div class="container">

                <div class="hero-inner">

                    <div class="hero-content">

                        <div class="hero-eyebrow">
                            Welcome to HomieCozie
                        </div>

                        <h1 class="hero-title">
                            Your Little
                            <span>Comfort Spot.</span>
                        </h1>

                        <p class="hero-description">
                            Temukan rasa yang menemani setiap suasana.
                            Dari kopi favorit, minuman menyegarkan,
                            hingga dessert manis untuk hari yang lebih hangat.
                        </p>

                        <div class="hero-actions">

                            <a
                                href="katalog.php"
                                class="hoco-button">

                                Jelajahi Menu Kami

                                <i class="bi bi-arrow-up-right"></i>

                            </a>

                            <a
                                href="#kategori"
                                class="hoco-button hoco-button-outline">

                                Lihat Selengkapnya

                            </a>

                        </div>

                    </div>


                    <div class="hero-visual">

                        <div class="hero-image-frame">

                            <img
                                class="hero-image"
                                src="https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=1200&q=90"
                                alt="Secangkir kopi HomieCozie">

                        </div>

                        <div class="hero-decoration hero-decoration-top">

                            <i class="bi bi-stars"></i>

                            A Little Moment of Joy

                        </div>

                        <div class="hero-decoration hero-decoration-bottom">

                            <i class="bi bi-heart-fill"></i>

                            Made for Your Moments

                        </div>

                    </div>

                </div>

            </div>

        </div>


        <!-- SLIDE 2 -->
        <div class="hero-slide">

            <div class="container">

                <div class="hero-inner">

                    <div class="hero-content">

                        <div class="hero-eyebrow">
                            Your Daily Comfort
                        </div>

                        <h1 class="hero-title">
                            Sip Slowly,
                            <span>Feel Better.</span>
                        </h1>

                        <p class="hero-description">
                            Ambil jeda sejenak dari kesibukan.
                            Nikmati minuman favoritmu dan biarkan
                            momen sederhana terasa lebih berarti.
                        </p>

                        <div class="hero-actions">

                            <a
                                href="katalog.php"
                                class="hoco-button">

                                Temukan Favoritmu

                                <i class="bi bi-arrow-up-right"></i>

                            </a>

                        </div>

                    </div>


                    <div class="hero-visual">

                        <div class="hero-image-frame">

                            <img
                                class="hero-image"
                                src="https://images.unsplash.com/photo-1511920170033-f8396924c348?auto=format&fit=crop&w=1200&q=90"
                                alt="Minuman segar">

                        </div>

                        <div class="hero-decoration hero-decoration-top">

                            <i class="bi bi-sun"></i>

                            Take a Little Break

                        </div>

                        <div class="hero-decoration hero-decoration-bottom">

                            <i class="bi bi-cup-straw"></i>

                            Your Kind of Refreshment

                        </div>

                    </div>

                </div>

            </div>

        </div>


        <!-- SLIDE 3 -->
        <div class="hero-slide">

            <div class="container">

                <div class="hero-inner">

                    <div class="hero-content">

                        <div class="hero-eyebrow">
                            Made for Your Moments
                        </div>

                        <h1 class="hero-title">
                            Sweet Little
                            <span>Things.</span>
                        </h1>

                        <p class="hero-description">
                            Karena hari yang menyenangkan bisa dimulai
                            dari hal sederhana. Temukan makanan dan
                            dessert yang siap menemani waktumu.
                        </p>

                        <div class="hero-actions">

                            <a
                                href="katalog.php"
                                class="hoco-button">

                                lihat menu kami

                                <i class="bi bi-arrow-up-right"></i>

                            </a>

                        </div>

                    </div>


                    <div class="hero-visual">

                        <div class="hero-image-frame">

                            <img
                                class="hero-image"
                                src="https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=1200&q=90"
                                alt="Dessert manis">

                        </div>

                        <div class="hero-decoration hero-decoration-top">

                            <i class="bi bi-heart"></i>

                            Sweeten Your Day

                        </div>

                        <div class="hero-decoration hero-decoration-bottom">

                            <i class="bi bi-cookie"></i>

                            A Treat Just for You

                        </div>

                    </div>

                </div>

            </div>

        </div>


        <!-- SLIDER CONTROLS -->

        <div class="hero-controls">

            <button
                type="button"
                class="hero-arrow"
                id="heroPrev"
                aria-label="Slide sebelumnya">

                <i class="bi bi-arrow-left"></i>

            </button>

            <div class="hero-dots" id="heroDots">

                <button
                    type="button"
                    class="hero-dot active"
                    aria-label="Slide 1">
                </button>

                <button
                    type="button"
                    class="hero-dot"
                    aria-label="Slide 2">
                </button>

                <button
                    type="button"
                    class="hero-dot"
                    aria-label="Slide 3">
                </button>

            </div>

            <button
                type="button"
                class="hero-arrow"
                id="heroNext"
                aria-label="Slide berikutnya">

                <i class="bi bi-arrow-right"></i>

            </button>

        </div>

    </section>


    <!-- =================================================
         CATEGORY SECTION
    ================================================== -->

    <section
        class="category-section section-space"
        id="kategori">

        <div class="container">

            <div class="section-heading text-center reveal">

                <span class="section-label">
                    Explore Our Menu
                </span>

                <h2 class="section-title">
                    Temukan Kenyamanan Favoritmu
                </h2>

                <p class="section-description mx-auto">
                    Setiap orang punya favoritnya sendiri.
                    Temukan pilihan yang paling cocok untuk menemani harimu.
                </p>

            </div>


            <div class="row g-4">

                <?php foreach ($categories as $category): ?>

                    <?php
                    $categoryName = $category['nama'] ?? 'Kategori';
                    $categoryId = $category['id'] ?? '';
                    $categoryImage = hocoCategoryImage(
                        $categoryName,
                        $categoryImages
                    );
                    ?>

                    <div class="col-6 col-lg-3 reveal">

                        <a
                            href="katalog.php"
                            class="category-card">

                            <img
                                src="<?= hocoEscape($categoryImage) ?>"
                                alt="<?= hocoEscape($categoryName) ?>"
                                loading="lazy">

                            <div class="category-arrow">
                                <i class="bi bi-arrow-up-right"></i>
                            </div>

                            <div class="category-card-content">

                                <h3>
                                    <?= hocoEscape($categoryName) ?>
                                </h3>

                                <p>
                                    Explore our collection
                                </p>

                            </div>

                        </a>

                    </div>

                <?php endforeach; ?>

            </div>

        </div>

    </section>


    <!-- =================================================
         FEATURED PRODUCTS
    ================================================== -->

    <section
        class="product-section section-space"
        id="pilihan">

        <div class="container">

            <div class="section-heading text-center reveal">

                <span class="section-label">
                    Our Selection
                </span>

                <h2 class="section-title">
                    Special Untuk Kamu
                </h2>

                <p class="section-description mx-auto">
                    Pilihan menu HomieCozie yang bisa kamu nikmati
                    kapan saja. Temukan rasa yang cocok untukmu.
                </p>

            </div>


            <div class="row g-4">

                <?php if (count($featuredProducts) > 0): ?>

                    <?php foreach ($featuredProducts as $product): ?>

                        <?php
                        $productName = $product['nama'] ?? 'Produk';
                        $productCategory = $product['kategori'] ?? 'Menu';
                        $productDescription = $product['deskripsi'] ?? '';
                        $productPrice = $product['harga'] ?? 0;
                        $productImage = hocoProductImage($product);
                        ?>

                        <div class="col-6 col-lg-3 reveal">

                            <div class="product-card">

                                <div class="product-image-wrap">

                                    <img
                                        src="<?= hocoEscape($productImage) ?>"
                                        alt="<?= hocoEscape($productName) ?>"
                                        class="product-image"
                                        loading="lazy"
                                        onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=900&q=85';">

                                    <span class="product-category">
                                        <?= hocoEscape($productCategory) ?>
                                    </span>

                                    <button
                                        type="button"
                                        class="product-favorite"
                                        aria-label="Tambahkan ke favorit"
                                        title="Tambahkan ke favorit">

                                        <i class="bi bi-heart"></i>

                                    </button>

                                </div>


                                <div class="product-content">

                                    <h3 class="product-name">
                                        <?= hocoEscape($productName) ?>
                                    </h3>

                                    <p class="product-description">
                                        <?= hocoEscape($productDescription) ?>
                                    </p>

                                    <div class="product-bottom">

                                        <span class="product-price">
                                            <?= formatRupiah($productPrice) ?>
                                        </span>

                                        <a
                                            href="katalog.php"
                                            class="product-link"
                                            aria-label="Lihat produk">

                                            <i class="bi bi-arrow-up-right"></i>

                                        </a>

                                    </div>

                                </div>

                            </div>

                        </div>

                    <?php endforeach; ?>

                <?php else: ?>

                    <div class="col-12">

                        <div class="testimonial-empty">
                            Belum ada produk yang tersedia.
                        </div>

                    </div>

                <?php endif; ?>

            </div>


            <div class="text-center mt-5 reveal">

                <a
                    href="katalog.php"
                    class="hoco-button hoco-button-outline">

                    Lihat Semua Menu

                    <i class="bi bi-arrow-right"></i>

                </a>

            </div>

        </div>

    </section>


    <!-- =================================================
         PROMO BANNER
    ================================================== -->

    <section class="promo-section">

        <div class="container">

            <div class="promo-banner reveal">

                <img
                    src="https://images.unsplash.com/photo-1511920170033-f8396924c348?auto=format&fit=crop&w=1800&q=90"
                    alt="Minuman HomieCozie"
                    class="promo-image"
                    loading="lazy">

                <div class="promo-content">

                    <span class="promo-label">
                        A Moment Just for You
                    </span>

                    <h2 class="promo-title">
                        Make Your Day
                        A Little Sweeter.
                    </h2>

                    <p class="promo-description">
                        Temukan berbagai pilihan makanan dan minuman
                        yang siap menemani waktu santai, belajar,
                        bekerja, atau sekadar menikmati hari.
                    </p>

                    <a
                        href="katalog.php"
                        class="hoco-button">

                        Jelajahi Menu Kami

                        <i class="bi bi-arrow-up-right"></i>

                    </a>

                </div>

            </div>

        </div>

    </section>


    <!-- =================================================
         PRODUCT COLLECTION
    ================================================== -->

    <!-- =================================================
         WHY HOMIECOZIE
    ================================================== -->



    <!-- =================================================
         TESTIMONIAL
    ================================================== -->

    <section
        class="testimonial-section section-space"
        id="testimoni">

        <div class="container">

            <div class="section-heading text-center reveal">

                <span class="section-label">
                    Customer Stories
                </span>

                <h2 class="section-title">
                    Sepatah Kata, Sejuta Bahagia
                </h2>

                <p class="section-description mx-auto">
                    Cerita dan pengalaman dari mereka yang sudah
                    menikmati menu HomieCozie.
                </p>

            </div>

        </div>


        <?php if (count($testimonials) > 0): ?>

            <div class="testimonial-marquee">

                <div class="testimonial-track">

                    <?php
                    // Duplikasi agar marquee berjalan terus
                    $testimonialLoop = array_merge(
                        $testimonials,
                        $testimonials
                    );
                    ?>

                    <?php foreach ($testimonialLoop as $testimonial): ?>

                        <div class="testimonial-card">

                            <div class="testimonial-stars">

                                <?php
                                $rating = (int) ($testimonial['rating'] ?? 5);
                                $rating = max(0, min(5, $rating));

                                for ($i = 0; $i < $rating; $i++) {
                                    echo '<i class="bi bi-star-fill"></i>';
                                }

                                for ($i = $rating; $i < 5; $i++) {
                                    echo '<i class="bi bi-star"></i>';
                                }
                                ?>

                            </div>

                            <p class="testimonial-text">
                                "<?= hocoEscape($testimonial['isi'] ?? '') ?>"
                            </p>

                            <div class="testimonial-name">
                                <?= hocoEscape($testimonial['nama'] ?? 'Customer') ?>
                            </div>

                        </div>

                    <?php endforeach; ?>

                </div>

            </div>

        <?php else: ?>

            <div class="container">

                <div class="testimonial-empty">
                    Belum ada testimoni yang ditampilkan.
                    Jadilah salah satu yang berbagi pengalaman bersama HomieCozie.
                </div>

            </div>

        <?php endif; ?>

    </section>


    <!-- =================================================
         FOOTER
    ================================================== -->

    <?php include 'footer.php'; ?>


    <!-- BACK TO TOP -->

    <button
        type="button"
        class="back-to-top"
        id="backToTop"
        aria-label="Kembali ke atas">

        <i class="bi bi-arrow-up"></i>

    </button>


    <!-- =================================================
         JAVASCRIPT
    ================================================== -->

    <script>
        document.addEventListener('DOMContentLoaded', function() {

            // =============================================
            // HERO SLIDER
            // =============================================

            const heroSlides = document.querySelectorAll('.hero-slide');
            const heroDots = document.querySelectorAll('.hero-dot');
            const heroNext = document.getElementById('heroNext');
            const heroPrev = document.getElementById('heroPrev');
            const heroSection = document.getElementById('heroSlider');

            let currentSlide = 0;
            let heroInterval = null;
            let heroResumeTimeout = null;
            let heroPaused = false;


            // Menampilkan slide
            function showHeroSlide(index) {

                if (heroSlides.length === 0) {
                    return;
                }

                currentSlide = (
                    index + heroSlides.length
                ) % heroSlides.length;

                heroSlides.forEach(function(slide, i) {

                    slide.classList.toggle(
                        'active',
                        i === currentSlide
                    );

                });

                heroDots.forEach(function(dot, i) {

                    dot.classList.toggle(
                        'active',
                        i === currentSlide
                    );

                });

            }


            // Slide berikutnya
            function nextHeroSlide() {
                showHeroSlide(currentSlide + 1);
            }


            // Slide sebelumnya
            function previousHeroSlide() {
                showHeroSlide(currentSlide - 1);
            }


            // =============================================
            // PAUSE DAN RESUME HERO SLIDER
            // =============================================

            // Menghentikan slider otomatis
            function stopHeroInterval() {
                clearInterval(heroInterval);
                heroInterval = null;
            }

            // Menjalankan slider otomatis
            function startHeroInterval() {

                stopHeroInterval();

                // Jangan jalankan jika mouse masih berada di hero
                if (heroPaused) {
                    return;
                }

                // Slider berpindah setiap 4,5 detik
                heroInterval = setInterval(function() {
                    nextHeroSlide();
                }, 4500);

            }

            // Menghentikan slider saat mouse masuk
            function pauseHeroInterval() {

                heroPaused = true;

                clearTimeout(heroResumeTimeout);

                stopHeroInterval();

            }

            // Melanjutkan slider dengan jeda 2 detik
            function resumeHeroInterval() {

                clearTimeout(heroResumeTimeout);

                heroResumeTimeout = setTimeout(function() {

                    heroPaused = false;

                    startHeroInterval();

                }, 2000);

            }

            // Event mouse hanya pada area tulisan dan gambar
            const heroInner = document.querySelector('.hero-inner');

            if (heroInner) {

                heroInner.addEventListener('mouseenter', function() {
                    pauseHeroInterval();
                });

                heroInner.addEventListener('mouseleave', function() {
                    resumeHeroInterval();
                });

            }


            // Tombol Next
            if (heroNext) {

                heroNext.addEventListener('click', function() {

                    nextHeroSlide();

                    // Reset interval jika tidak sedang pause
                    if (!heroPaused) {
                        startHeroInterval();
                    }

                });

            }


            // Tombol Previous
            if (heroPrev) {

                heroPrev.addEventListener('click', function() {

                    previousHeroSlide();

                    if (!heroPaused) {
                        startHeroInterval();
                    }

                });

            }


            // Tombol dot
            heroDots.forEach(function(dot, index) {

                dot.addEventListener('click', function() {

                    showHeroSlide(index);

                    if (!heroPaused) {
                        startHeroInterval();
                    }

                });

            });


            // Mulai slider pertama kali
            startHeroInterval();
            // =============================================
            // FILTER PRODUK
            // =============================================

            const filterButtons = document.querySelectorAll(
                '.filter-button'
            );

            const productItems = document.querySelectorAll(
                '.product-item'
            );

            filterButtons.forEach(function(button) {

                button.addEventListener('click', function() {

                    const selectedFilter = (
                        button.getAttribute('data-filter') || 'all'
                    ).toLowerCase().trim();

                    filterButtons.forEach(function(btn) {
                        btn.classList.remove('active');
                    });

                    button.classList.add('active');

                    productItems.forEach(function(item) {

                        const productCategory = (
                            item.getAttribute('data-category') || ''
                        ).toLowerCase().trim();

                        const isMatch =
                            selectedFilter === 'all' ||
                            productCategory === selectedFilter;

                        item.classList.toggle(
                            'hidden',
                            !isMatch
                        );

                    });

                });

            });


            // =============================================
            // FAVORITE BUTTON
            // =============================================

            const favoriteButtons = document.querySelectorAll(
                '.product-favorite'
            );

            favoriteButtons.forEach(function(button) {

                button.addEventListener('click', function() {

                    button.classList.toggle('active');

                    const icon = button.querySelector('i');

                    if (icon) {

                        if (button.classList.contains('active')) {
                            icon.classList.remove('bi-heart');
                            icon.classList.add('bi-heart-fill');
                        } else {
                            icon.classList.remove('bi-heart-fill');
                            icon.classList.add('bi-heart');
                        }

                    }

                });

            });


            // =============================================
            // SCROLL REVEAL
            // =============================================

            const revealElements = document.querySelectorAll(
                '.reveal'
            );

            if ('IntersectionObserver' in window) {

                const revealObserver = new IntersectionObserver(
                    function(entries, observer) {

                        entries.forEach(function(entry) {

                            if (entry.isIntersecting) {

                                entry.target.classList.add('show');

                                observer.unobserve(entry.target);
                            }

                        });

                    }, {
                        threshold: 0.12
                    }
                );

                revealElements.forEach(function(element) {
                    revealObserver.observe(element);
                });

            } else {

                revealElements.forEach(function(element) {
                    element.classList.add('show');
                });

            }


            // =============================================
            // BACK TO TOP
            // =============================================

            const backToTop = document.getElementById(
                'backToTop'
            );

            function handleScroll() {

                if (window.scrollY > 400) {
                    backToTop.classList.add('show');
                } else {
                    backToTop.classList.remove('show');
                }

            }

            window.addEventListener(
                'scroll',
                handleScroll
            );

            if (backToTop) {

                backToTop.addEventListener('click', function() {

                    window.scrollTo({
                        top: 0,
                        behavior: 'smooth'
                    });

                });

            }

            handleScroll();

        });
    </script>

    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
    </script>

</body>

</html>