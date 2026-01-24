# Styling Guide: Yellow, Black & White Theme

## Color Palette

### Primary Colors

- **Yellow**: `#FFD700` (Gold)
- **Black**: `#000000`
- **White**: `#FFFFFF`

### Extended Palette

- **Light Yellow**: `#FFF9C4`
- **Dark Yellow**: `#F9A825`
- **Gray**: `#808080` (for subtle accents)

---

## Typography

### Headings

```css
h1 {
  color: #000000;
  background: #ffd700;
  padding: 1rem;
  text-align: center;
}

h2 {
  color: #000000;
  border-bottom: 3px solid #ffd700;
  padding-bottom: 0.5rem;
}

h3 {
  color: #000000;
  border-left: 4px solid #ffd700;
  padding-left: 1rem;
}
```

### Body Text

```css
body {
  background-color: #ffffff;
  color: #000000;
  font-family: "Inter", "Helvetica", sans-serif;
  line-height: 1.6;
}
```

---

## Layout Components

### Header/Navigation

```css
.header {
  background: #000000;
  color: #ffffff;
  padding: 1rem 2rem;
}

.nav-link {
  color: #ffffff;
  text-decoration: none;
  transition: color 0.3s;
}

.nav-link:hover {
  color: #ffd700;
}
```

### Buttons

```css
.btn-primary {
  background: #ffd700;
  color: #000000;
  border: none;
  padding: 0.75rem 1.5rem;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s;
}

.btn-primary:hover {
  background: #f9a825;
  transform: translateY(-2px);
}

.btn-secondary {
  background: #000000;
  color: #ffffff;
  border: 2px solid #ffd700;
  padding: 0.75rem 1.5rem;
}
```

### Cards

```css
.card {
  background: #ffffff;
  border: 2px solid #ffd700;
  border-radius: 8px;
  padding: 1.5rem;
  margin: 1rem 0;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.card-header {
  background: #ffd700;
  color: #000000;
  padding: 0.75rem 1.5rem;
  margin: -1.5rem -1.5rem 1rem -1.5rem;
  border-radius: 6px 6px 0 0;
}
```

---

## Responsive Design

### Mobile First Approach

```css
/* Mobile */
.container {
  padding: 1rem;
}

/* Tablet */
@media (min-width: 768px) {
  .container {
    padding: 2rem;
  }
}

/* Desktop */
@media (min-width: 1024px) {
  .container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 3rem;
  }
}
```

---

## UI Elements

### Forms

```css
.form-group {
  margin-bottom: 1.5rem;
}

.form-label {
  color: #000000;
  font-weight: bold;
  display: block;
  margin-bottom: 0.5rem;
}

.form-input {
  border: 2px solid #ffd700;
  padding: 0.75rem;
  background: #ffffff;
  color: #000000;
  width: 100%;
  transition: border-color 0.3s;
}

.form-input:focus {
  outline: none;
  border-color: #f9a825;
  box-shadow: 0 0 0 3px rgba(255, 215, 0, 0.2);
}
```

### Tables

```css
.table {
  width: 100%;
  border-collapse: collapse;
  background: #ffffff;
}

.table th {
  background: #ffd700;
  color: #000000;
  padding: 1rem;
  text-align: left;
  font-weight: bold;
}

.table td {
  padding: 0.75rem 1rem;
  border-bottom: 1px solid #ffd700;
}

.table tr:hover {
  background: #fff9c4;
}
```

---

## Animation & Transitions

### Hover Effects

```css
.hover-lift {
  transition:
    transform 0.3s ease,
    box-shadow 0.3s ease;
}

.hover-lift:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
}
```

### Color Transitions

```css
.color-transition {
  transition:
    color 0.3s ease,
    background-color 0.3s ease;
}
```

---

## Usage Examples

### React Components

```jsx
const Button = ({ variant, children, ...props }) => {
  const baseClass = "btn color-transition";
  const variantClass = variant === "primary" ? "btn-primary" : "btn-secondary";

  return (
    <button className={`${baseClass} ${variantClass}`} {...props}>
      {children}
    </button>
  );
};
```

### Tailwind CSS Classes

```html
<!-- Primary Button -->
<button
  class="bg-yellow-400 text-black font-bold py-3 px-6 hover:bg-yellow-500 transition-all"
>
  Click Me
</button>

<!-- Card -->
<div class="bg-white border-2 border-yellow-400 rounded-lg p-6 shadow-md">
  <div class="bg-yellow-400 text-black p-4 -m-6 mb-4 rounded-t-lg">
    <h3 class="font-bold">Card Title</h3>
  </div>
  <p class="text-black">Card content goes here...</p>
</div>
```

---

## Accessibility Guidelines

- **Contrast Ratios**: Ensure text meets WCAG AA standards
  - Black on white: 21:1 (Excellent)
  - Yellow on black: 19.6:1 (Excellent)
  - Black on yellow: 19.6:1 (Excellent)

- **Focus States**: Always provide visible focus indicators
- **Color Independence**: Don't rely solely on color to convey information

---

## Implementation Checklist

- [ ] Define CSS custom properties for colors
- [ ] Create component library with consistent styling
- [ ] Implement responsive breakpoints
- [ ] Add hover and focus states
- [ ] Test accessibility compliance
- [ ] Document component usage
- [ ] Create design system tokens

---

## Quick Reference

| Element          | Background | Text  | Border |
| ---------------- | ---------- | ----- | ------ |
| Primary Button   | Yellow     | Black | None   |
| Secondary Button | Black      | White | Yellow |
| Card             | White      | Black | Yellow |
| Header           | Black      | White | None   |
| Input            | White      | Black | Yellow |

---

_This styling guide provides a comprehensive foundation for implementing a consistent yellow, black, and white theme across different applications._
