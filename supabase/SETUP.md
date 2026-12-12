# Supabase setup

1. In the Supabase SQL Editor, run `setup.sql` to create the account-owned planner table and Row Level Security policy.
2. In Authentication → URL Configuration, set the Site URL to `https://mariamezakilla.github.io/pink-orbit/` and add that same URL to the allowed redirect URLs.
3. Enable email sign-in. For sending links to people beyond the project's test recipients, configure a custom SMTP provider in the Authentication settings.
4. Install the Supabase CLI, run `supabase link --project-ref avvzytiyxiwuqosnzegm`, then deploy account deletion with `supabase functions deploy delete-account`. The function uses Supabase's server-side `SUPABASE_SERVICE_ROLE_KEY`; never put that key in the website or share it.

The browser uses only the project's URL and publishable key. Tasks are stored in `planner_data`, protected by RLS, and scoped to the signed-in user. API keys and phone settings remain in that browser and are not uploaded.
