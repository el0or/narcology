<?php
global $wp_query;
$total = (int) $wp_query->found_posts;
$q = get_search_query();
?>

<?php get_header(); ?>

<div class="site-main">
    <div class="search-container">
        <h2 class="section-title-h2 background_color">Поиск по сайту</h2>
        <p class="search__title">
            Найдено <?php echo $total; ?> результатов по запросу: "<?php echo get_search_query(); ?>"
        </p>

        <?php if ( have_posts() ) : ?>
            <div class="search__list">
            <?php while ( have_posts() ) : the_post(); ?>
                <article class="search__item">
                    <div class="search__content">
                        <a href="<?php the_permalink(); ?>" class="search__link">
                            <?php the_title(); ?>
                        </a>
                        <div class="search__excerpt">
                            <?php the_excerpt(); ?>
                        </div>
                    </div>
                    <a class="search__more" href="<?php echo esc_url( get_permalink() ); ?>">
                        Читать подробнее
                    </a>
                </article>
            <?php endwhile; ?>
            </div>

            <?php
                global $wp_query;

                // Получаем текущую страницу
                $paged = get_query_var('paged') ? get_query_var('paged') : 1;

                // Получаем общее количество страниц
                $max_pages = $wp_query->max_num_pages;

                // Выводим пагинацию с параметрами
                echo do_shortcode('[circle_pagination_search total="' . $max_pages . '" current="' . $paged . '"]');
            ?>

        <?php else : ?>
            <p>По вашему запросу ничего не найдено.</p>
        <?php endif; ?>
    </div>
</div>

<?php get_footer(); ?>
