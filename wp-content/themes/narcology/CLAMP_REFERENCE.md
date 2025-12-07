# Справочник стандартных Clamp значений

Стандартные `clamp()` значения для адаптивной верстки. 

---

## Типографика

### Заголовки секций

```css
/* Основной заголовок секции */
font-size: clamp(27px, 2.3vw, 40px);

/* Заголовок карточки (большой) */
font-size: clamp(24px, 2.2vw, 28px);

/* Заголовок карточки (средний) */
font-size: clamp(20px, 2.2vw, 24px);

/* Заголовок карточки (малый) */
font-size: clamp(16px, 2.2vw, 22px);

/* Заголовок баннера */
font-size: clamp(20px, 4vw, 64px);
```

### Основной текст

```css
/* Базовый текст */
font-size: clamp(16px, 1.6vw, 16px);

/* Малый текст */
font-size: clamp(14px, 1.5vw, 15px);

/* Очень малый текст */
font-size: clamp(12px, 1.4vw, 14px);

/* Текст кнопки */
font-size: clamp(16px, 1.6vw, 16px);
font-size: clamp(16px, 1.4vw, 16px); /* Альтернативный */
```

### Цены

```css
/* Базовая цена */
font-size: clamp(16px, 1.8vw, 18px);

/* Большая цена (выделенная) */
font-size: clamp(18px, 2.3vw, 23px);
```

---

## Отступы и Padding

### Карточки

```css
/* Стандартный padding карточки */
padding: clamp(16px, 2vw, 20px);

/* Padding карточки (горизонтальный) */
padding: clamp(16px, 2vw, 20px) clamp(24px, 3vw, 40px);

/* Padding заголовка карточки */
padding: clamp(24px, 2.5vw, 31px) clamp(16px, 2vw, 20px);

/* Padding карточки (мобильный) */
padding: clamp(16px, 2vw, 20px) clamp(24px, 3vw, 30px);
```

### Секции

```css
/* Padding секции (вертикальный) */
padding-top: clamp(24px, 3vw, 40px);
padding-bottom: clamp(24px, 3vw, 40px);

/* Padding секции (большой) */
padding-top: clamp(30px, 4vw, 50px);
padding-bottom: clamp(30px, 4vw, 50px);

/* Padding секции (горизонтальный) */
padding-left: clamp(15px, 2vw, 20px);
padding-right: clamp(15px, 2vw, 20px);
```

### Кнопки

```css
/* Padding кнопки (малый) */
padding: clamp(10px, 1.2vw, 12px) clamp(12px, 1.4vw, 14px);

/* Padding кнопки (базовый) */
padding: clamp(14px, 1.7vw, 17px) clamp(18px, 2.2vw, 22px);

/* Padding кнопки (большой) */
padding: clamp(18px, 2.2vw, 22px) clamp(24px, 3vw, 30px);

/* Padding кнопки баннера */
padding: clamp(22px, 3vw, 30px) clamp(40px, 6vw, 60px);
```

---

## Gap (промежутки между элементами)

```css
/* Малый gap */
gap: clamp(12px, 1.5vw, 16px);

/* Базовый gap */
gap: clamp(15px, 2vw, 20px);

/* Средний gap */
gap: clamp(20px, 2.5vw, 30px);

/* Большой gap */
gap: clamp(35px, 5vw, 55px);
```

---

## Border Radius

```css
/* Малый радиус */
border-radius: clamp(3px, 0.4vw, 4px);

/* Базовый радиус */
border-radius: clamp(6px, 0.8vw, 8px);

/* Средний радиус */
border-radius: clamp(10px, 1.2vw, 12px);

/* Радиус карточки */
border-radius: clamp(12px, 1.5vw, 14px);

/* Большой радиус */
border-radius: clamp(16px, 2.5vw, 20px);

/* Очень большой радиус */
border-radius: clamp(20px, 2.5vw, 24px);
```

---

## Иконки и изображения

### Размеры иконок

```css
/* Малая иконка */
width: clamp(24px, 3vw, 32px);
height: clamp(24px, 3vw, 32px);

/* Базовая иконка */
width: clamp(32px, 4vw, 40px);
height: clamp(32px, 4vw, 40px);

/* Средняя иконка */
width: clamp(40px, 4vw, 50px);
height: clamp(40px, 4vw, 50px);

/* Большая иконка */
width: clamp(40px, 6vw, 80px);
height: clamp(40px, 6vw, 80px);
```

---

## Margin

```css
/* Малый margin */
margin: clamp(8px, 1vw, 10px);

/* Базовый margin */
margin: clamp(15px, 2vw, 20px);

/* Большой margin */
margin: clamp(20px, 3vw, 30px);

/* Отрицательный margin (для наложения) */
margin-top: clamp(-40px, -2.5vw, -30px);
top: clamp(-50px, -3vw, -40px);
```

