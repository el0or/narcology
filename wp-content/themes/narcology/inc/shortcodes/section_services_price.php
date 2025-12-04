<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_services_price', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="service-price__panel">' . $content . '</div>';
});

add_shortcode('screen_services_price_list', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="service-price__price-list">' . $content . '</div>';
});

add_shortcode('screen_services_price_item', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="service-price__item">' . $content . '</div>';
});

add_shortcode('screen_services_price_info', function ($atts, $content = null) {
    $text = esc_html(trim($content));
    return '
    <div class="service-price__info">
        <span class="service-price__title">'. $text .'</span> 
        <span class="service-price__line"></span>
    </div>';
});

add_shortcode('screen_services_price_price', function ($atts, $content = null) {
    $text = esc_html(trim($content));
    return '<span class="service-price__price">'. $text .'</span>';
});

add_shortcode('screen_services_price_button', function ($atts, $content = null) {
    $text = esc_html(trim($content));
    return '<button class="service-price__cta">' . $text . '</button>';
});


add_shortcode('screen_services_price_visual', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="service-price__visual"><img src="' . esc_url($image_url) . '" alt=""></div>';
});
