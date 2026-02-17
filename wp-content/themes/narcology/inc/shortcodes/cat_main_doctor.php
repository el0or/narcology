<?php
if ( ! defined('ABSPATH') ) exit;

add_shortcode('main-doctor', function ($atts, $content = null) {
    return '<div class="main-doctor">' . do_shortcode($content) . '</div>';
});

add_shortcode('main-doctor-content', function ($atts, $content = null) {
    return '<div class="main-doctor-content">' . do_shortcode($content) . '</div>';
});

add_shortcode('main-doctor-text', function ($atts, $content = null) {
    return '<div class="main-doctor-text">' . do_shortcode($content) . '</div>';
});

add_shortcode('main-doctor-p', function ($atts, $content = null) {
    return '<p class="main-doctor-p">' . esc_html($content) . '</p>';
});

add_shortcode('main-doctor-docs', function ($atts, $content = null) {
    return '<div class="main-doctor-docs">
                <div class="certificatesSwiper swiper">
                    <div class="swiper-wrapper">' . do_shortcode($content) . '</div>
                </div>
            </div>';
});

add_shortcode('doc-card', function ($atts, $content = null) {
    $atts = shortcode_atts(['src' => '', 'alt' => ''], $atts);

    return '<div class="swiper-slide">
                <div class="doc-card">
                    <img src="' . esc_url($atts['src']) . '" alt="' . esc_attr($atts['alt']) . '">
                </div>
            </div>';
});

add_shortcode('main-doctor-info', function ($atts, $content = null) {
    return '<div class="main-doctor-info">' . do_shortcode($content) . '</div>';
});

add_shortcode('info-name', function ($atts, $content = null) {
    return '<div class="info-name">' . esc_html($content) . '</div>';
});

add_shortcode('info-tags', function ($atts, $content = null) {
    return '<div class="info-tags">' . alc_clean($content) . '</div>';
});

add_shortcode('tag', function ($atts, $content = null) {
    return '<span class="tag">' . esc_html($content) . '</span>';
});

add_shortcode('main-doctor-photo', function ($atts, $content = null) {
    $atts = shortcode_atts(['src' => '', 'alt' => ''], $atts);
    return '<div class="main-doctor-photo">
                <img src="' . esc_url($atts['src']) . '" alt="' . esc_attr($atts['alt']) . '">
            </div>';
});
