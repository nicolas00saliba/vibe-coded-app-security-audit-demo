import { supabase } from "../lib/supabase";
// a permissão é decidida pelo RLS/servidor; a tela só esconde o botão
export async function apagarPedido(id: string) {
  await supabase.from("pedidos").delete().eq("id", id);
}
export function Painel({ texto }: { texto: string }) {
  return <div>{texto}</div>;
}
