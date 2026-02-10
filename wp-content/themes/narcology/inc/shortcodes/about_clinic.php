<?php
if ( ! defined('ABSPATH') ) exit;

add_shortcode('screen_about', function($atts, $content = null) {
    return '<div class="about-clinic">'. alc_clean($content) .'</div>';
});

add_shortcode('about_text', function($atts, $content = null) {
    $allowed_html = array(
        'ul' => array('class' => array()),
        'ol' => array('class' => array()),
        'li' => array('class' => array()),
        'p' => array('class' => array()),
        'br' => array(),
        'strong' => array(),
        'em' => array(),
        'b' => array(),
        'i' => array(),
        'a' => array(
            'href' => array(),
            'title' => array(),
            'target' => array(),
            'rel' => array(),
            'class' => array()
        )
    );
    
    $processed_content = wp_kses(do_shortcode($content), $allowed_html);
    
    return '<div class="about-clinic__text">'. $processed_content .'</div>';
});


add_shortcode('about_text_bg', function($atts, $content = null) {
    $allowed_html = array(
        'ul' => array('class' => array()),
        'ol' => array('class' => array()),
        'li' => array('class' => array()),
        'p' => array('class' => array()),
        'br' => array(),
        'strong' => array(),
        'em' => array(),
        'b' => array(),
        'i' => array(),
        'a' => array(
            'href' => array(),
            'title' => array(),
            'target' => array(),
            'rel' => array(),
            'class' => array()
        ),
        'h1' => array('class' => array()),
        'h2' => array('class' => array()),
        'h3' => array('class' => array()),
        'h4' => array('class' => array()),
        'h5' => array('class' => array()),
        'h6' => array('class' => array())
    );
    
    $processed_content = do_shortcode($content);
    $processed_content = wp_kses($processed_content, $allowed_html);

    return '<div class="about-clinic__text_bg"><div class="about-clinic__text">'. $processed_content .'</div></div>';
});


add_shortcode('about_text_main_title', function($atts, $content = null) {
    return '<h3 class="about-clinic__text_main_title">'. esc_html($content) .'</h3>';
});

add_shortcode('about_text_second_title', function($atts, $content = null) {
    return '<h4 class="about-clinic__text_second_title">'. esc_html($content) .'</h4>';
});

add_shortcode('about_text_subtitle', function($atts, $content = null) {
    return '<p class="about-clinic__text_subtitle">'. do_shortcode($content) .'</p>';
});
