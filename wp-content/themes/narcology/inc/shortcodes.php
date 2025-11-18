<?php
if (!defined('ABSPATH')) {
    exit();
}

/**
 * Пример: [narcology_info text="Привет"]
 * Выведет безопасный блок с текстом и названием сайта.
 * Подробнее о шорткодах: https://wp-kama.ru/handbook/codex/shortcodes
 */

// Подключаем файлы шорткодов из поддиректории
require_once get_template_directory() . '/inc/shortcodes/general_shortcodes.php';
require_once get_template_directory() . '/inc/shortcodes/section_banner.php';
require_once get_template_directory() . '/inc/shortcodes/section_popular_services.php';
require_once get_template_directory() . '/inc/shortcodes/section_treatment_features.php';

add_shortcode('narcology_info', function ($atts = [], $content = null) {
    $atts = shortcode_atts(
        [
            'text' => '',
        ],
        $atts,
        'narcology_info',
    );

    $site = get_bloginfo('name');
    $text = wp_kses_post($atts['text']);

    ob_start();
    ?>
  <div class="narcology-info">
    <strong class="narcology-info__title"><?php echo esc_html($site); ?></strong>
    <?php if ($text): ?>
      <p class="narcology-info__text"><?php echo $text; ?></p>
    <?php endif; ?>
  </div>
  <?php return ob_get_clean();
});
