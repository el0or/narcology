<?php
if ( ! defined('ABSPATH') ) { exit; }

// Шорткоды для баннера будут здесь

add_shortcode('screen_banner', function($atts, $content = null) {
    // Обрабатываем вложенные шорткоды
    $content = do_shortcode($content);
   
    return '<section class="hero">' . $content . '</section>';
});


add_shortcode('screen_banner_background', function($atts, $content = null) {
  
    $image_url = trim($content);

    return '<div class="main-banner"> <img src="'. esc_url($image_url).'" alt=""></div>';
});


add_shortcode('screen_banner_title', function($atts, $content = null) {
  
    return '<p class="hero-title">' . esc_html(trim($content)) . '</p>';
});


add_shortcode('screen_banner_button', function($atts, $content = null) {
  
    return '<button class="hero-btn">' . esc_html(trim($content)) . '</button>';
});