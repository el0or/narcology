<?php

if ( ! defined('ABSPATH') ) exit;

add_shortcode('our_doctors', function($atts, $content = null) {
    return '
        <div class="our_doctors">
            <div class="our_doctors_grid">
                '. alc_clean($content) .'
            </div>
        </div>
    ';
});

add_shortcode('our_doctors_left_column', function($atts, $content = null) {
    return '
        <div class="our_doctors_left_column">
            '. do_shortcode($content) .'
        </div>
    ';
});

add_shortcode('our_doctors_right_column', function($atts, $content = null) {
    return '
        <div class="our_doctors_right_column">
            '. do_shortcode($content) .'
        </div>
    ';
});

add_shortcode('our_doctors_card', function($atts, $content = null) {
    $atts = shortcode_atts([
        'src'  => '',
        'alt'  => '',
        'link' => '/doctor-profile/',
    ], $atts);

    $url = esc_url($atts['link']);

    return '
        <a class="our_doctors_card" href="'. $url .'">
            <img src="' . esc_url($atts['src']) . '" alt="' . esc_attr($atts['alt']) . '">
            <div class="doctors_card_text">
            '. do_shortcode($content) .'
            </div>
        </a>
    ';
});


add_shortcode('our_doctors_card_title', function ($atts, $content = null) {
    return '<h5 class="our_doctors_card_title">' . esc_html(trim($content)) . '</h5>';
});

add_shortcode('our_doctors_card_subtitle', function ($atts, $content = null) {
    return '<p class="our_doctors_card_subtitle">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('our_doctors_cf', function($atts, $content = null) {
    $content = do_shortcode($content);
    $content = preg_replace('/\s*<br\s*\/?>\s*/i', '', $content);
    $content = trim($content);

    ob_start();
    ?>
    <div class="layout-shell">
        <div class="calculator" aria-labelledby="calculator-title">
            <div class="calculator_close">
                x
            </div>
            <?php echo $content; ?>
        </div>
    </div>
    <?php
    return ob_get_clean();
});

add_shortcode('our_doctors_cf_title', function($atts, $content = null) {
    return '<span class="calculator__title">' . do_shortcode($content) . '</span>';
});

add_shortcode('our_doctors_cf_terms', function($atts, $content = null) {
    return '
        <p class="calculator__terms">
            Нажимая кнопку, вы даёте согласие на обработку
            <a href="#" class="calculator__terms-link">персональных данных</a>
        </p>
    ';
});

// Поля CF7 [contact-form-7 id="a9f6187" title="calculator form"]
add_shortcode('our_doctors_cf7', function($atts, $content = null) {
    return do_shortcode('[contact-form-7 id="b25ed26" title="calculation form"]');
});

add_shortcode('our_doctors_rating_card', function($atts, $content = null) {
    $atts = shortcode_atts(['src' => '', 'alt' => ''], $atts);    

    return '
        <div class="our_doctors_rating_card">
            <img src="' . esc_url($atts['src']) . '" alt="">
            '. do_shortcode($content) .'
        </div>
    ';
});


add_shortcode('our_doctors_rating', function($atts, $content = null) {
    ob_start();
    ?>
    <div class="footer-rating">
        <div class="footer-rating-value-stars">
            <div class="footer-rating-value">4,9</div>
            <div class="footer-rating-stars">
                <svg viewBox="0 0 24 24" fill="#fbbf24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                <svg viewBox="0 0 24 24" fill="#fbbf24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                <svg viewBox="0 0 24 24" fill="#fbbf24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                <svg viewBox="0 0 24 24" fill="#fbbf24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                <div class="footer-star-partial-wrapper">
                    <svg class="footer-star-bg" viewBox="0 0 24 24" fill="#e5e7eb"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                    <svg class="footer-star-fill" viewBox="0 0 24 24" fill="#fbbf24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                </div>
            </div>
        </div>
        <div class="footer-rating-text">Отзывы о клинике</div>
    </div>
    <?php

    return ob_get_clean();
});

add_shortcode('our_doctors_banner', function($atts, $content = null) {
    $atts = shortcode_atts([
        'img' => '',
    ], $atts);

    $img = $atts['img'] ?: get_theme_mod(
        'our_doctors_banner_image',
        get_template_directory_uri() . '/assets/images/banner-doctor.png'
    );

    $style = $img ? ' style="background-image: url(' . esc_url($img) . ');"' : '';

    return '
        <div class="our_doctors_banner"' . $style . '>
            <h2 class="section-title-h2 background_color">' . esc_html(trim($content)) . '</h2>
        </div>
    ';
});