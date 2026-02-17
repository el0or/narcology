<?php 
if (!defined('ABSPATH')) exit();

add_shortcode('we_offer' ,function($atts, $content = null) {
    return '<div class="we-offer">'. do_shortcode($content) .'</div>';
});

add_shortcode('we_offer_cards_img' ,function($atts, $content = null) {
    $atts = shortcode_atts(['img' => ''], $atts);
    
    return '
        <div class="offer-cards-img">
            <div class="offer-cards">
                '. do_shortcode($content) .'
            </div>
            <img src="' . esc_url($atts['img']) . '" alt="">
        </div>';
});

add_shortcode('we_offer_cards_grid' ,function($atts, $content = null) {
    return '<div class="offer-cards-grid">'. do_shortcode($content) .'</div>';
});

add_shortcode('we_offer_card' ,function($atts, $content = null) {
    $atts = shortcode_atts(['img' => ''], $atts);

    return '
        <div class="offer-card">
            <img src="' . esc_url($atts['img']) . '" alt="">
            <p class="offer-card-text">' . alc_strip_wp_autop($content) . '</p>
        </div>
    ';
});

add_shortcode('we_offer_postscript', function ($atts, $content = null) {
    return '<p class="postscript">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('price_card' ,function($atts, $content = null) {
    $atts = shortcode_atts(['img' => ''], $atts);

    return '
        <div class="price-card">
            <div class="price-card-text">
                '. alc_clean($content) .'
            </div>
            <img src="' . esc_url($atts['img']) . '" alt="">
        </div>
    ';
});

add_shortcode('price_card_title', function ($atts, $content = null) {
    return '<span class="price-card-title">' . esc_html(trim($content)) . '</span>';
});

add_shortcode('price_card_desc', function ($atts, $content = null) {
    return '<p class="price-card-desc">' . esc_html(trim($content)) . '</p>';
});