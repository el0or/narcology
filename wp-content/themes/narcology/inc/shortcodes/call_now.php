<?php 
if (!defined('ABSPATH')) exit();


add_shortcode('call_banner', function ($atts, $content = null) {
    return '<section class="call_now">' . do_shortcode($content) . '</section>';
});

add_shortcode('call_banner_bg', function ($atts, $content = null) {
    $url = trim($content);
    return '
        <div class="call-banner">
            <img class="img-banner" src="' . do_shortcode($url) . '" alt="">
        ';
});

add_shortcode('call_banner_text', function ($atts, $content = null) {
    return '<div class="call-banner-text">' . do_shortcode($content) . '</div></div>';
});

add_shortcode('call_titlesub', function ($atts, $content = null) {
    return '<div class="call-title-subtitle">'. alc_clean($content) .'</div>';
});

add_shortcode('call_title', function ($atts, $content = null) {
    return '<p class="call-title">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('call_subtitle', function ($atts, $content = null) {
    return '<p class="call-subtitle">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('call_number', function ($atts, $content = null) {
    return '<span class="call-number">' . esc_html(trim($content)) . '</span>';
});

add_shortcode('call_button', function ($atts, $content = null) {
    return '<button class="btn" id="wow-modal-id-1">' . esc_html(trim($content)) . '</button>';
});