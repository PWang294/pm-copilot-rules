# Choosing the values for DESIGN.md

Decide few things and reuse them. A new shade or size for one spot is how products start to look messy.

## Color
- Start from the subject or the brand. One leading color, one supporting color, one accent kept for the main button.
- Name colors by job (`background`, `text`, `action`, `danger`), not by hue, so a later change happens in one place.
- Text on its background: contrast of at least 4.5:1; large text, icons and field borders at least 3:1. Calculate it; don't judge by eye.
- Never let color be the only signal: an error also has words.
- Decide whether there is a dark version. If not, say so.

## Lettering
- One family for headings and one for reading, or one for both. Check the license, and load at most two files.
- Body at least 16px, line height about 1.5, lines under about 70 characters. Five or six sizes in total.

## Space and shape
- One step (for example 8px) and its multiples. More space between groups than inside them.
- One corner style, one border style, one shadow at most.

## Parts
For each part the product uses, write down its versions and states:
- **Buttons:** one main button per screen, a quieter second kind, a dangerous kind. Normal, hover, keyboard focus, pressed, switched off, working.
- **Fields:** label always visible above, help below, error next to the field.
- **Messages:** success, warning, error, empty, loading.

## Words
- Buttons say what happens: "Book Saturday", not "Submit".
- Errors: what happened, then what to do. Never blame the person.
- Empty screens say what will appear and how to start.
- The same thing has the same name everywhere.

## Avoiding the "AI-made" look
Purple gradients, a centered headline over three icon cards, emoji as icons, small capital labels over every heading, and cream backgrounds with a serif font are what everyone gets by default. If the page would still make sense with another company's name on it, go back to the subject.
