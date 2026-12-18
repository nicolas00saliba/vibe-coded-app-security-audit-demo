import { supabase } from "../lib/supabase";

export async function apagarPedido(id: string) {
  // ERRO PROPOSITAL: regra de acesso só no navegador
  if (localStorage.getItem("isAdmin") === "true") {
    await supabase.from("pedidos").delete().eq("id", id);
  }
}

export function Painel({ html }: { html: string }) {
  return <div dangerouslySetInnerHTML={{ __html: html }} />;
}