---

## Списки

```css
/* Padding слева для списка */
padding-left: clamp(20px, 2.5vw, 25px);

/* Padding слева для списка (большой) */
padding-left: clamp(24px, 3vw, 30px);

/* Margin между элементами списка */
margin-bottom: clamp(8px, 1vw, 10px);
```

---

## Border

```css
/* Тонкая граница */
border: clamp(1.5px, 0.2vw, 2px) solid;

/* Базовая граница */
border: clamp(3px, 0.4vw, 4px) solid;

/* Толстая граница */
border: clamp(4px, 0.6vw, 6px) solid;
border-left: clamp(4px, 0.6vw, 6px) solid;
```

---

## Специфичные компоненты

### Баннер

```css
/* Padding баннера */
padding-top: clamp(30px, 4vw, 50px);

/* Позиционирование заголовка баннера */
top: clamp(30px, 4vw, 50px);
left: clamp(12px, 2vw, 15px);
right: clamp(12px, 2vw, 15px);

/* Высота изображения баннера (мобильный) */
height: clamp(400px, 65vh, 500px);
```

### Карточки услуг

```css
/* Gap между карточками */
gap: clamp(20px, 2.5vw, 30px);

/* Padding контента карточки */
padding: clamp(16px, 2vw, 20px);
```

### Особенности лечения

```css
/* Padding карточки */
padding: clamp(70px, 10vw, 90px) clamp(16px, 2vw, 20px) clamp(45px, 6vw, 60px)
    clamp(16px, 2vw, 20px);

/* Gap между карточками */
gap: clamp(120px, 18vw, 160px);

/* Заголовок карточки */
font-size: clamp(16px, 3.2vw, 32px);
```

### Гарантии

```css
/* Padding квадранта */
padding: clamp(20px, 3vw, 40px) clamp(15px, 2.5vw, 30px);

/* Размер иконки */
width: clamp(40px, 6vw, 80px);
height: clamp(40px, 6vw, 80px);

/* Текст гарантии */
font-size: clamp(14px, 1.8vw, 18px);
```

### Прайс услуг

```css
/* Padding элемента прайса */
padding: clamp(16px, 2vw, 20px) clamp(22px, 2.8vw, 28px);

/* Border radius */
border-radius: clamp(20px, 2.5vw, 24px);

/* Border left */
border-left: clamp(4px, 0.6vw, 6px) solid;
```

### Статьи

```css
/* Padding карточки статьи */
padding: clamp(24px, 3vw, 32px) clamp(22px, 2.8vw, 28px) clamp(28px, 3.5vw, 36px);

/* Высота изображения */
height: clamp(160px, 20vw, 200px);

/* Размер контролов */
width: clamp(40px, 5vw, 54px);
height: clamp(40px, 5vw, 54px);
```

---

## Мобильные версии (max-width: 768px)

### Общие паттерны для мобильных

```css
/* Padding карточек */
padding: clamp(16px, 2vw, 20px) clamp(24px, 3vw, 30px);

/* Gap между элементами */
gap: clamp(15px, 2vw, 20px);

/* Border radius */
border-radius: clamp(12px, 1.5vw, 14px);

/* Размеры иконок */
width: clamp(32px, 4vw, 40px);
height: clamp(32px, 4vw, 40px);
```

---

## Рекомендации

Для новых компонентов используйте стандартные значения из этого справочника:

- Карточки: `padding: clamp(16px, 2vw, 20px)`
- Заголовки секций: `font-size: clamp(27px, 2.3vw, 40px)`
- Gap между элементами: `gap: clamp(15px, 2vw, 20px)`
- Border-radius карточек: `border-radius: clamp(12px, 1.5vw, 14px)`

Если нужно уникальное значение, создай clamp с похожей логикой (min, vw, max) и добавь в этот справочник.

Формула clamp: `clamp(минимальное_значение, vw_значение, максимальное_значение)`

- 16px - минимальный размер (для маленьких экранов)
- 2vw - адаптивное значение (2% от ширины viewport)
- 20px - максимальный размер (для больших экранов)

---

## Быстрый поиск

- Заголовок секции: `clamp(27px, 2.3vw, 40px)`
- Заголовок карточки: `clamp(24px, 2.2vw, 28px)`
- Базовый текст: `clamp(16px, 1.6vw, 16px)`
- Padding карточки: `clamp(16px, 2vw, 20px)`
- Padding секции: `clamp(24px, 3vw, 40px)`
- Gap базовый: `clamp(15px, 2vw, 20px)`
- Border radius карточки: `clamp(12px, 1.5vw, 14px)`
- Иконка базовая: `clamp(32px, 4vw, 40px)`

---
