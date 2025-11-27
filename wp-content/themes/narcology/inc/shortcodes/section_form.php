<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_cf', function($atts, $content = null) {
    $atts = shortcode_atts([
        'background' => '', 
    ], $atts, 'screen_cf');

    $bg_style = $atts['background'] ? 'style="background-image: url(' . esc_url($atts['background']) . ')"' : '';

    $content = do_shortcode($content);
    $content = preg_replace('/\s*<br\s*\/?>\s*/i', '', $content);
    $content = trim($content);

    ob_start();
    ?>
    <section class="section-form" <?php echo $bg_style; ?>>
        <div class="layout-shell">
            <div class="calculator" aria-labelledby="calculator-title">
                <?php echo $content; ?>
            </div>
        </div>
    </section>
    <?php
    return ob_get_clean();
});

add_shortcode('screen_cf_title', function($atts, $content = null) {
    return '<span class="calculator__title">' . do_shortcode($content) . '</span>';
});

add_shortcode('screen_cf_text', function($atts, $content = null) {
    return '<p class="calculator__subtitle">' . do_shortcode($content) . '</p>';
});

add_shortcode('screen_cf_terms', function($atts, $content = null) {
    return '
        <p class="calculator__terms">
            Нажимая кнопку
            <span class="calculator__terms-accent">“Рассчитать”</span>, вы даёте согласие на обработку
            <a href="#" class="calculator__terms-link">персональных данных</a>
        </p>
    ';
});

// Поля CF7 [screen_cf7][contact-form-7 id="b25ed26" title="calculator form"]
add_shortcode('screen_cf7', function($atts, $content = null) {
    return do_shortcode('[contact-form-7 id="a9f6187" title="calculation form"]');
});