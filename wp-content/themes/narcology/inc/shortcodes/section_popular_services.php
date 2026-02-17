<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_popular_services', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="popular-services"><div class="services-grid">' . $content . '</div></div>';
});

add_shortcode('screen_popular_services_media', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="grid-media"><img src="' . esc_url($image_url) . '" alt=""></div>';
});

add_shortcode('screen_popular_services_blocks', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="blocks-info">' . $content . '</div>';
});

add_shortcode('screen_popular_services_block', function ($atts, $content = null) {
    $content = alc_clean($content);
    return '<div class="block-info">' . $content . '</div>';
});

add_shortcode('screen_popular_services_block_header', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="header-block">' . $content . '</div><hr class="divider">';
});

add_shortcode('screen_popular_services_block_icon', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    return '<div class="header-block-icon"><img src="' . esc_url($image_url) . '" alt=""></div>';
});

add_shortcode('screen_popular_services_block_title', function ($atts, $content = null) {
    return '<span class="header-block-title">' . esc_html(trim($content)) . '</span>';
});

add_shortcode('screen_popular_services_group_title', function ($atts, $content = null) {
    return '<span class="group-title">' . esc_html(trim($content)) . '</span>';
});

add_shortcode('screen_popular_services_list', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<ul class="list">' . $content . '</ul>';
});

add_shortcode('screen_popular_services_item', function ($atts, $content = null) {
    $parts = array_pad(explode('|', trim($content)), 2, '');
    $name = trim($parts[0]);
    $price = trim($parts[1]);

    return sprintf(
        '<li class="list__row">' .
            '<span class="list__name">%s</span>' .
            '<span class="list__dots" aria-hidden="true"></span>' .
            '<span class="list__price">%s</span>' .
            '</li>',
        esc_html($name),
        esc_html($price),
    );
});
