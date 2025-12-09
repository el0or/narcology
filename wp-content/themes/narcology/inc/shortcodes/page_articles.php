<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('screen_page_articles', function ($atts, $content = null) {
    $content = do_shortcode($content);

    return '<div class="articles"><div class="articles__wrapper">' .
        $content .
        '<div class="articles__nav-container">' .
        '</div></div></div>';
});

add_shortcode('screen_page_articles_grid', function ($atts, $content = null) {
    $content = do_shortcode($content);
    $content = preg_replace('/\s*<br\s*\/?>\s*/i', '', $content);
    $content = trim($content);
    
    return '<div class="articles__grid">' . $content . '</div>';
});

add_shortcode('screen_page_article_card', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<article class="article-card">' . $content . '</article>';
});

add_shortcode('screen_page_article_card_image', function ($atts, $content = null) {
    $tag = trim($content);
    return '
        <div class="article-card__image">
            <span class="article-card__tag">' .
                esc_html($tag) .
            '</span>
        </div>';
});

add_shortcode('screen_page_article_card_body', function ($atts, $content = null) {
    $content = do_shortcode($content);
    return '<div class="article-card__body">' . $content . '</div>';
});

add_shortcode('screen_page_article_card_title', function ($atts, $content = null) {
    return '<h3 class="article-card__title">' . esc_html(trim($content)) . '</h3>';
});

add_shortcode('screen_page_article_card_excerpt', function ($atts, $content = null) {
    return '<p class="article-card__excerpt">' . esc_html(trim($content)) . '</p>';
});

add_shortcode('screen_page_article_card_cta', function ($atts, $content = null) {
    return '<button class="article-card__cta">' . esc_html(trim($content)) . '</button>';
});


add_shortcode( 'circle_pagination', function ($atts , $content = null) {
    $atts = shortcode_atts(
        array(
            'total'   => 5, // всего страниц
            'current' => 1, // активная страница
        ),
        $atts,
        'circle_pagination'
    );

    $total   = (int) $atts['total'];
    $current = (int) $atts['current'];

    if ( $total < 1 ) {
        return '';
    }

    $output = '<div class="circle-pagination">';

    for ( $i = 1; $i <= $total; $i++ ) {
        $classes = array( 'circle-pagination__item' );
        if ( $i === $current ) {
            $classes[] = 'circle-pagination__item--active';
        }

        $output .= '<button type="button" class="' . esc_attr( implode( ' ', $classes ) ) . '">';
        $output .= esc_html( $i );
        $output .= '</button>';
    }

    $output .= '</div>';

    return $output;
});

?>
