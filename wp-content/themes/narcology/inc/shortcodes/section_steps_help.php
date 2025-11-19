<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_steps_help', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="steps-help">' . $content . '</div>';
});

add_shortcode('screen_steps_help_subtitle', function ($atts, $content = null) {
    return '<div class="steps-help-title-subtitle"><p class="steps-help-subtitle">' .
        esc_html(trim($content)) .
        '</p></div>';
});

add_shortcode('screen_steps_help_cards', function ($atts, $content = null) {

    preg_match_all(
        '/\[screen_steps_help_card\].*?\[\/screen_steps_help_card\]/s',
        $content,
        $matches,
    );
    $card_count = count($matches[0]);

    $width_class = '';
    if ($card_count == 1) {
        $width_class = 'width-100';
    } elseif ($card_count == 2) {
        $width_class = 'width-50';
    }

    $content = do_shortcode($content);

    $class_attr = $width_class ? ' ' . esc_attr($width_class) : '';
    return '<div class="steps-help-grid' . $class_attr . '">' . $content . '</div>';
});

add_shortcode('screen_steps_help_card', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="steps-help-card">' . $content . '</div>';
});

add_shortcode('screen_steps_help_card_icon', function ($atts, $content = null) {
    $image_url = trim($content);
    return '<div class="steps-help-card-icon"><img src="' . esc_url($image_url) . '" alt=""></div>';
});

add_shortcode('screen_steps_help_card_title', function ($atts, $content = null) {
    return '<h4 class="steps-help-card-title">' . esc_html(trim($content)) . '</h4>';
});
