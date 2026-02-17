<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('doctor_profile', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<section class="container_section doctor-profile">' . $content . '</section>';
});

add_shortcode('doctor_profile_grid', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="doctor-profile__grid">' . $content . '</div>';
});

add_shortcode('doctor_profile_card', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="doctor-profile__card">' . $content . '</div>';
});

add_shortcode('doctor_profile_photo', function ($atts, $content = null) {
    $content_str = (string) $content;
    $inner = '';

    $inner_start = strpos($content_str, '[');
    if ($inner_start !== false) {
        $img_raw = substr($content_str, 0, $inner_start);
        $inner = substr($content_str, $inner_start);
    } else {
        $img_raw = $content_str;
    }

    $img = home_url('/' . ltrim(trim($img_raw), '/'));
    $inner_html = do_shortcode($inner);

    return '
        <div class="doctor-profile__photo">
            <img src="' .
        esc_url($img) .
        '" alt="">' .
        $inner_html .
        '
        </div>
    ';
});

add_shortcode('doctor_profile_rating', function ($atts, $content = null) {
    $value_raw = trim((string) $content);
    $value = floatval(str_replace(',', '.', $value_raw));
    $rating_value = $value > 0 ? number_format($value, 1, ',', '') : esc_html($value_raw);

    $max_stars = 5;
    $full_stars = (int) floor($value);
    $has_partial = $value - $full_stars >= 0.1 && $full_stars < $max_stars;

    $stars = '';
    for ($i = 0; $i < $max_stars; $i++) {
        $class = 'doctor-profile__star';
        if ($i < $full_stars) {
            // full star
        } elseif ($i === $full_stars && $has_partial) {
            $class .= ' doctor-profile__star--partial';
        }
        $stars .= '<span class="' . esc_attr($class) . '">★</span>';
    }

    return '
        <div class="doctor-profile__rating-plate">
            <div class="doctor-profile__rating">
                <div class="doctor-profile__rating-content">
                    <span class="doctor-profile__rating-value">' .
        esc_html($rating_value) .
        '</span>
                    <span class="doctor-profile__rating-stars">' .
        $stars .
        '</span>
                </div>
                <div class="doctor-profile__rating-label">Рейтинг врача</div>
            </div>
        </div>
    ';
});

add_shortcode('doctor_profile_content', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="doctor-profile__content">' . $content . '</div>';
});

add_shortcode('doctor_profile_header', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '
        <div class="doctor-profile__header">
            <span class="doctor-profile__accent"></span>
            <div>' .
        $content .
        '</div>
        </div>
    ';
});

add_shortcode('doctor_profile_name', function ($atts, $content = null) {
    return '<div class="doctor-profile__name">' . esc_html(trim($content)) . '</div>';
});

add_shortcode('doctor_profile_role', function ($atts, $content = null) {
    return '<div class="doctor-profile__role">' . esc_html(trim($content)) . '</div>';
});

add_shortcode('doctor_profile_meta', function ($atts, $content = null) {
    preg_match_all(
        '/\[doctor_profile_meta_item\](.*?)\[\/doctor_profile_meta_item\]/is',
        (string) $content,
        $matches,
    );

    $items_html = '';
    $count = count($matches[1]);

    foreach ($matches[1] as $index => $raw_item) {
        $parts = array_pad(explode('|', trim($raw_item)), 2, '');
        $label = trim($parts[0]);
        $value = trim($parts[1]);

        $items_html .=
            '
            <div class="doctor-profile__meta-item">
                <div class="doctor-profile__meta-label">' .
            esc_html($label) .
            '</div>
                <div class="doctor-profile__meta-value">' .
            esc_html($value) .
            '</div>
            </div>
        ';

        if ($index < $count - 1) {
            $items_html .= '<div class="doctor-profile__meta-divider"></div>';
        }
    }

    return '<div class="doctor-profile__meta">' . $items_html . '</div>';
});
add_shortcode('doctor_profile_meta_item', '__return_empty_string');

