<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_guarantees', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="guarantees"><div class="guarantees-grid-img">' . $content . '</div></div>';
});

add_shortcode('screen_guarantees_img', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="guarantees-img"><img src="' . esc_url($image_url) . '" alt=""></div>';
});

add_shortcode('screen_guarantees_grid', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="guarantee-grid">' . $content . '</div>';
});

add_shortcode('screen_guarantees_quadrant', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="guarantee-quadrant">' . $content . '</div>';
});

add_shortcode('screen_guarantees_quadrant_icon', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="guarantee-icon"><img src="' . esc_url($image_url) . '" alt=""></div>';
});

add_shortcode('screen_guarantees_quadrant_text', function ($atts, $content = null) {
    return '<p class="guarantee-text">' . esc_html(trim($content)) . '</p>';
});
