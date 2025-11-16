<?php get_header(); ?>

  <div class="site-main">
    
      <?php // Выводим контент страницы

if (have_posts()) {
          while (have_posts()) {
              the_post();
              the_content();
          }
      } ?>
        <div class="container">
         <?php get_template_part('template_parts/section_banner'); ?>
         <?php get_template_part('template_parts/section_popular_services'); ?>
         <?php get_template_part('template_parts/section_services_clinic'); ?>
         <?php get_template_part('template_parts/section_treatment_features'); ?>
         <?php get_template_part('template_parts/section_steps_help'); ?>
         <?php get_template_part('template_parts/section_doctors'); ?>
         <?php get_template_part('template_parts/section_guarantees'); ?>
         <?php get_template_part('template_parts/section_sertificates'); ?>
         <?php get_template_part('template_parts/section_form'); ?>
         <?php get_template_part('template_parts/section_services_price'); ?>
         <?php get_template_part('template_parts/section_articles'); ?>
      </div>
  </div>

<?php get_footer(); ?>
