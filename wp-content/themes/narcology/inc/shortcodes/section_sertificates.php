<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_sertificates', function ($atts, $content = null) {
    $content = do_shortcode($content);

    // Кнопки управления
    $prev_button = '<button class="sertificates__control sertificates__control--prev certificates-swiper-button-prev" aria-label="Назад"><span>&lt;</span></button>';
    $next_button = '<button class="sertificates__control sertificates__control--next certificates-swiper-button-next" aria-label="Вперед"><span>&gt;</span></button>';

    // Основная разметка
    return '
        <div class="sertificates">
            <div class="certificatesSwiper swiper">
                <div class="swiper-wrapper">' . $content . '</div>
            </div>
            <div class="sertificates__nav-container">' .
                $prev_button .
                $next_button .
            '</div>
        </div>';
});

add_shortcode('screen_sertificates_item', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="swiper-slide"><div class="block-sertificates-item"><img decoding="async" src="' .
        esc_url($image_url) .
        '" alt=""></div></div>';
});
