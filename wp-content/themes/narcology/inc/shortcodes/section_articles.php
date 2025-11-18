<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_articles_card_grid', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="service-card-grid">' . $content . '</div>';
});

add_shortcode('screen_articles_card', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="service-card">' . $content . '</div>';
});

add_shortcode('screen_articles_card_header', function ($atts, $content = null) {
    return '<div class="card-header"><h2>' . esc_html(trim($content)) . '</h2></div>';
});
add_shortcode('screen_articles_card_header_placeholder_text', function ($atts, $content = null) {
    return '<p class="placeholder-text">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('screen_articles_card_img', function ($atts, $content = null) {
    $image_url = trim($content);
    return '<div class="service-card-img"><img src="' . esc_url($image_url) . '" alt=""></div>';
});

add_shortcode('screen_articles_card_content', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="card-content">' . $content . '</div>';
});

add_shortcode('screen_articles_card_content_price', function ($atts, $content = null) {
    return '<p class="pricing">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('screen_articles_card_content_video', function ($atts, $content = null) {
    $parts = array_pad(explode('|', trim($content)), 2, '');
    $video_url = trim($parts[0]) ?: '#';
    $video_link_text = trim($parts[1]);

    return '<div class="video-section">' .
        '<div class="video-placeholder"></div>' .
        '<a href="' .
        esc_url($video_url) .
        '" class="video-link">' .
        esc_html($video_link_text) .
        '</a>' .
        '</div>';
});

add_shortcode('screen_articles_card_content_button', function ($atts, $content = null) {
    return '<button class="learn-more-btn">' . esc_html(trim($content)) . '</button>';
});
