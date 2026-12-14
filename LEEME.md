# Study Hub – clave de Gemini oculta (nadie la ve)

La clave vive en un secreto de Supabase; la página llama a una función `gemini-proxy`. No hay botón ni clave visible.

## A) Crear la función (una sola vez, desde el navegador)
1. Supabase → **Edge Functions** → **Deploy a new function → Via Editor**.
2. Nombre: `gemini-proxy`. Borra el código de ejemplo y pega TODO `supabase-function/index.ts`.
3. Desactiva **Verify JWT** (en los ajustes de la función) y pulsa **Deploy**.
4. **Edge Functions → Secrets → Add new secret**: nombre `GEMINI_API_KEY`, valor = tu clave de Gemini (aistudio.google.com/apikey).

## B) Subir la página
GitHub → Upload files: `index.html`, `config.js`, `supabase.sql` (la carpeta `supabase-function` es opcional).
Settings → Pages → Deploy from a branch → `main` / root.

Para cambiar la clave: solo edita el secreto `GEMINI_API_KEY` en Supabase. No hay que volver a subir nada.
