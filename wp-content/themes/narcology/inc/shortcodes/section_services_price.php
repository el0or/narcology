<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_services_price', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="service-price__panel">' . $content . '</div>';
});

add_shortcode('screen_services_price_list', function ($atts, $content = null) {
    $items_count = 0;
    if ($content) {
        preg_match_all('/\[screen_services_price_item\b/i', $content, $m);
        $items_count = isset($m[0]) ? count($m[0]) : 0;
    }

    $classes = ['service-price__price-list'];
    if ($items_count > 6) {
        $classes[] = 'service-price__price-list--scroll';
    }

    $content = do_shortcode($content);

    return sprintf(
        '<div class="%s" data-items="%d">%s</div>',
        esc_attr(implode(' ', $classes)),
        (int) $items_count,
        alc_clean($content)
    );
});

add_shortcode('screen_services_price_wrap', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="service-price__price-wrap">' . alc_clean($content) . '</div>';
});

add_shortcode('screen_services_price_item', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="service-price__item">' . $content . '</div>';
});

add_shortcode('screen_services_price_info', function ($atts, $content = null) {
    $text = esc_html(trim($content));
    return '
    <div class="service-price__info">
        <span class="service-price__title">'. $text .'</span> 
        <span class="service-price__line"></span>
    </div>';
});

add_shortcode('screen_services_price_price', function ($atts, $content = null) {
    $text = esc_html(trim($content));
    return '<span class="service-price__price">'. $text .'</span>';
});

add_shortcode('screen_services_price_button', function ($atts, $content = null) {
     $atts = shortcode_atts([
        'src'  => '',
        'alt'  => '',
        'link' => '/uslugi/',
    ], $atts);

    $url = esc_url($atts['link']);
    $text = esc_html(trim($content));
    return '<a class="service-price__cta" href="'. $url .'">' . $text . '</a>';
});


add_shortcode('screen_services_price_visual', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="service-price__visual"><img src="' . esc_url($image_url) . '" alt=""></div>';
});
