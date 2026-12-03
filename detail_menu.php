<?php
/**
 * Detail produk + pemilihan varian (menggantikan "Lihat Detail" dan "Pesan" terpisah).
 * Grup pilihan hanya tampil bila dikonfigurasi admin (tabel product_options) dan sesuai kategori.
 * Harga final selalu dihitung ulang di server (cart_action.php -> variantResolve); total di halaman ini hanya estimasi.
 */
require_once __DIR__ . '/includes/session.php';
require_once __DIR__ . '/includes/db.php';
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/cart.php';
require_once __DIR__ . '/includes/favorites.php';
require_once __DIR__ . '/includes/variants.php';
require_once __DIR__ . '/includes/product_labels.php';
require_once __DIR__ . '/includes/home_sections.php';

$id = (int)($_GET['id'] ?? 0);
$s = $pdo->prepare('SELECT p.*, c.nama AS kategori FROM products p LEFT JOIN categories c ON c.id = p.category_id WHERE p.id = ?');
$s->execute([$id]);
$product = $s->fetch();
if (!$product) { http_response_code(404); exit('Menu tidak ditemukan.'); }

$loggedIn   = isUserLoggedIn();
$groups     = variantGroups($pdo, $id);
$noteOk     = variantNoteAllowed($pdo, $id);
$labelMap   = labelComputeMap($pdo);
$basePrice  = shopFinalPrice($product);
$onPromo    = $basePrice < (float)$product['harga'];
$stok       = max(0, (int)$product['stok']);
$inCart     = (int)(cartRaw()[$id] ?? 0);
$maxQty     = max(0, $stok - $inCart);
$isFav      = $loggedIn && in_array($id, shopFavIds($pdo, (int)$_SESSION['user_id']), true);
$rating     = null;
try {
    $r = $pdo->prepare("SELECT ROUND(AVG(rating),1) a, COUNT(*) n FROM testimonials WHERE status = 'Tampil' AND product_id = ?");
    $r->execute([$id]); $row = $r->fetch();
    if ($row && (int)$row['n'] > 0) $rating = $row;
} catch (Throwable $e) { error_log('Rating detail: ' . $e->getMessage()); }
$rp = fn($n) => 'Rp ' . number_format((float)$n, 0, ',', '.');
?><!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= e($product['nama']) ?> — Homie.Cozie</title>
    <?php require __DIR__ . '/includes/head_icons.php'; ?>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="assets/home.css?v=4" rel="stylesheet">
    <link href="assets/detail.css?v=4" rel="stylesheet">
    <style>body{margin:0;background:#fff9ef}</style>
</head>
<body>
<?php $base = ''; $activeNav = 'katalog'; include 'includes/navbar.php'; ?>
<main class="dt" id="konten">
    <nav class="dt-crumb" aria-label="Jejak halaman">
        <a href="<?= $loggedIn ? 'user/indexUser.php' : 'beranda.php' ?>">Beranda</a><i class="bi bi-chevron-right" aria-hidden="true"></i>
        <a href="katalog.php" data-back-catalog>Katalog</a><i class="bi bi-chevron-right" aria-hidden="true"></i>
        <span aria-current="page"><?= e($product['nama']) ?></span>
    </nav>
    <a class="dt-back" href="katalog.php" data-back-catalog><i class="bi bi-arrow-left" aria-hidden="true"></i> Kembali ke katalog</a>
    <div class="dt-grid">
        <section class="dt-media" aria-label="Foto produk">
            <div class="dt-photo">
                <?php if (!empty($product['gambar'])): ?>
                    <img src="uploads/products/<?= e($product['gambar']) ?>" alt="<?= e($product['nama']) ?>" width="800" height="800" fetchpriority="high"
                         onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
                    <div class="hc-noimg" style="display:none"><i class="bi bi-cup-hot"></i></div>
                <?php else: ?><div class="hc-noimg"><i class="bi bi-cup-hot"></i></div><?php endif; ?>
                <?= shopLabelStack($product, $labelMap) ?>
                <?php if ($loggedIn): ?><?= shopFavButton($id, $isFav) ?><?php endif; ?>
            </div>
            <div class="dt-stock <?= $stok <= 0 ? 'out' : ($stok <= 5 ? 'low' : 'ok') ?>" role="status">
                <i class="bi <?= $stok <= 0 ? 'bi-x-circle' : 'bi-check-circle' ?>" aria-hidden="true"></i>
                <?= $stok <= 0 ? 'Stok habis' : ($stok <= 5 ? 'Stok menipis — tersisa ' . $stok : 'Tersedia — stok ' . $stok) ?>
            </div>
        </section>

        <section class="dt-info">
            <?php if (!empty($product['kategori'])): ?><span class="dt-cat"><?= e(trim($product['kategori'])) ?></span><?php endif; ?>
            <h1><?= e($product['nama']) ?></h1>
            <div class="dt-price">
                <strong><?= e($rp($basePrice)) ?></strong>
                <?php if ($onPromo): ?><s><?= e($rp($product['harga'])) ?></s><span class="dt-promo">-<?= e(shopPromoPercentText($product)) ?>%</span><?php endif; ?>
            </div>
            <?php if ($onPromo): $dUntil = shopPromoDateText($product['promo_berakhir'] ?? null); $dTerms = trim((string)($product['promo_syarat'] ?? '')); if ($dUntil !== '' || $dTerms !== ''): ?>
                <div class="dt-promo-info" role="note">
                    <?php if ($dUntil !== ''): ?><div><i class="bi bi-clock" aria-hidden="true"></i> Promo berlaku sampai <strong><?= e($dUntil) ?></strong></div><?php endif; ?>
                    <?php if ($dTerms !== ''): ?><div><i class="bi bi-info-circle" aria-hidden="true"></i> <strong>Syarat penggunaan:</strong> <?= nl2br(e($dTerms)) ?></div><?php endif; ?>
                </div>
            <?php endif; endif; ?>
            <div class="dt-rating">
                <?php if ($rating): ?><?= homeStars((float)$rating['a']) ?> <strong><?= e((string)$rating['a']) ?></strong> <small>(<?= (int)$rating['n'] ?> ulasan)</small>
                <?php else: ?><small>Belum ada ulasan</small><?php endif; ?>
            </div>
            <?php if (trim((string)$product['deskripsi']) !== ''): ?><p class="dt-desc"><?= nl2br(e((string)$product['deskripsi'])) ?></p><?php endif; ?>

            <form id="variantForm" novalidate>
                <input type="hidden" name="action" value="add">
                <input type="hidden" name="product_id" value="<?= $id ?>">

                <?php foreach ($groups as $group => $options):
                    $m = variantEffectiveMeta($pdo, $id, $group);
                    $multi = !empty($m['multi']); $req = !empty($m['required']);
                    $gid = 'g_' . md5($group); ?>
                    <fieldset class="dt-group" data-group="<?= e($group) ?>" data-required="<?= $req ? '1' : '0' ?>" aria-describedby="<?= $gid ?>_err">
                        <legend><?= e($group) ?> <span class="dt-tag <?= $req ? 'req' : '' ?>"><?= $req ? 'Wajib dipilih' : ($multi ? 'Opsional · boleh lebih dari satu' : 'Opsional') ?></span></legend>
                        <div class="dt-opts">
                            <?php foreach ($options as $o): $delta = (float)$o['price_delta']; ?>
                                <label class="dt-opt">
                                    <input type="<?= $multi ? 'checkbox' : 'radio' ?>" name="variants[<?= e($group) ?>]<?= $multi ? '[]' : '' ?>" value="<?= e($o['option_value']) ?>" data-extra="<?= $delta ?>">
                                    <span><?= e($o['option_value']) ?><?php if ($delta > 0): ?><small>+<?= e($rp($delta)) ?></small><?php endif; ?></span>
                                </label>
                            <?php endforeach; ?>
                        </div>
                        <div class="dt-err" id="<?= $gid ?>_err" role="alert"></div>
                    </fieldset>
                <?php endforeach; ?>

                <?php if ($noteOk): ?>
                    <div class="dt-group">
                        <label for="catatan" class="dt-label">Catatan khusus <span class="dt-tag">Opsional</span></label>
                        <textarea id="catatan" name="variants[Catatan]" rows="2" maxlength="80" placeholder="Contoh: tanpa bawang, saus dipisah"></textarea>
                        <small class="muted"><span id="noteCount">0</span>/80 karakter</small>
                    </div>
                <?php endif; ?>

                <div class="dt-qtyrow">
                    <span class="dt-label" id="qtyLabel">Jumlah</span>
                    <div class="dt-qty" role="group" aria-labelledby="qtyLabel">
                        <button type="button" id="qMinus" aria-label="Kurangi jumlah"><i class="bi bi-dash" aria-hidden="true"></i></button>
                        <input id="qty" name="qty" type="number" inputmode="numeric" min="1" max="<?= $maxQty ?>" value="1" aria-label="Jumlah" <?= $maxQty < 1 ? 'disabled' : '' ?>>
                        <button type="button" id="qPlus" aria-label="Tambah jumlah"><i class="bi bi-plus" aria-hidden="true"></i></button>
                    </div>
                    <?php if ($inCart > 0): ?><small class="muted">Sudah di keranjang: <?= $inCart ?></small><?php endif; ?>
                </div>

                <div class="dt-total" aria-live="polite">
                    <span>Total</span><strong id="total"><?= e($rp($basePrice)) ?></strong>
                </div>
                <small class="muted dt-total-note">Harga final dihitung ulang oleh sistem saat masuk keranjang.</small>

                <?php if (!$loggedIn): ?>
                    <a class="hc-btn hc-btn-primary hc-btn-block" href="login.php?role=user"><i class="bi bi-box-arrow-in-right" aria-hidden="true"></i> Masuk untuk memesan</a>
                <?php elseif ($stok <= 0): ?>
                    <button type="button" class="hc-btn hc-btn-disabled hc-btn-block" disabled>Stok habis</button>
                <?php elseif ($maxQty < 1): ?>
                    <a class="hc-btn hc-btn-outline hc-btn-block" href="keranjang.php">Jumlah di keranjang sudah mencapai stok — lihat keranjang</a>
                <?php else: ?>
                    <button type="submit" class="hc-btn hc-btn-primary hc-btn-block" id="addBtn"><i class="bi bi-cart-plus" aria-hidden="true"></i> <span>Tambah ke Keranjang</span></button>
                <?php endif; ?>
                <div id="message" role="status" aria-live="polite"></div>
            </form>
        </section>
    </div>
</main>
<?php include 'footer.php'; ?>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
(function () {
  var form = document.getElementById('variantForm'); if (!form) return;
  var BASE = <?= json_encode((float)$basePrice) ?>, MAXQ = <?= (int)$maxQty ?>;
  var qty = document.getElementById('qty'), total = document.getElementById('total'), msg = document.getElementById('message'), btn = document.getElementById('addBtn');
  var fmt = new Intl.NumberFormat('id-ID', { style: 'currency', currency: 'IDR', maximumFractionDigits: 0 });
  function q() { var n = parseInt(qty.value, 10); if (isNaN(n) || n < 1) n = 1; if (MAXQ > 0 && n > MAXQ) n = MAXQ; return n; }
  function update() {
    var d = 0;
    form.querySelectorAll('.dt-opt input:checked').forEach(function (i) { d += Number(i.dataset.extra || 0); });
    total.textContent = fmt.format((BASE + d) * q()).replace(/\u00a0/g, ' ');
  }
  form.addEventListener('change', update);
  qty.addEventListener('input', update);
  qty.addEventListener('blur', function () { qty.value = q(); update(); });
  document.getElementById('qMinus').addEventListener('click', function () { qty.value = Math.max(1, q() - 1); update(); });
  document.getElementById('qPlus').addEventListener('click', function () { qty.value = Math.min(MAXQ || 1, q() + 1); update(); });
  var note = document.getElementById('catatan'), cnt = document.getElementById('noteCount');
  if (note) note.addEventListener('input', function () { cnt.textContent = note.value.length; });
  update();

  function validate() {
    var first = null;
    form.querySelectorAll('.dt-group[data-required="1"]').forEach(function (g) {
      var ok = g.querySelector('input:checked'), e = g.querySelector('.dt-err');
      e.textContent = ok ? '' : 'Pilih ' + g.dataset.group + ' terlebih dahulu.';
      g.classList.toggle('has-error', !ok);
      if (!ok && !first) first = g;
    });
    if (first) first.querySelector('input').focus();
    return !first;
  }
  function badge(n) {
    document.querySelectorAll('.cart-badge,#cartBadge').forEach(function (b) { b.textContent = n; b.classList.toggle('d-none', !(n > 0)); });
  }
  function show(text, ok, link) {
    msg.className = ok ? 'ok' : 'bad'; msg.textContent = text;
    if (link) { var a = document.createElement('a'); a.href = link; a.textContent = ' Lihat keranjang →'; msg.appendChild(a); }
  }
  form.addEventListener('submit', function (ev) {
    ev.preventDefault(); if (!btn) return;
    msg.textContent = ''; msg.className = '';
    if (!validate()) return;
    btn.disabled = true; btn.classList.add('is-loading');
    fetch('cart_action.php', { method: 'POST', body: new URLSearchParams(new FormData(form)), credentials: 'same-origin' })
      .then(function (r) { return r.json(); })
      .then(function (d) {
        if (d.ok) { badge(d.count); show('Berhasil ditambahkan ke keranjang.', true, 'keranjang.php'); }
        else show(d.message || 'Gagal menambahkan ke keranjang.', false);
      })
      .catch(function () { show('Gagal menghubungi server. Coba lagi.', false); })
      .then(function () { btn.disabled = false; btn.classList.remove('is-loading'); });
  });
})();
</script>
<script>
/* Kembali ke katalog dengan filter & posisi scroll sebelumnya: bila pengguna datang dari katalog,
   pakai riwayat browser (history.back) sehingga kategori/pencarian/halaman dan posisi dipulihkan. */
document.querySelectorAll('[data-back-catalog]').forEach(function (a) {
  a.addEventListener('click', function (e) {
    if (e.metaKey || e.ctrlKey || e.shiftKey || e.button !== 0) return;
    var ref = document.referrer || '';
    try { if (new URL(ref).origin === location.origin && /\/katalog\.php/.test(new URL(ref).pathname) && history.length > 1) { e.preventDefault(); history.back(); } } catch (_) {}
  });
});
</script>
</body>
</html>
