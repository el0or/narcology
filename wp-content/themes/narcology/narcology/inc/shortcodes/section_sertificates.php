<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_sertificates', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="sertificates"><div class="block-sertificates">' . $content . '</div></div>';
});

add_shortcode('screen_sertificates_item', function ($atts, $content = null) {
    $image_url = trim($content);
    return '<div class="block-sertificates-item"><img src="' .
        esc_url($image_url) .
        '" alt=""></div>';
});
