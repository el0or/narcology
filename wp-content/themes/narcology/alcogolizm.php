<?php
/*
*Template name: страница алкоголизм
*/
?>

<?php get_header(); ?>
<?php if (!is_front_page()) custom_breadcrumbs(); ?>

<?php if (have_posts()) {
          while (have_posts()) {
              the_post();
              the_content();
          }
      } ?>
<?php get_footer(); ?>