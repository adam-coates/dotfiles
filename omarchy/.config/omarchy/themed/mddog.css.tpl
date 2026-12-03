/*
 * Omarchy theme for mddog (mdd), the terminal Markdown viewer.
 * Omarchy renders this into ~/.local/state/omarchy/current/theme/mddog.css
 * on every theme switch; ~/.config/mddog/config.toml points `theme` at it.
 * mddog reads the theme at startup, so a running mdd keeps the old colours.
 * Only #rrggbb colours are allowed. Tokens left out (find matches, link hints,
 * fonts, sizes) come from the obsidian base. Tokens: mddog.pages.dev/docs/themes
 */
:root {
  color-scheme: {{ mode }};
  --mddog-base: obsidian-{{ mode }};

  /* The terminal chrome */
  --mddog-bg: {{ background }};
  --mddog-fg: {{ foreground }};
  --mddog-fg-muted: {{ mix foreground background 35% }};
  --mddog-fg-bright: {{ bright_foreground }};
  --mddog-selection-bg: {{ selection_background }};
  --mddog-bar-bg: {{ lighter_background }};
  --mddog-border: {{ selection_background }};
  --mddog-skeleton: {{ lighter_background }};

  /* The page */
  --mddog-text: {{ foreground }};
  --mddog-text-muted: {{ mix foreground background 35% }};
  --mddog-heading: {{ bright_foreground }};
  --mddog-link: {{ blue }};
  --mddog-accent: {{ accent }};
  --mddog-code-bg: {{ lighter_background }};
  --mddog-pre-bg: {{ mix background foreground 6% }};
  --mddog-alt-bg: {{ mix background foreground 4% }};
  --mddog-rule: {{ selection_background }};
  --mddog-mark-bg: {{ mix background yellow 35% }};
  --mddog-text-selection: {{ selection_background }};
  --mddog-button-bg: {{ lighter_background }};

  /* Alerts: > [!NOTE] and friends */
  --mddog-alert-note: {{ blue }};
  --mddog-alert-tip: {{ green }};
  --mddog-alert-important: {{ magenta }};
  --mddog-alert-warning: {{ yellow }};
  --mddog-alert-caution: {{ red }};
  --mddog-alert-note-bar: {{ blue }};
  --mddog-alert-tip-bar: {{ green }};
  --mddog-alert-important-bar: {{ magenta }};
  --mddog-alert-warning-bar: {{ yellow }};
  --mddog-alert-caution-bar: {{ red }};
  --mddog-diff-add-bg: {{ mix background green 20% }};
  --mddog-diff-del-bg: {{ mix background red 20% }};

  /* Code */
  --mddog-pl-comment: {{ mix foreground background 50% }};
  --mddog-pl-keyword: {{ red }};
  --mddog-pl-string: {{ green }};
  --mddog-pl-constant: {{ magenta }};
  --mddog-pl-entity: {{ blue }};
  --mddog-pl-inserted: {{ green }};
  --mddog-pl-deleted: {{ red }};
  --mddog-pl-variable: {{ orange }};
  --mddog-pl-tag: {{ cyan }};
}
