// document.addEventListener('DOMContentLoaded', function() {
//   // Находим элементы
//   const checkbox = document.querySelector('input[name="consent-1"]');
//   const submitButton = document.querySelector('.calculator-form__submit');
  
//   if (checkbox && submitButton) {
//     // Функция блокировки/разблокировки кнопки
//     function toggleButton() {
//       if (checkbox.checked) {
//         submitButton.disabled = false;
//         submitButton.style.opacity = '1';
//         submitButton.style.cursor = 'pointer';
//         submitButton.classList.remove('disabled');
//       } else {
//         submitButton.disabled = true;
//         submitButton.style.opacity = '0.5';
//         submitButton.style.cursor = 'not-allowed';
//         submitButton.classList.add('disabled');
//       }
//     }
    
//     // Изначально блокирум кнопку
//     toggleButton();
    
//     // Отслеживаем изменения чекбокса
//     checkbox.addEventListener('change', toggleButton);
//   }
// });
