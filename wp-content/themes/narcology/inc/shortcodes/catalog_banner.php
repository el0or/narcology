<?php
if (!defined('ABSPATH')) exit();

function cat_clean($content) {
    $content = do_shortcode($content);
    $content = preg_replace('/<br\s*\/?>/i', '', $content);
    return trim($content);
}

add_shortcode('cat_banner', function ($atts, $content = null) {
    return '<div class="hero-catalog">' . cat_clean($content) . '</div>';
});

add_shortcode('cat_banner_text', function ($atts, $content = null) {
    return '<div class="catalog-text">' . cat_clean($content) . '</div>';
});

add_shortcode('cat_banner_title', function ($atts, $content = null) {
    return '<h1 class="catalog-title">' . esc_html(trim($content)) . '</h1>';
});

add_shortcode('cat_banner_list', function ($atts, $content = null) {
    return '<div class="list-banner">' . cat_clean($content) . '</div>';
});

add_shortcode('cat_banner_img', function ($atts, $content = null) {
    $atts = shortcode_atts(['src' => '', 'alt' => ''], $atts);
    return '<img src="' . esc_url($atts['src']) . '" alt="' . esc_attr($atts['alt']) . '">';
});

add_shortcode('cat_list_item', function ($atts, $content = null) {
    $atts = shortcode_atts(['img' => ''], $atts);
    return '
        <div class="list-banner-item">
            <img src="' . esc_url($atts['img']) . '" alt="">
            <p>' . esc_html(trim($content)) . '</p>
        </div>
    ';
});

add_shortcode('cat_mobile_title', function($atts, $content = null) {
    return '<div class="mobile-hero-title">' . esc_html(trim($content)) . '</div>';
});

add_shortcode('cat_mobile_phone', function($atts, $content = null) {
    $content = esc_html(trim($content));
    $tel = preg_replace('/\D+/', '', $content);
    return '<a href="tel:+'. $tel .'" class="mobile-hero-phone">' . $content . '</a>';
});


add_shortcode('cat_cf', function($atts, $content = null) {
    $content = do_shortcode($content);
    $content = preg_replace('/\s*<br\s*\/?>\s*/i', '', $content);
    $content = trim($content);

    ob_start();
    ?>
    <div class="layout-shell">
        <div class="calculator" aria-labelledby="calculator-title">
            <?php echo $content; ?>
        </div>
    </div>
    <?php
    return ob_get_clean();
});

add_shortcode('cat_cf_title', function($atts, $content = null) {
    return '<span class="calculator__title">' . do_shortcode($content) . '</span>';
});

add_shortcode('cat_cf_terms', function($atts, $content = null) {
    return '
        <p class="calculator__terms">
            Нажимая кнопку, вы даёте согласие на обработку
            <a href="#" class="calculator__terms-link">персональных данных</a>
        </p>
    ';
});

// Поля CF7 [contact-form-7 id="a9f6187" title="calculator form"]
add_shortcode('cat_cf7', function($atts, $content = null) {
    return do_shortcode('[contact-form-7 id="b25ed26" title="calculation form"]');
});