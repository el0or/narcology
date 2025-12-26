<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('faq_block', function($atts, $content = null){
    $atts = shortcode_atts([
        'class' => '',
    ], $atts, 'faq_block');

    $class = esc_attr($atts['class']);

    $html  = '<div class="faq '.$class.'">';
    $html .= do_shortcode($content);
    $html .= '</div>';

    return $html;
});

add_shortcode('faq_item', function($atts, $content = null){
    $atts = shortcode_atts([
        'title' => '',
    ], $atts, 'faq_item');

    $title   = esc_html($atts['title']);
    $content = wpautop(do_shortcode($content));

    ob_start();
    ?>
    <details class="faq__item">
        <summary class="faq__header">
            <span class="faq__title"><?php echo $title; ?></span>
        </summary>
        <div class="faq__body">
            <div class="faq__body-inner">
                <?php echo $content; ?>
            </div>
        </div>
    </details>
    <?php
    return ob_get_clean();
});
