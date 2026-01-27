<?php 
if (!defined('ABSPATH')) exit();

function alc_strip_wp_autop($content) {
    $content = preg_replace('/<br\s*\/?>/i', '', $content);

    return trim($content);
}

add_shortcode('alc_reasons', function($atts, $content = null) {
    return '
    <section class="reasons">
        ' . do_shortcode($content) . '
    </section>';
});

add_shortcode('alc_reasons_text_cards', function($atts, $content = null) {
    return '
        <div class="reasons-text-cards">
            ' . do_shortcode($content) . '
        </div>
    ';
});

add_shortcode('alc_reasons_definition', function($atts, $content = null) {
    return '
        <div class="reasons-text">
            <p class="alc-definition">' . alc_strip_wp_autop($content) . '</p>
    ';
});

add_shortcode('alc_reasons_points', function($atts, $content = null) {
    return '
            <div class="reasons-points">
                <div class="points-icon-text">
                    ' . do_shortcode($content) . '
                </div>
            </div>
    ';
});

add_shortcode('alc_reasons_point', function($atts, $content = null) {
    $atts = shortcode_atts(['img' => ''], $atts);

    return '
        <div class="points-item">
            <img src="' . esc_url($atts['img']) . '" alt="">
            <p>' . alc_strip_wp_autop($content) . '</p>
        </div>
    ';
});

add_shortcode('alc_reasons_conclusion', function($atts, $content = null) {
    return '
            <p class="alc-reason">' . alc_strip_wp_autop($content) . '</p>
        </div>
    ';
});

add_shortcode('alc_reasons_cards', function($atts, $content = null) {
    return '
        <div class="reasons-cards">
            ' . do_shortcode($content) . '
        </div>
    ';
});

add_shortcode('alc_reasons_card', function($atts, $content = null) {
    $atts = shortcode_atts([
        'img' => '',
        'date' => ''
    ], $atts);

    return '
        <div class="reasons-card">
            <div class="reasons-card-head">
                <p class="title">Проверено врачом:</p>
                <p class="date">' . esc_html($atts['date']) . '</p>
            </div>
            <hr>
            <div class="reasons-card-img-text">
                <img src="' . esc_url($atts['img']) . '" alt="">
                <div class="reasons-card-text">
                    ' . alc_clean($content) . '
                </div>
            </div>
        </div>
    ';
});

add_shortcode('alc_reasons_card_title', function($atts, $content = null) {
    return '<span class="reasons-card-title">' . esc_html(trim($content)) . '</span>';
});

add_shortcode('alc_reasons_card_subtitle', function($atts, $content = null) {
    return '<p class="reasons-card-subtitle">' . alc_strip_wp_autop($content) . '</p>';
});
