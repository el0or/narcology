<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_banner', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<section class="hero">' . $content . '</section>';
});

add_shortcode('screen_banner_background', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="main-banner"><img src="' . esc_url($image_url) . '" alt=""></div>';
});

add_shortcode('screen_banner_title', function ($atts, $content = null) {
    return '<h1 class="hero-title">' . esc_html(trim($content)) . '</h1>';
});

add_shortcode('screen_banner_subtitle', function ($atts, $content = null) {
    return '<p class="hero-subtitle">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('screen_banner_button', function ($atts, $content = null) {
    return '<button class="hero-btn" id="wow-modal-id-1">' . esc_html(trim($content)) . '</button>';
});

add_shortcode('screen_banner_cards', function ($atts, $content = null) {
    preg_match_all('/\[screen_banner_card\].*?\[\/screen_banner_card\]/', $content, $matches);
    $card_count = count($matches[0]);

    $width_class = '';
    if ($card_count == 1) {
        $width_class = 'width-100';
    } elseif ($card_count == 2) {
        $width_class = 'width-50';
    }
   
    $content = do_shortcode($content);

    return '<div class="banner-cards ' . esc_attr($width_class) . '">' . $content . '</div>';
});

add_shortcode('screen_banner_card', function ($atts, $content = null) {
    $parts = array_pad(explode('|', trim($content)), 2, '');
    $text = trim($parts[0]);
    $img = home_url('/' . ltrim(trim($parts[1]), '/'));

    $text_html = '';
    if (!empty($text)) {
        $text_html = '<p>' . esc_html($text) . '</p>';
    }

    $img_html = '';
    if (!empty($img)) {
        $img_html = '<img src="' . esc_url($img) . '" alt="">';
    }

    return '
        <div class="banner-card">
            <div class="text-icon">
                ' . $text_html . '
                ' . $img_html . '
            </div>
        </div>
    ';
});
