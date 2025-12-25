document.addEventListener('DOMContentLoaded', function() {
  const phoneInput = document.querySelector('.wpcf7-form input[type="tel"].input-field');
  
  if (phoneInput) {
    function formatPhone(value) {
      let numbers = value.replace(/\D/g, '');
      if (numbers.length > 11) numbers = numbers.slice(0, 11);
      
      let result = '+7';
      if (numbers.length > 1) {
        result += ' (' + numbers.substring(1, 4);
        if (numbers.length >= 4) result += ') ' + numbers.substring(4, 7);
        if (numbers.length >= 7) result += '-' + numbers.substring(7, 9);
        if (numbers.length >= 9) result += '-' + numbers.substring(9, 11);
      }
      return result;
    }
    
    // **ГЛАВНОЕ ИЗМЕНЕНИЕ - обрабатываем keydown для Backspace**
    phoneInput.addEventListener('keydown', function(e) {
      if (e.key === 'Backspace') {
        const cursorPos = this.selectionStart;
        const value = this.value;
        
        // Если курсор на тире или пробеле - удаляем их + следующую цифру
        if (['-', ' ', '(', ')'].includes(value[cursorPos]) || ['-', ' ', '(', ')'].includes(value[cursorPos-1])) {
          e.preventDefault();
          
          // Ручное удаление: убираем 1-2 символа назад + переформатируем
          let newNumbers = value.replace(/\D/g, '').slice(0, -1);
          this.value = formatPhone(newNumbers);
          return;
        }
      }
    });
    
    // input только для добавления цифр
    phoneInput.addEventListener('input', function(e) {
      // Запрещаем ввод НЕ цифр
      if (!/[0-9]/.test(e.data) && e.data !== null) {
        e.preventDefault();
        return;
      }
      
      const cursorPos = this.selectionStart;
      const newValue = formatPhone(this.value);
      this.value = newValue;
      
      // Позиция курсора после добавления
      this.setSelectionRange(cursorPos, cursorPos);
    });
    
    phoneInput.addEventListener('focus', function() {
      if (!this.value || this.value === '+7') this.value = '+7 (';
    });
    
    phoneInput.addEventListener('blur', function() {
      if (this.value === '+7 (' || this.value === '+7') this.value = '';
    });
  }
});
