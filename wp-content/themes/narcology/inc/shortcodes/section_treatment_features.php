<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_treatment_features', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="treatment-features">' . $content . '</div>';
});

add_shortcode('screen_treatment_features_subtitle', function ($atts, $content = null) {
    return '<div class="treatment-title-subtitle"><p class="treatment-subtitle">' .
        esc_html(trim($content)) .
        '</p></div>';
});

add_shortcode('screen_treatment_features_cards', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="treatment-card-grid">' . $content . '</div>';
});

add_shortcode('screen_treatment_features_card', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="treatment-card">' . $content . '</div>';
});

add_shortcode('screen_treatment_features_card_icon', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="treatment-card-icon"><img src="' . esc_url($image_url) . '" alt=""></div>';
});

add_shortcode('screen_treatment_features_card_title', function ($atts, $content = null) {
    return '<h3 class="treatment-card-title">' . esc_html(trim($content)) . '</h3>';
});

add_shortcode('screen_treatment_features_card_list', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<ul class="treatment-card-list">' . $content . '</ul>';
});

add_shortcode('screen_treatment_features_card_item', function ($atts, $content = null) {
    return '<li>' . esc_html(trim($content)) . '</li>';
});

add_shortcode('screen_treatment_features_card_item_bold', function ($atts, $content = null) {
    return '<li><strong>' . esc_html(trim($content)) . '</strong></li>';
});

add_shortcode('screen_treatment_features_card_button', function ($atts, $content = null) {
    return '<button class="treatment-card-btn" id="wow-modal-id-1">' . esc_html(trim($content)) . '</button>';
});
