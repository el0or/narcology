<?php
if (!defined('ABSPATH')) {
    exit();
}

// Основной контейнер формы
add_shortcode('screen_cf', function ($atts, $content = null) {
    $content = do_shortcode($content);

    return '<section class="section-form">
        <div class="layout-shell">
            <div class="calculator" aria-labelledby="calculator-title">
                ' .
        $content .
        '
            </div>
        </div>
    </section>';
});

// Фоновое изображение для формы
add_shortcode('screen_cf_background', function ($atts, $content = null) {
    $image_url = trim($content);
    if (!empty($image_url)) {
        return '<style>.section-form { background-image: url(' . esc_url($image_url) . '); }</style>';
    }
    return '';
});

// Заголовок формы
add_shortcode('screen_cf_title', function ($atts, $content = null) {
    $title = esc_html(trim($content));
    return '<h1 id="calculator-title" class="calculator__title">' . $title . '</h1>';
});

// Подзаголовок формы
add_shortcode('screen_cf_text', function ($atts, $content = null) {
    $text = esc_html(trim($content));
    return '<p class="calculator__subtitle">' . $text . '</p>';
});

// Форма Contact Form 7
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

    // Добавляем фильтр для изменения структуры формы CF7
    add_filter(
        'wpcf7_form_elements',
        function ($form) {
            // Обертываем label в form-field
            $form = preg_replace('/<label([^>]*)>/', '<label class="form-field"$1>', $form);
            // Обертываем submit в calculator-form__submit
            $form = preg_replace(
                '/<input([^>]*type=["\']submit["\'][^>]*)>/',
                '<button type="submit" class="calculator-form__submit">Рассчитать</button>',
                $form,
            );
            // Удаляем лишние обертки CF7
            $form = preg_replace('/<span class="wpcf7-form-control-wrap[^"]*">/', '', $form);
            $form = preg_replace('/<\/span>/', '', $form);
            // Удаляем <br> теги
            $form = preg_replace('/<br\s*\/?>/i', '', $form);
            return $form;
        },
        10,
        1,
    );

    $form_output = do_shortcode(
        '[contact-form-7 id="' . $form_id . '" title="' . $form_title . '"]',
    );

    // Удаляем фильтр после использования
    remove_all_filters('wpcf7_form_elements');

    // Обертываем форму в контейнер с классом calculator-form
    return '<div class="calculator-form">' . $form_output . '</div>';
});

// Текст с условиями использования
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
