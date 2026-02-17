<?php

if ( ! defined('ABSPATH') ) exit;

add_shortcode('pricing', function ($atts, $content = null) {
    return '<div class="pricing"><div class="pricing__wrap">' . do_shortcode($content) . '</div></div>';
});

add_shortcode('pricing_header', function ($atts) {
    $atts = shortcode_atts(array(
        'title' => '',
        'subtitle' => '',
    ), $atts);

    $title_html = $atts['title'] ? '<h2 class="pricing__title">' . esc_html($atts['title']) . '</h2>' : '';
    $subtitle_html = $atts['subtitle'] ? '<p class="pricing__subtitle">' . esc_html($atts['subtitle']) . '</p>' : '';

    return '<header class="pricing__header">' . $title_html . $subtitle_html . '</header>';
});

add_shortcode('pricing_list', function ($atts, $content = null) {
    $items_count = 0;
    if ($content) {
        preg_match_all('/\[pricing_item\b/i', $content, $m);
        $items_count = isset($m[0]) ? count($m[0]) : 0;
    }

    $classes = ['pricing__list'];
    if ($items_count > 10) {
        $classes[] = 'pricing__list--scroll';
    }

    return sprintf(
        '<ul class="%s" data-items="%d">%s</ul>',
        esc_attr(implode(' ', $classes)),
        (int) $items_count,
        do_shortcode($content)
    );
});


add_shortcode('pricing_item', function ($atts) {
    $atts = shortcode_atts(array(
        'name' => '',
        'price' => '',
        'free' => false,
    ), $atts);

    $price_class = $atts['free'] ? ' pricing-item__price--free' : '';
    $price_html = $atts['price'] ? '<span class="pricing-item__price' . $price_class . '">' . esc_html($atts['price']) . '</span>' : '';

    if (!$atts['price']) {
        return '<li class="pricing-item"><span class="pricing-item__name">' . esc_html($atts['name']) . '</span></li>';
    }

    return '<li class="pricing-item">' .
           '<span class="pricing-item__name">' . esc_html($atts['name']) . '</span>' .
           '<span class="pricing-item__dots" aria-hidden="true"></span>' .
           $price_html .
           '</li>';
});

add_shortcode('screen_pricing_buttons_wrap', function ($atts, $content = null) {
    return '<div class="pricing__buttons-wrap">' . alc_clean($content) . '</div>';
});

add_shortcode('screen_pricing_button', function ($atts, $content = null) {
     $atts = shortcode_atts([
        'src'  => '',
        'alt'  => '',
        'link' => '/uslugi/',
    ], $atts);

    $url = esc_url($atts['link']);
    $text = esc_html(trim($content));
    return '<a class="pricing__cta" href="'. $url .'">' . $text . '</a>';
});