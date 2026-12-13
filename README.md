# ARAI – free setup (about 20 minutes, no card needed)

Everything below has a free plan: Supabase (login + saved chats), Google AI Studio (the AI brain), GitHub, Netlify.

## 1. Supabase (login + chat history)
1. supabase.com > New project (free). Wait until it finishes.
2. SQL Editor > New query > paste all of `supabase.sql` > Run.
3. Project Settings > API: copy the **Project URL** and the **anon public** key.
4. Open `config.js` and paste both values.
5. Authentication > Sign In / Providers: make sure **Email** is on. For quick testing you can switch off “Confirm email”.

## 2. The AI brain (Google AI Studio)
1. aistudio.google.com/apikey > create a key. Never put this key in any file you upload.
2. On Google’s Gemini API pricing page, find a model marked “Free of charge” on the free tier and copy its model ID. Use it as `GEMINI_MODEL` below. Free models and limits change, so check this page again if ARAI stops answering.
3. Free-tier prompts may be used by Google to improve its products, and free-tier apps for users in the EEA, Switzerland or the UK are not allowed. Keep that in mind before sharing widely.

## 3. Netlify (hosting)
1. Put this whole folder in a new GitHub repository.
2. Netlify > Add new site > Import from GitHub > choose the repo > Deploy.
3. Site configuration > Environment variables, add:
   - `GEMINI_API_KEY` = your Google key
   - `GEMINI_MODEL` = the free model ID from step 2
   - `SUPABASE_URL` = the Project URL
   - `SUPABASE_ANON_KEY` = the anon key
   - `DAILY_LIMIT` = messages per person per day (optional, default 30)
4. Deploys > Trigger deploy > Deploy site.
5. Back in Supabase: Authentication > URL Configuration > set **Site URL** to your Netlify address (https://your-site.netlify.app).

## 4. Test
Open your Netlify address, create an account, and say hi to ARAI.

## Notes
- Daily limit is per person and can’t be reset by deleting chats.
- Supabase free projects can pause when nobody uses them for a while. Open the dashboard and resume if that happens.
- Netlify’s free functions have a short time limit. If a long answer times out, lower `maxOutputTokens` in `netlify/functions/chat.js`.
