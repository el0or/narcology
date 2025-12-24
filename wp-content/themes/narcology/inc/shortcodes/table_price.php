<?php
if ( ! defined('ABSPATH') ) exit;

add_shortcode('table_price', function ($atts, $content = null) {
    return '<section class="doctor-profile">'. do_shortcode($content) .'</section>';
});

add_shortcode('table_price_post_title', function ($atts, $content = null) {
    return '<h3 class="doctor-profile__post_title">'. esc_html($content) .'</h3>';
});

add_shortcode('table_price_tabs_content', function ($atts, $content = null) {
    $content = do_shortcode($content);
    // сброс счётчика активной панели
    $GLOBALS['table_price_tab_panel_counter'] = 0;
    return '<div class="doctor-profile__tabs-content">'. $content .'</div>';
});

add_shortcode('table_price_tab_panel', function ($atts, $content = null) {
    $a = shortcode_atts([
        'slug' => '',
    ], $atts, 'table_price_tab_panel');

    $slug = sanitize_title($a['slug']);
    if (!$slug) return '';

    if (!isset($GLOBALS['table_price_tab_panel_counter'])) {
        $GLOBALS['table_price_tab_panel_counter'] = 0;
    }
    $GLOBALS['table_price_tab_panel_counter']++;
    $is_first = ($GLOBALS['table_price_tab_panel_counter'] === 1);

    $class = 'doctor-profile__tab-panel';
    if ($is_first) {
        $class .= ' doctor-profile__tab-panel--active';
    }

    return '<div class="'. esc_attr($class) .'" data-panel="'. esc_attr($slug) .'">'. do_shortcode($content) .'</div>';
});

add_shortcode('price_table', function ($atts, $content = null) {
    return '
    <div class="table-price">
        <div class="table-price__grid">'.
            do_shortcode($content)
        .'</div>
    </div>';
});

add_shortcode('price_row', function ($atts, $content = null) {
    $a = shortcode_atts([
        'name'  => '',
        'price' => '',
        'btn'   => 'ЗАКАЗАТЬ',
        'href'  => '#',
    ], $atts, 'price_row');

    $name  = wp_kses_post($a['name']);
    $desc  = wpautop(do_shortcode($content));
    $price = esc_html($a['price']);
    $btn   = esc_html($a['btn']);
    $href  = esc_url($a['href']);

    return '
    <div class="table-price__row">
        <div class="table-price__cell table-price__cell--title">
            <div class="table-price__name">'. $name .'</div>
        </div>
        <div class="table-price__cell table-price__cell--desc">
            <div class="table-price__desc">'. $desc .'</div>
        </div>
        <div class="table-price__cell table-price__cell--cta">
            <div class="table-price__amount">'. $price .'</div>
            <a class="table-price__button" id="wow-modal-id-1">'. $btn .'</a>
        </div>
    </div>';
});