add_shortcode('doctor_profile_excerpt', function ($atts, $content = null) {
    $text = do_shortcode((string) $content);
    return '<div class="doctor-profile__excerpt">' . $text . '</div>';
});

add_shortcode('doctor_profile_excerpt_lead', function ($atts, $content = null) {
    $text = esc_html(trim((string) $content));
    return '<div class="doctor-profile__excerpt-lead"><strong>' . $text . '</strong></div>';
});

add_shortcode('doctor_profile_excerpt_text', function ($atts, $content = null) {
    $text = wpautop(wp_kses_post($content));
    return '<div class="doctor-profile__excerpt-text">' . $text . '</div>';
});

add_shortcode('doctor_profile_button_modal', function ($atts, $content = null) {
    return '<button type="button" class="doctor-profile__button" id="wow-modal-id-1">' .
        esc_html(trim($content)) .
        '</button>';
});

add_shortcode('doctor_profile_button', function ($atts, $content = null) {
    return '<button type="button" class="doctor-profile__button">' .
        esc_html(trim($content)) .
        '</button>';
});

add_shortcode('doctor_profile_schedule', function ($atts, $content = null) {
    preg_match_all(
        '/\[doctor_profile_schedule_item\](.*?)\[\/doctor_profile_schedule_item\]/is',
        (string) $content,
        $matches,
    );

    $items = [];
    foreach ($matches[1] as $raw_item) {
        $parts = array_pad(explode('|', trim($raw_item)), 2, '');
        $items[] = [
            'day' => trim($parts[0]),
            'time' => trim($parts[1]),
        ];
    }

    $rows_html = '';
    $count = count($items);

    foreach ($items as $index => $item) {
        $is_dayoff = stripos($item['time'], 'Выходной') !== false;

        $is_first_in_group = false;
        $is_last_in_group = false;

        if (!$is_dayoff) {
            $prev_index = $index - 1;
            $next_index = $index + 1;

            $is_first = $prev_index < 0;
            $is_last = $next_index >= $count;

            $prev_is_dayoff =
                $is_first ||
                (isset($items[$prev_index]) &&
                    stripos($items[$prev_index]['time'], 'Выходной') !== false);
            $next_is_dayoff =
                $is_last ||
                (isset($items[$next_index]) &&
                    stripos($items[$next_index]['time'], 'Выходной') !== false);

            $is_first_in_group = $prev_is_dayoff;
            $is_last_in_group = $next_is_dayoff;
        }

        $row_class = 'doctor-profile__schedule-row';
        if ($is_dayoff) {
            $row_class .= ' doctor-profile__schedule-row--dayoff';
        }
        if ($is_first_in_group) {
            $row_class .= ' doctor-profile__schedule-row--first-in-group';
        }
        if ($is_last_in_group) {
            $row_class .= ' doctor-profile__schedule-row--last-in-group';
        }

        $rows_html .=
            '
            <div class="' .
            esc_attr($row_class) .
            '">
                <div class="doctor-profile__schedule-day">' .
            esc_html($item['day']) .
            '</div>
                <div class="doctor-profile__schedule-time">' .
            esc_html($item['time']) .
            '</div>
            </div>
        ';
    }

    return '
        <div class="doctor-profile__schedule">
            <div class="doctor-profile__schedule-title">Режим работы</div>
            <div class="doctor-profile__schedule-card">
                ' .
        $rows_html .
        '
            </div>
        </div>
    ';
});

add_shortcode('doctor_profile_tabs', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="doctor-profile__tabs">' . $content . '</div>';
});

add_shortcode('doctor_profile_tab_buttons', function ($atts, $content = null) {
    preg_match_all(
        '/\[doctor_profile_tab_button\](.*?)\[\/doctor_profile_tab_button\]/is',
        (string) $content,
        $matches,
    );

    $buttons_html = '';
    foreach ($matches[1] as $index => $raw_button) {
        $parts = array_pad(explode('|', trim($raw_button)), 2, '');
        $slug = sanitize_title($parts[0]);
        $label = trim($parts[1]);
        $is_active = $index === 0;

        $class = 'doctor-profile__tab';
        if ($is_active) {
            $class .= ' doctor-profile__tab--active';
        }

        $buttons_html .=
            '
            <button type="button" class="' .
            esc_attr($class) .
            '" data-tab="' .
            esc_attr($slug) .
            '">' .
            esc_html($label) .
            '</button>
        ';
    }

    return '<div class="doctor-profile__tabs">' . $buttons_html . '</div>';
});

