<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_services_price', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="services-price"><div class="pricing">' . $content . '</div></div>';
});

add_shortcode('screen_services_price_pricing_list', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="pricing__list">' . $content . '</div>';
});
add_shortcode('screen_services_price_pricing_items', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<ul class="pricing__items">' . $content . '</ul>';
});

add_shortcode('screen_services_price_pricing_item', function ($atts, $content = null) {
    $parts = array_pad(explode('|', trim($content)), 2, '');
    $name = trim($parts[0]);
    $price = trim($parts[1]);

    return sprintf(
        '<li class="pricing__item">' .
            '<span class="pricing__service">%s</span>' .
            '<span class="pricing__price">%s</span>' .
            '</li>',
        esc_html($name),
        esc_html($price),
    );
});

add_shortcode('screen_services_price_button', function ($atts, $content = null) {
    return '<button class="pricing__button">' . esc_html(trim($content)) . '</button>';
});
add_shortcode('screen_services_price_visual', function ($atts, $content = null) {
    $parts = array_pad(explode('|', trim($content)), 2, '');
    $image_url = trim($parts[0]);
    $alt_text = trim($parts[1]);

    return '<div class="pricing__visual">' .
        '<img src="' .
        esc_url($image_url) .
        '" alt="' .
        esc_attr($alt_text) .
        '" />' .
        '</div>';
});
