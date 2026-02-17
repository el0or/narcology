<?php 
if (!defined('ABSPATH')) exit();

add_shortcode('art_banner', function ($atts, $content = null) {
    return '<div class="hero-article">' . alc_clean($content) . '</div>';
});

add_shortcode('art_banner_bg', function ($atts, $content = null) {
    $url = trim($content);
    return '
        <div class="art-banner">
            <img class="img-banner" src="' . esc_url($url) . '" alt="">
        ';
});

add_shortcode('art_banner_text', function ($atts, $content = null) {
    return '<div class="article-banner-text">' . alc_clean($content) . '</div>';
});

add_shortcode('art_banner_title', function ($atts, $content = null) {
    return '<h1 class="hero-article-title">' . esc_html(trim($content)) . '</h1>';
});

add_shortcode('art_banner_subtitle', function ($atts, $content = null) {
    return '<p class="article-subtitle">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('art_banner_service', function ($atts, $content = null) {
    return '<div class="article-services">' . alc_clean($content) . '</div>';
});

add_shortcode('art_service_price', function ($atts, $content = null) {
    return '<h4 class="article-services-title">' . esc_html(trim($content)) . '</h4>';
});

add_shortcode('art_service_time', function ($atts, $content = null) {
    return '<p class="article-services-subtitle">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('art_banner_cards', function ($atts, $content = null) {
    return '<div class="banner-cards-article">' . alc_clean($content) . '</div>';
});

add_shortcode('art_banner_card', function ($atts, $content = null) {
    $atts = shortcode_atts(['img' => ''], $atts);
    return '
        <div class="banner-card">
            <div class="text-icon">
                <p>' . esc_html(trim($content)) . '</p>
                <img src="' . esc_url($atts['img']) . '" alt="">
            </div>
        </div>
    ';
});

add_shortcode('art_text', function ($atts, $content = null) {
    $content = alc_clean($content); 
    return '
        <div class="article-text">
            '. $content .'
        </div>
    ';
});