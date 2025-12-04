<?php

if ( ! defined('ABSPATH') ) exit;

add_shortcode('healthy', function ($atts, $content = null) {
    return '<div class="healthy"><div class="healthy-text-img">' . do_shortcode($content) . '</div></div>';
});

add_shortcode('healthy_text', function ($atts, $content = null) {
    $atts = shortcode_atts(array(
        'title' => '',
    ), $atts);

    $title_html = $atts['title'] ? '<h2 class="healthy-title">' . esc_html($atts['title']) . '</h2>' : '';

    return '<div class="healthy-text">' . $title_html . alc_clean($content) . '</div>';
});

add_shortcode('healthy_p', function ($atts, $content = null) {
    return '<p>' . wp_kses_post($content) . '</p>';
});

add_shortcode('healthy_image', function ($atts) {
    $atts = shortcode_atts(array(
        'src' => '',
        'alt' => '',
    ), $atts);

    if (empty($atts['src'])) return '';

    return '<img src="' . esc_url($atts['src']) . '" alt="' . esc_attr($atts['alt']) . '">';
});
