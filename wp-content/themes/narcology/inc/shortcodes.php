<?php
if (!defined('ABSPATH')) {
    exit();
}

/**
 * Пример: [narcology_info text="Привет"]
 * Выведет безопасный блок с текстом и названием сайта.
 * Подробнее о шорткодах: https://wp-kama.ru/handbook/codex/shortcodes
 */

require_once get_template_directory() . '/inc/shortcodes/general_shortcodes.php';
require_once get_template_directory() . '/inc/shortcodes/section_banner.php';
require_once get_template_directory() . '/inc/shortcodes/section_popular_services.php';
require_once get_template_directory() . '/inc/shortcodes/section_treatment_features.php';
require_once get_template_directory() . '/inc/shortcodes/section_steps_help.php';
require_once get_template_directory() . '/inc/shortcodes/section_guarantees.php';
require_once get_template_directory() . '/inc/shortcodes/section_sertificates.php';
require_once get_template_directory() . '/inc/shortcodes/section_services_price.php';
require_once get_template_directory() . '/inc/shortcodes/section_cards.php';
require_once get_template_directory() . '/inc/shortcodes/section_articles.php';
require_once get_template_directory() . '/inc/shortcodes/section_form.php';
require_once get_template_directory() . '/inc/shortcodes/alcogolizm_banner.php';
require_once get_template_directory() . '/inc/shortcodes/reasons_alc.php';
require_once get_template_directory() . '/inc/shortcodes/call_now.php';
require_once get_template_directory() . '/inc/shortcodes/we_offer.php';
require_once get_template_directory() . '/inc/shortcodes/addition.php';
require_once get_template_directory() . '/inc/shortcodes/section_doctors_slider.php';
require_once get_template_directory() . '/inc/shortcodes/section_form.php';
require_once get_template_directory() . '/inc/shortcodes/catalog_banner.php';
require_once get_template_directory() . '/inc/shortcodes/healthy.php';
require_once get_template_directory() . '/inc/shortcodes/therapy.php';
require_once get_template_directory() . '/inc/shortcodes/price_therapy.php';
require_once get_template_directory() . '/inc/shortcodes/cat_main_doctor.php';
require_once get_template_directory() . '/inc/shortcodes/cat_quote.php';
require_once get_template_directory() . '/inc/shortcodes/doctor_profile.php';
require_once get_template_directory() . '/inc/shortcodes/page_articles.php';
require_once get_template_directory() . '/inc/shortcodes/clinic_text.php';
require_once get_template_directory() . '/inc/shortcodes/our_doctors.php';
require_once get_template_directory() . '/inc/shortcodes/page_article.php';
require_once get_template_directory() . '/inc/shortcodes/table_price.php';
require_once get_template_directory() . '/inc/shortcodes/photos.php';
require_once get_template_directory() . '/inc/shortcodes/about_clinic.php';
require_once get_template_directory() . '/inc/shortcodes/contacts.php';
require_once get_template_directory() . '/inc/shortcodes/faq.php';
require_once get_template_directory() . '/inc/shortcodes/disclaimer.php';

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

add_shortcode('narcology_form', function ($atts = [], $content = null) {
    ob_start();
    get_template_part('template_parts/section_form');
    return ob_get_clean();
});

add_filter(
    'the_content',
    function ($content) {
        $content = preg_replace('/<p>\s*<button([^>]*)>/i', '<button$1>', $content);
        $content = preg_replace('/<\/button>\s*<\/p>/i', '</button>', $content);

        $content = preg_replace('/<p>\s*<div([^>]*)>/i', '<div$1>', $content);
        $content = preg_replace('/<\/div>\s*<\/p>/i', '</div>', $content);

        $content = preg_replace('/<p>\s*<section([^>]*)>/i', '<section$1>', $content);
        $content = preg_replace('/<\/section>\s*<\/p>/i', '</section>', $content);

        $content = preg_replace('/<p>\s*<(ul|ol)([^>]*)>/i', '<$1$2>', $content);
        $content = preg_replace('/<\/(ul|ol)>\s*<\/p>/i', '</$1>', $content);

        $content = preg_replace('/^(<br\s*\/?>)+/i', '', $content);
        $content = preg_replace('/(<br\s*\/?>)+$/i', '', $content);

        $content = preg_replace(
            '/(<br\s*\/?>\s*)+<(button|div|section|ul|ol|h[1-6])/i',
            '<$2',
            $content,
        );

        $content = preg_replace(
            '/<\/(button|div|section|ul|ol|h[1-6])>\s*(<br\s*\/?>)+/i',
            '</$1>',
            $content,
        );

        $content = preg_replace('/(<ul[^>]*>)\s*(<br\s*\/?>)+/i', '$1', $content);
        $content = preg_replace('/(<ol[^>]*>)\s*(<br\s*\/?>)+/i', '$1', $content);
        $content = preg_replace('/(<br\s*\/?>\s*)+<\/li>/i', '</li>', $content);
        $content = preg_replace('/<\/li>\s*(<br\s*\/?>\s*)+<li/i', '</li><li', $content);
        $content = preg_replace('/(<br\s*\/?>\s*)+<\/(ul|ol)>/i', '</$2>', $content);

        return $content;
    },
    99,
);
