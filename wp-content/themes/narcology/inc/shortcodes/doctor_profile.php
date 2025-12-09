<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('doctor-profile', function () {
    $img = home_url('/wp-content/themes/narcology/assets/images/doctors/doctor4.png');

    ob_start();
    ?>
    <section class="container_section doctor-profile">
        <div class="doctor-profile__grid">
            <div class="doctor-profile__card">
                <div class="doctor-profile__photo">
                    <img src="<?php echo esc_url($img); ?>" alt="Денис Кузнецов">
                    <div class="doctor-profile__rating-plate">
                        <div class="doctor-profile__rating">
                            <div class="doctor-profile__rating-content">
                                <span class="doctor-profile__rating-value">4,9</span>
                                <span class="doctor-profile__rating-stars">
                                    <span class="doctor-profile__star">★</span>
                                    <span class="doctor-profile__star">★</span>
                                    <span class="doctor-profile__star">★</span>
                                    <span class="doctor-profile__star">★</span>
                                    <span class="doctor-profile__star doctor-profile__star--partial">★</span>
                                </span>
                            </div>
                            <div class="doctor-profile__rating-label">Рейтинг врача</div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="doctor-profile__content">
                <div class="doctor-profile__header">
                    <span class="doctor-profile__accent"></span>
                    <div>
                        <div class="doctor-profile__name">Денис Кузнецов</div>
                        <div class="doctor-profile__role">Нарколог</div>
                    </div>
                </div>

                <div class="doctor-profile__meta">
                    <div class="doctor-profile__meta-item">
                        <div class="doctor-profile__meta-label">Категория:</div>
                        <div class="doctor-profile__meta-value">Высшая</div>
                    </div>
                    <div class="doctor-profile__meta-divider"></div>
                    <div class="doctor-profile__meta-item">
                        <div class="doctor-profile__meta-label">Опыт:</div>
                        <div class="doctor-profile__meta-value">6 года</div>
                    </div>
                    <div class="doctor-profile__meta-divider"></div>
                    <div class="doctor-profile__meta-item">
                        <div class="doctor-profile__meta-label">Прямая почта врача :</div>
                        <div class="doctor-profile__meta-value">name@clinica.ru</div>
                    </div>
                </div>

                <p class="doctor-profile__excerpt">
                    <strong>Врач клиники “Название”, Краснодар</strong><br><br>
                    Молодой и целеустремлённый специалист, посвятивший себя помощи людям, сталкивающимся с зависимостями. Шефиха Диляверовна сочетает современные медицинские знания и эмпатию, что помогает пациентам чувствовать поддержку и веру в выздоровление.
                </p>

                <button type="button" class="doctor-profile__button">Заказаться на прием</button>
            </div>
        </div>

        <div class="doctor-profile__schedule">
            <div class="doctor-profile__schedule-title">Часы приемы</div>
            <div class="doctor-profile__schedule-card">
                <?php
                $schedule = [
                    ['day' => 'ПН', 'time' => '08:00-20:00'],
                    ['day' => 'ВТ', 'time' => 'Выходной'],
                    ['day' => 'СР', 'time' => 'Выходной'],
                    ['day' => 'ЧТ', 'time' => '08:00-20:00'],
                    ['day' => 'ПТ', 'time' => '08:00-20:00'],
                    ['day' => 'СБ', 'time' => 'Выходной'],
                    ['day' => 'ВС', 'time' => '08:00-20:00'],
                ];

                foreach ($schedule as $index => $item) {

                    $is_dayoff = stripos($item['time'], 'Выходной') !== false;

                    $is_first_in_group = false;
                    $is_last_in_group = false;

                    if (!$is_dayoff) {
                        $prev_index = $index - 1;
                        $next_index = $index + 1;

                        $is_first = $prev_index < 0;
                        $is_last = $next_index >= count($schedule);

                        $prev_is_dayoff =
                            $is_first ||
                            (isset($schedule[$prev_index]) &&
                                stripos($schedule[$prev_index]['time'], 'Выходной') !== false);
                        $next_is_dayoff =
                            $is_last ||
                            (isset($schedule[$next_index]) &&
                                stripos($schedule[$next_index]['time'], 'Выходной') !== false);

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
                    ?>
                    <div class="<?php echo esc_attr($row_class); ?>">
                        <div class="doctor-profile__schedule-day"><?php echo esc_html(
                            $item['day'],
                        ); ?></div>
                        <div class="doctor-profile__schedule-time"><?php echo esc_html(
                            $item['time'],
                        ); ?></div>
                    </div>
                    <?php
                }
                ?>
            </div>
        </div>

        <div class="doctor-profile__tabs">
            <button type="button" class="doctor-profile__tab doctor-profile__tab--active" data-tab="about">О Враче</button>
            <button type="button" class="doctor-profile__tab" data-tab="education">образование и опыт</button>
            <button type="button" class="doctor-profile__tab" data-tab="documents">документы</button>
            <button type="button" class="doctor-profile__tab" data-tab="reviews">отзывы</button>
        </div>

        <div class="doctor-profile__tabs-content">
            <div class="doctor-profile__tab-panel doctor-profile__tab-panel--active" data-panel="about">
                <div class="doctor-profile__text">
                    Зависимость — состояние, когда человек психологически и физически испытывает сильное желание или потребность в конкретном объекте. Стадии алкоголизма соответственно включают в себя постепенную алкогольную зависимость от спиртных напитков. Она может быть больше или меньше. Употребление этанола помогает справиться со стрессом или временно улучшить состояние, приводящее к появлению абстинентного синдрома. Сильно этому подвержены мужчины из-за устройства ДНК, но есть доля неумеренно пьющих и среди женщин.
                    <br><br>
                    Другие названия заболевания: алкогольная аддикция, алкоголизм, этилизм. Основные симптомы: чрезмерное употребление большого количества спиртного, отсутствие меры, абстиненция (нервозность, тошнота, потряхивание, бессонница), увеличение толерантности к крепким напиткам, игнорирование негативных последствий. Лечением занимается: врач-психотерапевт, психиатр, нарколог.
                </div>
            </div>

            <div class="doctor-profile__tab-panel" data-panel="education">
                <div class="doctor-profile__text">
                    Образование и профессиональный опыт врача играют ключевую роль в качестве медицинской помощи. Специалист с высшим медицинским образованием и многолетним опытом работы способен эффективно диагностировать и лечить различные формы зависимостей.
                    <br><br>
                    Профессиональная подготовка включает глубокое изучение наркологии, психиатрии и психотерапии, что позволяет комплексно подходить к решению проблем пациентов.
                </div>
            </div>

            <div class="doctor-profile__tab-panel" data-panel="documents">
                <div class="doctor-profile__text">
                    Все необходимые документы, подтверждающие квалификацию и право на ведение медицинской деятельности, находятся в открытом доступе. Врач имеет действующие лицензии и сертификаты, которые регулярно обновляются в соответствии с требованиями законодательства.
                </div>
            </div>

            <div class="doctor-profile__tab-panel" data-panel="reviews">
                <div class="doctor-profile__text">
                    Отзывы пациентов являются важным показателем качества медицинских услуг. Многие пациенты отмечают профессионализм, внимательность и индивидуальный подход к каждому случаю. Положительные результаты лечения подтверждают эффективность применяемых методик.
                </div>
            </div>
        </div>
    </section>
    <?php return ob_get_clean();
});
