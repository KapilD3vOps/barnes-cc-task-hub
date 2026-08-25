import { createClient } from "@supabase/supabase-js";

const url = import.meta.env.VITE_SUPABASE_URL;
const anonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

if (!url || !anonKey) {
  // Doesn't throw - lets the app render a clear on-screen message instead of a blank page.
  console.error(
    "Missing Supabase config. Set VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY " +
      "in your .env file (local) or as GitHub repo secrets (deployed build)."
  );
}

export const supabase = url && anonKey ? createClient(url, anonKey) : null;
