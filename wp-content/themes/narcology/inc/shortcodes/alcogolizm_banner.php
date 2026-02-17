<?php
if (!defined('ABSPATH')) exit();

function alc_clean($content) {
    $content = do_shortcode($content);
    $content = preg_replace('/<br\s*\/?>/i', '', $content);
    return trim($content);
}

add_shortcode('alc_banner', function ($atts, $content = null) {
    return '<section class="hero">' . alc_clean($content) . '</section>';
});

add_shortcode('alc_banner_bg', function ($atts, $content = null) {
    $url = trim($content);
    return '
        <div class="alc-banner">
            <img class="img-banner" src="' . esc_url($url) . '" alt="">
        ';
});

add_shortcode('alc_banner_text', function ($atts, $content = null) {
    return '<div class="alcogolizm-banner-text">' . alc_clean($content) . '</div>';
});

add_shortcode('alc_banner_title', function ($atts, $content = null) {
    return '<h1 class="hero-alcogolizm-title">' . esc_html(trim($content)) . '</h1>';
});

add_shortcode('alc_banner_subtitle', function ($atts, $content = null) {
    return '<p class="alcogolizm-subtitle">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('alc_banner_service', function ($atts, $content = null) {
    return '<div class="aclogolizm-services">' . alc_clean($content) . '</div>';
});

add_shortcode('alc_service_price', function ($atts, $content = null) {
    return '<span class="aclogolizm-services-title">' . esc_html(trim($content)) . '</span>';
});

add_shortcode('alc_service_time', function ($atts, $content = null) {
    return '<p class="aclogolizm-services-subtitle">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('alc_banner_cards', function ($atts, $content = null) {
    return '<div class="banner-cards-alcogolizm">' . alc_clean($content) . '</div>';
});

add_shortcode('alc_banner_card', function ($atts, $content = null) {
    $atts = shortcode_atts(['img' => ''], $atts);
    return '
        <div class="banner-card">
            <div class="text-icon">
                <p>' . esc_html(trim($content)) . '</p>
                <img src="' . esc_url($atts['img']) . '" alt="">
            </div>
        </div>
    ';
});

add_shortcode('alc_cf', function($atts, $content = null) {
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

add_shortcode('alc_cf_title', function($atts, $content = null) {
    return '<span class="calculator__title">' . do_shortcode($content) . '</span>';
});

add_shortcode('alc_cf_terms', function($atts, $content = null) {
    return '
        <p class="calculator__terms">
            Нажимая кнопку, вы даёте согласие на обработку
            <a href="#" class="calculator__terms-link">персональных данных</a>
        </p>
    ';
});

// Поля CF7 [contact-form-7 id="a9f6187" title="calculator form"]
add_shortcode('alc_cf7', function($atts, $content = null) {
    return do_shortcode('[contact-form-7 id="b25ed26" title="calculation form"]');
});