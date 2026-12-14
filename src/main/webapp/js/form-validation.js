// Capability 5: user-friendly browser checks; the servlet repeats them on the server.
document.addEventListener('DOMContentLoaded', () => {
  const form = document.getElementById('plantForm');
  if (!form) return;
  const fields = ['plantName', 'wateringDays', 'sunlight'];
  const message = (field) => {
    const value = field.value.trim();
    if (field.id === 'plantName') {
      if (!value) return 'Plant name is required.';
      return /^[A-Za-z][A-Za-z '\-]{0,49}$/.test(value) ? '' : 'Use 1–50 letters, spaces, apostrophes, or hyphens.';
    }
    if (field.id === 'wateringDays') {
      if (!value) return 'Watering interval is required.';
      return /^\d+$/.test(value) && Number(value) >= 1 && Number(value) <= 30
        ? '' : 'Enter a whole number from 1 to 30.';
    }
    if (field.id === 'sunlight') {
      return ['Direct sunlight', 'Bright indirect light', 'Low light'].includes(value)
        ? '' : 'Choose a sunlight preference.';
    }
    return '';
  };
  const validate = (field) => {
    const error = message(field);
    field.classList.toggle('is-invalid', Boolean(error));
    field.setAttribute('aria-invalid', error ? 'true' : 'false');
    document.getElementById(field.id + 'Error').textContent = error;
    return !error;
  };
  fields.forEach(id => {
    const field = document.getElementById(id);
    field.addEventListener(field.tagName === 'SELECT' ? 'change' : 'input', () => validate(field));
  });
  form.addEventListener('submit', event => {
    const invalid = fields.map(id => document.getElementById(id)).filter(field => !validate(field));
    if (invalid.length) { event.preventDefault(); invalid[0].focus(); }
  });
});
