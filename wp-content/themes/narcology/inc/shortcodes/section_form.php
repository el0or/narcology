<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_cf', function ($atts, $content = null) {
    $content = do_shortcode($content);
    $content = preg_replace('/\s*<br\s*\/?>\s*/i', '', $content);
    $content = trim($content);

    return '<section class="container_section"><section class="section-form">
        <div class="layout-shell">
            <div class="calculator" aria-labelledby="calculator-title">
                ' .
        $content .
        '
            </div>
        </div>
    </section></section>';
});

add_shortcode('screen_cf_background', function ($atts, $content = null) {
    $image_url = home_url('/' . ltrim(trim($content), '/'));
    if (!empty($image_url)) {
        return '<style>.section-form { background-image: url(' .
            esc_url($image_url) .
            '); }</style>';
    }
    return '';
});

add_shortcode('screen_cf_title', function ($atts, $content = null) {
    $title = esc_html(trim($content));
    return '<h1 id="calculator-title" class="calculator__title">' . $title . '</h1>';
});

add_shortcode('screen_cf_text', function ($atts, $content = null) {
    $text = esc_html(trim($content));
    return '<p class="calculator__subtitle">' . $text . '</p>';
});

add_shortcode('screen_cf7', function ($atts, $content = null) {
    $parts = array_pad(explode('|', trim($content)), 2, '');
    $form_id = trim($parts[0]);
    $form_title = trim($parts[1]);

    if (empty($form_id)) {
        $form_id = 'a9f6187';
    }
    if (empty($form_title)) {
        $form_title = 'calculator form';
    }

    $form_id = esc_attr($form_id);
    $form_title = esc_attr($form_title);

    add_filter(
        'wpcf7_form_elements',
        function ($form) {
            $form = preg_replace(
                '/<p[^>]*>\s*<label([^>]*)>/i',
                '<label class="form-field"$1>',
                $form,
            );
            $form = preg_replace('/<\/label>\s*<\/p>/i', '</label>', $form);
            $form = preg_replace('/<p[^>]*>\s*<\/p>/i', '', $form);
            $form = preg_replace(
                '/<input([^>]*type=["\']submit["\'][^>]*)>/',
                '<button type="submit" class="calculator-form__submit">Рассчитать</button>',
                $form,
            );
            $form = preg_replace('/<span class="wpcf7-form-control-wrap[^"]*">/', '', $form);
            $form = preg_replace('/<\/span>/', '', $form);
            $form = preg_replace('/\s*<br\s*\/?>\s*/i', '', $form);
            $form = preg_replace('/<br\s*\/?>/i', '', $form);
            return $form;
        },
        10,
        1,
    );

    $form_output = do_shortcode(
        '[contact-form-7 id="' . $form_id . '" title="' . $form_title . '"]',
    );

    remove_all_filters('wpcf7_form_elements');

    return '<div class="calculator-form">' . $form_output . '</div>';
});

add_shortcode('screen_cf_terms', function ($atts, $content = null) {
    $parts = array_pad(explode('|', trim($content)), 3, '');
    $button_text = trim($parts[0]);
    $link = trim($parts[1]);
    $link_text = trim($parts[2]);

    if (empty($button_text)) {
        $button_text = 'Рассчитать';
    }
    if (empty($link)) {
        $link = '#';
    }
    if (empty($link_text)) {
        $link_text = 'персональных данных';
    }

    $terms_text =
        'Нажимая кнопку
        <span class="calculator__terms-accent">"' .
        esc_html($button_text) .
        '"</span>, вы даете
        согласие на обработку
        <a href="' .
        esc_url($link) .
        '" class="calculator__terms-link">' .
        esc_html($link_text) .
        '</a>';

    return '<p class="calculator__terms">' . $terms_text . '</p>';
});
