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

add_shortcode('screen_steps', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="steps-img">' . $content . '</div>';
});

add_shortcode('screen_steps_list', function ($atts, $content = null) {
    $content = do_shortcode($content);
    $content = preg_replace('/\s*<br\s*\/?>\s*/i', '', $content);
    $content = trim($content);
    return '<div class="steps">' . $content . '</div>';
});

add_shortcode('screen_step_card', function ($atts, $content = null) {
    $atts = shortcode_atts([
        'img' => ''
    ], $atts);

    $text = esc_html(trim($content));
    $img  = esc_url($atts['img']);

    return '
        <article class="step-card">
            <img src="' . $img . '" alt="">
            <p>' . $text . '</p>
        </article>
    ';
});

add_shortcode('screen_steps_media', function ($atts, $content = null) {
    $image_url = trim($content);
    return '<div class="steps__image"><img src="' . esc_url($image_url) . '" alt=""></div>';
});