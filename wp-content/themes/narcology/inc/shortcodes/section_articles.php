<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_articles', function ($atts, $content = null) {
    $content = do_shortcode($content);

    $prev_button =
        '<button class="articles__control articles__control--prev articles-swiper-button-prev" aria-label="Назад"><span>&lt;</span></button>';
    $next_button =
        '<button class="articles__control articles__control--next articles-swiper-button-next" aria-label="Вперед"><span>&gt;</span></button>';

    return '<div class="articles"><div class="articles__wrapper">' .
        $prev_button .
        $next_button .
        $content .
        '<div class="articles__nav-container">' .
        $prev_button .
        $next_button .
        '</div></div></div>';
});

add_shortcode('screen_articles_control', function ($atts, $content = null) {
    $direction = trim($content);
    if (empty($direction)) {
        $direction = 'prev';
    }

    $label = $direction === 'prev' ? 'Назад' : 'Вперед';
    $symbol = $direction === 'prev' ? '&lt;' : '&gt;';
    $swiperClass =
        $direction === 'prev' ? 'articles-swiper-button-prev' : 'articles-swiper-button-next';

    return '<button class="articles__control articles__control--' .
        esc_attr($direction) .
        ' ' .
        esc_attr($swiperClass) .
        '" aria-label="' .
        esc_attr($label) .
        '"><span>' .
        $symbol .
        '</span></button>';
});

add_shortcode('screen_articles_grid', function ($atts, $content = null) {
    $content = do_shortcode($content);
    $content = preg_replace('/\s*<br\s*\/?>\s*/i', '', $content);
    $content = trim($content);
    return '<div class="swiper articlesSwiper"><div class="swiper-wrapper articles__grid">' .
        $content .
        '</div></div>';
});

add_shortcode('screen_article_card', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="swiper-slide"><article class="article-card">' .
        $content .
        '</article></div>';
});

add_shortcode('screen_article_card_image', function ($atts, $content = null) {
    $atts = shortcode_atts([
        'url' => '',
    ], $atts);

    $url = trim($atts['url']);
    $tag = trim((string) $content);

    $style = $url ? ' style="background-image: url(' . esc_url($url) . ');"' : '';

    return '<div class="article-card__image"' . $style . '>'
        . '<span class="article-card__tag">' . esc_html($tag) . '</span>'
        . '</div>';
});

add_shortcode('screen_article_card_body', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="article-card__body">' . $content . '</div>';
});

add_shortcode('screen_article_card_title', function ($atts, $content = null) {
    return '<span class="article-card__title">' . esc_html(trim($content)) . '</span>';
});

add_shortcode('screen_article_card_excerpt', function ($atts, $content = null) {
    return '<p class="article-card__excerpt">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('screen_article_card_cta', function ($atts, $content = null) {
    $atts = shortcode_atts(
        array(
            'url' => '',
            'base_path' => '/articles/', 
        ),
        $atts,
        'screen_page_article_card_cta'
    );

    $full_url = esc_url( $atts['base_path'] . $atts['url'] );
    $text = esc_html( trim( $content ) );

    return '<a class="article-card__cta" href="' . $full_url . '">' . $text . '</a>';
});