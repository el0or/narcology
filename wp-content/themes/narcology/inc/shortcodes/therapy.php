<?php
if ( ! defined('ABSPATH') ) exit;

add_shortcode('therapy-program', function ($atts, $content = null) {
    return '<div class="therapy-program">' . do_shortcode($content) . '</div>';
});

add_shortcode('tariff-cards-grid', function ($atts, $content = null) {
    return '<div class="tariff-cards-grid">' . do_shortcode($content) . '</div>';
});

add_shortcode('tariff-card', function ($atts, $content = null) {
    return '<div class="tariff-card">' . do_shortcode($content) . '</div>';
});

add_shortcode('tariff-header', function ($atts, $content = null) {
    return '<div class="tariff-header">' . do_shortcode($content) . '</div>';
});

add_shortcode('tariff-title', function ($atts, $content = null) {
    $text = trim($content);
    return '<span class="tariff-title">' . esc_html($text) . '</span>';
});

add_shortcode('tariff-price', function ($atts, $content = null) {
    return '<span class="tariff-price">' . do_shortcode($content) . '</span>';
});

add_shortcode('tariff-price-inner', function ($atts, $content = null) {
    $text = trim($content);
    return '<span class="tariff-price__inner">' . esc_html($text) . '</span>';
});

// Заполнять либо построчно, либо через |
add_shortcode('tariff-list', function ($atts, $content = null) {
    $items = preg_split('/[\r\n|]+/', trim(strip_tags($content)));
    $list_items = '';
    foreach ($items as $item) {
        $item = trim($item);
        if ($item !== '') {
            $list_items .= '<li>' . esc_html($item) . '</li>';
        }
    }
    return '<ul class="tariff-list">' . $list_items . '</ul>';
});

add_shortcode('tariff-btn', function ($atts, $content = null) {
    $text = trim($content);
    return '<button class="tariff-btn" id="wow-modal-id-1">' . esc_html($text) . '</button>';
});
