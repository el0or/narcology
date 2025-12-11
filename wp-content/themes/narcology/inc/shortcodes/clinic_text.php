<?php

if ( ! defined('ABSPATH') ) exit;


add_shortcode('clinic_text_block', function($atts, $content = null) {
    return '
        <div class="clinic_block">
            <div class="clinic_block_text">
                '. do_shortcode($content) .'
            </div>
        </div>
    ';
});

add_shortcode('clinic_text', function($atts, $content = null) {
    return '<p class="clinic_block_subtitle">' . alc_clean(trim($content)) . '</p>';
});

add_shortcode('clinic_text_title', function ($atts, $content = null) {
    return '<h3 class="clinic_block_title">' . esc_html(trim($content)) . '</h3>';
});