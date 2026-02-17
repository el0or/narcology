<?php
if ( ! defined('ABSPATH') ) exit;

add_shortcode('disclaimer_wrap', function($atts, $content = null) {
    return '<div class="disclaimer-wrap">' . alc_clean(wp_kses_post($content)) . '</div>';
});

add_shortcode('disclaimer_header', function($atts, $content = null) {
    return '<div class="disclaimer-header">' . alc_clean(wp_kses_post($content)) . '</div>';
});

add_shortcode('disclaimer_icon', function() {
    return '
    <span class="disclaimer-icon" aria-hidden="true">
        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">            
            <rect x="10.6" y="5.2" width="2.8" height="11.5" rx="0.6" fill="#2b2b2b"/>
            <rect x="10.6" y="18.3" width="2.8" height="2.8" rx="0.6" fill="#2b2b2b"/>
        </svg>
    </span>';
});


add_shortcode('disclaimer_title', function($atts, $content = null) {
    return '<p class="disclaimer-title">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('disclaimer_body', function($atts, $content = null) {
    return '<div class="disclaimer-body">' . do_shortcode(wp_kses_post($content)) . '</div>';
});

add_shortcode('disclaimer_p', function($atts, $content = null) {
    return '<p>' . do_shortcode(wp_kses_post($content)) . '</p>';
});

add_shortcode('disclaimer_text', function($atts, $content = null) {
    return '<strong class="disclaimer-strong">' . esc_html(trim($content)) . '</strong>';
});
