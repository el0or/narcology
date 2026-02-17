<?php
if ( ! defined('ABSPATH') ) exit;

add_shortcode('addiction', function ($atts, $content = null) {
    return '<section class="addiction"><div class="addiction__inner">' . do_shortcode($content) . '</div></section>';
});

add_shortcode('addiction_left', function ($atts, $content = null) {
    return '<div class="addiction__left">' . do_shortcode($content) . '</div>';
});

add_shortcode('addiction_title', function ($atts, $content = null) {
    return '<h2 class="addiction__title">' . wp_kses_post($content) . '</h2>';
});

add_shortcode('addiction_btn_primary', function ($atts, $content = null) {
    $text = trim($content);
    return '<button class="addiction__btn addiction__btn--primary" id="wow-modal-id-1">' . esc_html($text) . '</button>';
});

add_shortcode('addiction_right', function ($atts, $content = null) {
    return '<div class="addiction__right">' . do_shortcode($content) . '</div>';
});

add_shortcode('addiction_text', function ($atts, $content = null) {
    return '<p class="addiction__text">' . do_shortcode($content) . '</p>';
});

add_shortcode('addiction_btn_secondary', function ($atts, $content = null) {
    $text = trim($content);
    return '<button class="addiction__btn addiction__btn--secondary">' . esc_html($text) . '</button>';
});

add_shortcode('addiction_text_more', function ($atts, $content = null) {
    return '<p class="addiction__text addiction__text--more">' . do_shortcode($content) . '</p>';
});

