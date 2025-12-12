---
title: When and How to Use ARIA Role Attributes
date: 2025-01-23
category: accessibility
difficulty: intermediate
source: https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Roles
author: Stephanie Perdomo
---

# When and How to Use `role` Attributes

## Explanation

ARIA (Accessible Rich Internet Applications) roles are used to communicate the purpose or behavior of an element to assistive technologies such as screen readers. While native HTML elements already include built-in semantics—for example, `<button>`, `<nav>`, and `<header>`—generic elements like `<div>` and `<span>` do not. The `role` attribute helps fill this semantic gap by clearly defining what an element represents. Adding roles such as `role="button"` or `role="navigation"` gives assistive tools the context they need to convey meaning and functionality to users.

It’s important to remember that ARIA should **never replace semantic HTML when a native element already exists**. Using `<div role="button">` is less accessible than simply using `<button>`, unless a truly custom interaction requires it. Properly applying ARIA roles can significantly improve accessibility, particularly when creating custom UI components or when JavaScript or CSS strips away native semantics. The goal is to enhance clarity for users with disabilities while maintaining semantic correctness in your markup.

---

## When to Use

- **Use ARIA roles** when building custom UI components without built-in semantics (e.g., custom tabs, dropdowns, or sliders).  
- **Use `role`** to restore or reinforce semantics if heavy scripting or styling removes native meaning.  
- **Avoid ARIA roles** on elements that already have semantic meaning (like `<button>`, `<nav>`, `<header>`, `<li>`, `<input>`, etc.).  

---

## Example

```html
<!-- Custom button created from a div -->
<div role="button" tabindex="0" onclick="submitForm()">
  Submit
</div>

<!-- Navigation landmark (role optional because <nav> is already semantic) -->
<nav role="navigation">
  <ul>
    <li><a href="/home">Home</a></li>
    <li><a href="/about">About</a></li>
  </ul>
</nav>
