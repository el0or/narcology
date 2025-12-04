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
    
    // Обертываем каждую step-card в swiper-slide (более гибкое регулярное выражение)
    $content = preg_replace(
        '/<article\s+class=["\']step-card["\']>/i',
        '<div class="swiper-slide"><article class="step-card">',
        $content
    );
    $content = preg_replace(
        '/<\/article>/',
        '</article></div>',
        $content
    );
    
    return '<div class="swiper stepsSwiper">
        <div class="swiper-wrapper steps">' . $content . '</div>
        <span class="swiper-notification" aria-live="assertive" aria-atomic="true"></span>
    </div>';
});

add_shortcode('screen_step_card', function ($atts, $content = null) {
    $parts = array_pad(explode('|', trim($content)), 2, '');
    $text = trim($parts[0]);
    $img = home_url('/' . ltrim(trim($parts[1]), '/'));

    $img_html = '';
    if (!empty($img)) {
        $img_html = '<img src="' . esc_url($img) . '" alt="">';
    }

    $text_html = '';
    if (!empty($text)) {
        $text_html = '<p>' . esc_html($text) . '</p>';
    }

    return '
        <article class="step-card">
            ' .
        $img_html .
        '
            ' .
        $text_html .
        '
        </article>
    ';
});

add_shortcode('screen_steps_media', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="steps__image"><img src="' . esc_url($image_url) . '" alt=""></div>';
});
