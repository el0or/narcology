<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<section class="container_section">' . $content . '</section>';
});

add_shortcode('screen_title', function ($atts, $content = null) {
    return '<h2 class="section-title-h2">' . esc_html(trim($content)) . '</h2>';
});

add_shortcode('screen_title_bg', function ($atts, $content = null) {
    return '<h2 class="section-title-h2 background_color">' . esc_html(trim($content)) . '</h2>';
});

add_shortcode('screen_title_h1', function ($atts, $content = null) {
    return '<h1 class="section-title-h1">' . esc_html(trim($content)) . '</h1>';
});

add_shortcode('screen_title_h1_bg', function ($atts, $content = null) {
    return '<h1 class="section-title-h1 background_color">' . esc_html(trim($content)) . '</h1>';
});
