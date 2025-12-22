<?php
if ( ! defined('ABSPATH') ) exit;

add_shortcode('screen_photos', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="photos"><div class="certificatesSwiper swiper"><div class="swiper-wrapper">' . $content . '</div></div></div>';
});

add_shortcode('screen_photos_item', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="swiper-slide"><div class="block-photos-item"><img decoding="async" src="' .
        esc_url($image_url) .
        '" alt=""></div></div>';
});
