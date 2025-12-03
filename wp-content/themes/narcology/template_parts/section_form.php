<section class="section-form">
    <div class="layout-shell">
      <div class="calculator" aria-labelledby="calculator-title">
        <span class="calculator__title">
          Рассчитать стоимость
        </span>
        <p class="calculator__subtitle">
          Не нашли категорию или остались вопросы? Оставьте заявку и мы поможем
          вам
        </p>
        <!-- <form class="calculator-form" action="#" method="post">
          <label class="form-field">

            <input
              type="text"
              name="name"
              placeholder="Ваше имя"
              autocomplete="name"
              required
            />
          </label>
          <label class="form-field">
            <input
              type="tel"
              name="phone"
              placeholder="Телефон"
              autocomplete="tel"
              required
            />
          </label>
          <button type="submit" class="calculator-form__submit">
            Рассчитать
          </button>
        </form>  -->
        <?php echo do_shortcode('[contact-form-7 id="b25ed26" title="calculator form"]'); ?>
        <p class="calculator__terms">
          Нажимая кнопку
          <span class="calculator__terms-accent">“Рассчитать”</span>, вы даете
          согласие на обработку
          <a href="#" class="calculator__terms-link">персональных данных</a>
        </p>
      </div>
    </div>
</section>