import { createClient } from "@supabase/supabase-js";

// ERRO PROPOSITAL: chave de serviço no código do navegador (valor falso)
const SERVICE = "sb_secret_EXEMPLO_FALSO_1234567890";
export const supabase = createClient(import.meta.env.VITE_SUPABASE_URL, SERVICE);
