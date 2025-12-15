<?php
if ( ! defined('ABSPATH') ) exit;

add_shortcode('cat-quote', function ($atts, $content = null) {
    return '<div class="cat-quote">' . alc_clean($content) . '</div>';
});

add_shortcode('quote-icon-top', function ($atts, $content = null) {
    $atts = shortcode_atts(['src' => '', 'alt' => ''], $atts);
    return '<div class="quote-icon-top">
                <img src="' . esc_url($atts['src']) . '" alt="' . esc_attr($atts['alt']) . '">
            </div>';
});

add_shortcode('cat-quote-container', function ($atts, $content = null) {
    return '<div class="cat-quote-container">' . do_shortcode($content) . '</div>';
});

add_shortcode('cat-quote-title', function ($atts, $content = null) {
    $text = trim($content);
    return '<h3 class="cat-quote-title">' . esc_html($text) . '</h3>';
});

add_shortcode('cat-quote-text', function ($atts, $content = null) {
    return '<p class="cat-quote-text">' . esc_html($content) . '</p>';
});

add_shortcode('cat-quote-btn', function ($atts, $content = null) {
    $text = trim($content);
    return '<button class="cat-quote-btn">' . esc_html($text) . '</button>';
});

add_shortcode('quote-icon-bottom', function ($atts, $content = null) {
    $atts = shortcode_atts(['src' => '', 'alt' => ''], $atts);
    return '<div class="quote-icon-bottom">
                <img src="' . esc_url($atts['src']) . '" alt="' . esc_attr($atts['alt']) . '">
            </div>';
});

add_shortcode('cat-quote-text-more', function ($atts, $content = null) {
    return '<p class="cat-quote-text cat-quote-text--more">' . esc_html($content) . '</p>';
});