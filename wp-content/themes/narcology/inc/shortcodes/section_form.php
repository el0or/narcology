<?php
if (!defined('ABSPATH')) {
    exit();
}

// Основной контейнер формы
add_shortcode('screen_cf', function ($atts, $content = null) {
    $atts = shortcode_atts(
        [
            'background' => '',
        ],
        $atts,
    );

    $background_style = '';
    if (!empty($atts['background'])) {
        $background_style = ' style="background-image: url(' . esc_url($atts['background']) . ');"';
    }

    $content = do_shortcode($content);

    return '<section class="section-form"' .
        $background_style .
        '>
        <div class="layout-shell">
            <div class="calculator" aria-labelledby="calculator-title">
                ' .
        $content .
        '
            </div>
        </div>
    </section>';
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
    $atts = shortcode_atts(
        [
            'id' => 'a9f6187', // ID формы по умолчанию
            'title' => 'calculator form',
        ],
        $atts,
    );

    $form_id = esc_attr($atts['id']);
    $form_title = esc_attr($atts['title']);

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
    $atts = shortcode_atts(
        [
            'link' => '#',
            'link_text' => 'персональных данных',
            'button_text' => 'Рассчитать',
        ],
        $atts,
    );

    $link = esc_url($atts['link']);
    $link_text = esc_html($atts['link_text']);
    $button_text = esc_html($atts['button_text']);

    $terms_text =
        'Нажимая кнопку
        <span class="calculator__terms-accent">"' .
        $button_text .
        '"</span>, вы даете
        согласие на обработку
        <a href="' .
        $link .
        '" class="calculator__terms-link">' .
        $link_text .
        '</a>';

    // Если передан контент, используем его
    if (!empty(trim($content))) {
        $terms_text = do_shortcode($content);
    }

    return '<p class="calculator__terms">' . $terms_text . '</p>';
});
