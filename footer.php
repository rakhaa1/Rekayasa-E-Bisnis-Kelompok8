<?php
$__fb = function_exists('appBasePath') ? appBasePath() : '';
$__sn = 'HomieCozie'; $__st = 'Cerita kecil, secangkir kopi, dan rasa yang menemani harimu.';
if (isset($pdo) && $pdo instanceof PDO && function_exists('adminSetting') === false) {
    try { $__q = $pdo->prepare("SELECT k, v FROM app_settings WHERE k IN ('site_name','site_tagline')"); $__q->execute(); foreach ($__q->fetchAll() as $__r) { if (trim((string)$__r['v']) !== '') { if ($__r['k'] === 'site_name') $__sn = $__r['v']; else $__st = $__r['v']; } } } catch (Throwable $__e) {}
}
?>
<footer class="footer-HomieCozie">
    <div class="container">

        <div class="row align-items-start gy-3 footer-main">

            <!-- Brand -->
            <div class="col-lg-4 col-md-12">
                <a href="<?= $__fb ?>/index.php" class="footer-brand">
                    <span class="brand-mark">H</span>
                    <span><?= htmlspecialchars($__sn, ENT_QUOTES, 'UTF-8') ?></span>
                </a>

                <p class="footer-desc">
                    <?= htmlspecialchars($__st, ENT_QUOTES, 'UTF-8') ?>
                </p>
            </div>

            <!-- Informasi -->
            <div class="col-lg-4 col-md-6">
                <h6 class="footer-heading">Jelajahi</h6>
                <div class="footer-links">
                    <a href="<?= $__fb ?>/user/tentankkami.php">Tentang Kami</a>
                    <a href="<?= $__fb ?>/user/kontakkami.php">Kontak Kami</a>
                    <a href="<?= $__fb ?>/user/faq.php">FAQ</a>
                    <a href="<?= $__fb ?>/user/blog.php">Blog / Berita</a>
                </div>
            </div>

            <!-- Legal -->
            <div class="col-lg-4 col-md-6">
                <h6 class="footer-heading">Informasi Legal</h6>
                <div class="footer-links">
                    <a href="<?= $__fb ?>/user/kebijakanprivasi.php">Kebijakan Privasi</a>
                    <a href="<?= $__fb ?>/user/syaratketentuan.php">Syarat dan Ketentuan</a>
                </div>

                <div class="footer-note">
                    <span class="footer-dot"></span>
                    <span>Dibuat dengan ❤️ &middot; <strong class="footer-from">untuk tugas Rekayasa E-Bisnis.</strong></span>
                </div>
            </div>

        </div>

        <div class="footer-bottom">
            <span>&copy; <?= date('Y') ?> <?= htmlspecialchars($__sn, ENT_QUOTES, 'UTF-8') ?></span>
            <span class="footer-bottom-right">A little coffee, a lot of comfort.</span>
        </div>

    </div>
</footer>

<style>
    .footer-HomieCozie {
        background: #35251E;
        color: #F5EDE1;
        margin-top: 35px;
        border-top: 3px solid #B98250;
    }

    .footer-main {
        padding-top: 27px;
        padding-bottom: 22px;
    }

    .footer-brand {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        color: #F5EDE1;
        text-decoration: none;
        font-size: 23px;
        font-weight: 750;
        letter-spacing: -0.7px;
    }

    .brand-mark {
        width: 34px;
        height: 34px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 10px 10px 10px 3px;
        background: #B98250;
        color: #35251E;
        font-family: Georgia, serif;
        font-size: 21px;
    }

    .brand-accent {
        color: #D6A574;
    }

    .footer-desc {
        color: #CBBBAA;
        font-size: 13px;
        line-height: 1.7;
        max-width: 290px;
        margin: 10px 0 0;
    }

    .footer-heading {
        color: #D6A574;
        font-size: 13px;
        font-weight: 700;
        margin: 5px 0 13px;
        letter-spacing: 0.4px;
    }

    .footer-links {
        display: flex;
        flex-wrap: wrap;
        gap: 10px 18px;
    }

    .footer-links a {
        color: #E0D3C5;
        font-size: 13px;
        text-decoration: none;
        transition: color 0.2s ease;
    }

    .footer-links a:hover {
        color: #D6A574;
    }

    .footer-note {
        display: flex;
        align-items: center;
        gap: 7px;
        color: #BFAE9D;
        font-size: 11px;
        margin-top: 17px;
        line-height: 1.5;
    }

    .footer-dot {
        width: 6px;
        height: 6px;
        flex-shrink: 0;
        border-radius: 50%;
        background: #B98250;
    }

    .footer-bottom {
        border-top: 1px solid rgba(229, 210, 181, 0.15);
        padding: 12px 0;
        display: flex;
        justify-content: space-between;
        gap: 12px;
        color: #BFAE9D;
        font-size: 11px;
    }

    .footer-bottom-right {
        color: #D6A574;
        font-style: italic;
    }

    @media (max-width: 767px) {
        .footer-main {
            padding-top: 23px;
            padding-bottom: 18px;
        }

        .footer-desc {
            margin-bottom: 5px;
        }

        .footer-bottom {
            flex-wrap: wrap;
        }
    }
</style>