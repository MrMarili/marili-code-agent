# Marili Code Agent

פלאגין Cursor לסוכן פיתוח אחיד — עם חוקים, בדיקות, אבטחה, ו-workflow לפתיחת פרויקטים חדשים.

## מה כלול

| רכיב | תיאור |
|------|--------|
| **Agent** | `@marili-code-agent` — סוכן פיתוח senior |
| **Command** | `/init` — אתחול פרויקט חדש |
| **Rules** | סטנדרטים, בדיקות, decision gates, runtime safety, הערות |
| **Skill** | `project-init` — workflow מפורט לפתיחת פרויקט |

## התקנה מקומית

הפלאגין מותקן ב:

```
~/.cursor/plugins/local/marili-code-agent/
```

### הפעלה

1. **Restart Cursor** (או `Developer: Reload Window`)
2. פתח **Settings → Rules / Skills / Agents**
3. ודא שה-rules, agent, ו-command נטענו

### שימוש בפרויקט חדש

1. פתח את הפרויקט ב-Cursor
2. בחר agent: `@marili-code-agent`
3. הרץ: `/init`
4. עבור על שלבי ההחלטה (שפה, UI, לקוח-שרת, testing)
5. לאחר יצירת `.cursor/project-config.json` — התחל לבקש features

## חוקים עיקריים

- **Plan → Decision → Approval → Implement** — לא מממשים לפני אישור
- **Unit tests** לכל יחידת קוד חדשה
- **קוד מאובטח** — validation, ללא secrets בקוד
- **הפרדה לקומפוננטות** — UI / logic / services
- **אין כפל קוד** — חיפוש ושימוש חוזר בקוד קיים
- **הערות** — עד 3 שורות לכל פונקציה חדשה
- **אזהרות** — לולאות אינסופיות, רקורסיה, polling תכוף

## קישור rules לפרויקט (אופציונלי)

```bash
chmod +x scripts/link-to-project.sh
./scripts/link-to-project.sh /path/to/your/project
```

## פרסום ל-GitHub (שלב 2)

1. צור repo חדש (למשל `marili-code-agent`)
2. העתק את תוכן הפלאגין ל-repo
3. Push ל-GitHub
4. בפרויקט חדש: **Settings → Rules/Skills/Agents → Add from GitHub** + URL

## מבנה קבצים

```
marili-code-agent/
├── .cursor-plugin/plugin.json
├── agents/marili-code-agent.md
├── commands/init.md
├── skills/project-init/SKILL.md
├── rules/
│   ├── core-standards.mdc
│   ├── testing-standards.mdc
│   ├── decision-gates.mdc
│   ├── runtime-safety.mdc
│   └── function-comments.mdc
├── templates/project-config.schema.json
├── scripts/link-to-project.sh
└── README.md
```

## רישיון

MIT
