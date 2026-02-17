<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_cards', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="services-clinic">' . $content . '</div>';
});

add_shortcode('screen_cards_section', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="services-section">' . $content . '</div>';
});

add_shortcode('screen_cards_grid', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="service-card-grid">' . $content . '</div>';
});

add_shortcode('screen_cards_card', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="service-card">' . $content . '</div>';
});

add_shortcode('screen_cards_card_header', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="card-header">' . $content . '</div>';
});

add_shortcode('screen_cards_card_title', function ($atts, $content = null) {
    return '<h3>' . esc_html(trim($content)) . '</h3>';
});

add_shortcode('screen_cards_card_content', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="card-content">' . alc_clean($content) . '</div>';
});

add_shortcode('screen_cards_card_description', function ($atts, $content = null) {
    return '<p class="placeholder-text">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('screen_cards_card_image', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="service-card-img"><img src="' . esc_url($image_url) . '" alt=""></div>';
});

add_shortcode('screen_cards_card_text', function ($atts, $content = null) {
    return '<div class="service-card-img"><p class="placeholder-text">' . esc_html(trim($content)) . '</p></div>';
});

add_shortcode('screen_cards_card_list', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<ul class="service-card-list">' . $content . '</ul>';
});

add_shortcode('screen_cards_card_list_item', function ($atts, $content = null) {
    return '<li>' . wp_kses_post(trim($content)) . '</li>';
});

add_shortcode('screen_cards_card_price', function ($atts, $content = null) {
    $parts = array_pad(explode('|', trim($content)), 2, '');
    $price_value = trim($parts[0]);
    $price_unit = trim($parts[1]);
    
    $price_html = '';
    if (!empty($price_value) && !empty($price_unit)) {
        $price_html = 'от <b>' . esc_html($price_value) . '</b> / ' . esc_html($price_unit);
    } elseif (!empty($price_value)) {
        $price_html = esc_html($price_value);
    }
    
    return '<p class="price-text">' . $price_html . '</p>';
});

add_shortcode('screen_cards_service_card_button', function ($atts, $content = null) {
    $atts = shortcode_atts([
        'url' => '',
    ], $atts);

    $text = esc_html(trim($content));
    $url  = esc_url($atts['url']);
    
    return '<a class="learn-more-btn" href="' . $url . '">' . $text . '</a>';
});