add_shortcode('doctor_profile_tabs_content', function ($atts, $content = null) {
    preg_match_all(
        '/\[doctor_profile_tab_panel\](.*?)\[\/doctor_profile_tab_panel\]/is',
        (string) $content,
        $matches,
    );

    $panels_html = '';
    foreach ($matches[1] as $index => $raw_panel) {
        $parts = array_pad(explode('|', $raw_panel, 2), 2, '');
        $slug = sanitize_title(trim($parts[0]));
        $body_raw = isset($parts[1]) ? $parts[1] : '';
        $has_shortcode = strpos($body_raw, '[') !== false;
        $body = $has_shortcode ? do_shortcode($body_raw) : wpautop(wp_kses_post($body_raw));
        $is_active = $index === 0;

        $class = 'doctor-profile__tab-panel';
        if ($is_active) {
            $class .= ' doctor-profile__tab-panel--active';
        }

        $panels_html .=
            '
            <div class="' .
            esc_attr($class) .
            '" data-panel="' .
            esc_attr($slug) .
            '">
                <div class="doctor-profile__text">
                    ' .
            $body .
            '
                </div>
            </div>
        ';
    }

    return '<div class="doctor-profile__tabs-content">' . $panels_html . '</div>';
});

add_shortcode('doctor_profile_schedule_item', '__return_empty_string');
add_shortcode('doctor_profile_tab_button', '__return_empty_string');
add_shortcode('doctor_profile_tab_panel', '__return_empty_string');

add_shortcode('doctor_profile_reviews_slider', function ($atts, $content = null) {
    $slides = do_shortcode($content);

    if (trim($slides) === '') {
        return '';
    }

    return '
        <div class="doctor-profile__reviews">
            <div class="doctor-profile__reviews-controls">
                <button type="button" class="articles__control articles__control--prev doctor-profile-reviews-button-prev" aria-label="Назад">
                    <span>&lt;</span>
                </button>
                <button type="button" class="articles__control articles__control--next doctor-profile-reviews-button-next" aria-label="Вперед">
                    <span>&gt;</span>
                </button>
            </div>
            <div class="doctor-profile__reviews-slider swiper doctorProfileReviewsSwiper">
                <div class="swiper-wrapper">
                    ' .
        $slides .
        '
                </div>
            </div>
        </div>
    ';
});

add_shortcode('doctor_profile_review_slide', function ($atts, $content = null) {
    $content = do_shortcode($content);

    if (trim($content) === '') {
        return '';
    }

    return '
        <div class="swiper-slide">
            <article class="doctor-profile__review-card">
                ' .
        $content .
        '
            </article>
        </div>
    ';
});

add_shortcode('doctor_profile_review_author', function ($atts, $content = null) {
    return '<div class="doctor-profile__review-author">' .
        esc_html(trim((string) $content)) .
        '</div>';
});

add_shortcode('doctor_profile_review_meta', function ($atts, $content = null) {
    $items = array_filter(array_map('trim', explode('|', (string) $content)));

    if (empty($items)) {
        return '';
    }

    $meta_html = '';
    foreach ($items as $item) {
        $meta_html .=
            '<span class="doctor-profile__review-meta-item">' . esc_html($item) . '</span>';
    }

    return '<div class="doctor-profile__review-meta">' . $meta_html . '</div>';
});

add_shortcode('doctor_profile_review_text', function ($atts, $content = null) {
    $text = wpautop(wp_kses_post($content));
    return '<div class="doctor-profile__review-text">' . $text . '</div>';
});
