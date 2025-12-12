---
title: Button vs Link — Choosing the Right Interactive Element
date: 2025-01-22
category: html-basics
difficulty: starter
source: https://developer.mozilla.org/en-US/docs/Web/HTML/Element/button
author: Stephanie Perdomo
---

# Button vs Link — Choosing the Right Interactive Element

## Explanation

Buttons and links can look similar on a website, but they serve very different semantic and functional purposes. A link (`<a>`) is designed for navigation — meaning it sends the user to another page, another section on the same page, or an external resource. When a link is activated, the browser’s URL changes.  

A button (`<button>`) is meant for actions that happen **on the current page** without navigating anywhere else. Common uses include submitting forms, opening or closing modals, toggling menus, and triggering JavaScript functions.  

Choosing the correct element is essential for usability and accessibility. Assistive technologies such as screen readers announce links and buttons differently. If you use a button for navigation or a link for an action, users may be confused about what will happen when they activate the element. Proper semantics ensure clearer expectations, better keyboard behavior, and a more accessible experience overall.

---

## When to Use

- **Use a Link (`<a>`):** When the user will be taken somewhere else — a new page, a section anchor, or an external website.  
- **Use a Button (`<button>`):** When the user performs an action that does not change the page location, such as opening a modal, submitting a form, or toggling UI components.

---

## Example

```html
<!-- Link: Navigates to another page -->
<a href="/about">Learn More</a>

<!-- Button: Performs an action -->
<button onclick="openModal()">Contact Us</button>
