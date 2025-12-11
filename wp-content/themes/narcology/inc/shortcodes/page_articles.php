<?php
if (!defined('ABSPATH')) {
    exit();
}



// add_action( 'init', function () {
//     // /articles/page_2 -> pagename=articles & paged=2
//     add_rewrite_rule(
//         '^articles/page_([0-9]+)/?$',
//         'index.php?pagename=articles&paged=$matches[1]',
//         'top'
//     );
// });

if ( ! function_exists( 'narcology_get_current_page' ) ) {
    function narcology_get_current_page() {
        // 1) обычная пагинация
        $paged = get_query_var( 'paged' );
        if ( $paged ) {
            return (int) $paged;
        }

        // 2) случай, когда страница — статическая, иногда номер сидит в 'page'
        $page = get_query_var( 'page' );
        if ( $page ) {
            return (int) $page;
        }

        return 1;
    }
}

add_shortcode( 'screen_page_articles', function ( $atts, $content = null ) {
    $atts = shortcode_atts(
        array(
            'per_page' => 12, // по умолчанию 12 карточек
        ),
        $atts,
        'screen_page_articles'
    );

    $per_page = (int) $atts['per_page'];

    // Рендерим всё, что внутри (grid + карточки)
    $html = do_shortcode( $content );
    $html = preg_replace( '/\s*<br\s*\/?>\s*/i', '', $html );
    $html = trim( $html );

    // Находим все article-card по готовому HTML
    $pattern = '~<article class="article-card">.*?</article>~s';

    if ( ! preg_match_all( $pattern, $html, $matches ) ) {
        // Если карточки не нашлись — просто выводим обёртку без пагинации
        return '<div class="articles"><div class="articles__wrapper">' .
                    $html .
               '</div></div>';
    }

    $cards        = $matches[0];
    $total_cards  = count( $cards );
    $current_page = narcology_get_current_page();
    $total_pages  = (int) ceil( $total_cards / $per_page );

    if ( $current_page < 1 ) {
        $current_page = 1;
    } elseif ( $current_page > $total_pages ) {
        $current_page = $total_pages;
    }

    $offset     = ( $current_page - 1 ) * $per_page;
    $page_cards = array_slice( $cards, $offset, $per_page );
    $cards_html = implode( '', $page_cards );

    // Пагинация
    $pagination_html = '';
    if ( $total_pages > 1 ) {
        $pagination_html = do_shortcode(
            sprintf(
                '[circle_pagination total="%d" current="%d"]',
                $total_pages,
                $current_page
            )
        );
    }

    // ВАЖНО: грид + пагинация сразу в articles__wrapper, без nav-container
    $output  = '<div class="articles"><div class="articles__wrapper">';
    $output .= '<div class="articles__grid">' . $cards_html . '</div>';
    $output .= $pagination_html;
    $output .= '</div></div>';

    return $output;
} );



add_shortcode( 'screen_page_articles_grid', function ( $atts, $content = null ) {
    $content = do_shortcode( $content );
    $content = preg_replace( '/\s*<br\s*\/?>\s*/i', '', $content );
    $content = trim( $content );

    return $content;
} );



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

add_shortcode( 'screen_page_article_card_cta', function ( $atts, $content = null ) {
    $atts = shortcode_atts(
        array(
            'link' => '/doctor-profile/', // значение по умолчанию
        ),
        $atts,
        'screen_page_article_card_cta'
    );

    $url = esc_url( $atts['link'] );
    $text = esc_html( trim( $content ) );

    return '<a class="article-card__cta" href="' . $url . '">' . $text . '</a>';
} );


add_shortcode( 'circle_pagination', function ( $atts , $content = null ) {
    $atts = shortcode_atts(
        array(
            'total'   => 1,
            'current' => 1,
        ),
        $atts,
        'circle_pagination'
    );

    $total   = (int) $atts['total'];
    $current = (int) $atts['current'];

    if ( $total < 2 ) {
        return '';
    }

    $base_url = get_permalink();
    // Убираем возможный хвост /page/2
    $base_url = preg_replace( '~/page/[0-9]+/?$~', '', $base_url );
    $base_url = trailingslashit( $base_url );

    $output = '<div class="circle-pagination">';

    for ( $i = 1; $i <= $total; $i++ ) {
        $classes = array( 'circle-pagination__item' );
        if ( $i === $current ) {
            $classes[] = 'circle-pagination__item--active';
        }

        if ( $i === 1 ) {
            $url = $base_url;                
        } else {
            $url = trailingslashit( $base_url . 'page/' . $i );
        }

        $output .= '<a class="' . esc_attr( implode( ' ', $classes ) ) . '" href="' . esc_url( $url ) . '">';
        $output .= esc_html( $i );
        $output .= '</a>';
    }

    $output .= '</div>';

    return $output;
} );




?>
