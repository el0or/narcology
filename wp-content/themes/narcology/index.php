<?php get_header(); ?>

  <div class="site-main">
  <div class="container">
    <?php if (!is_front_page()) custom_breadcrumbs(); ?>
      <?php if (have_posts()) {
          while (have_posts()) {
              the_post();
              the_content();
          }
      } ?>
         <!-- <?php get_template_part('template_parts/section_doctors'); ?> -->
      </div>
  </div>

<?php get_footer(); ?>
