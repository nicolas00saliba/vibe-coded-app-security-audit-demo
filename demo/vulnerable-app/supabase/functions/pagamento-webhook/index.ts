// webhook de pagamento fictício, sem conferir assinatura
Deno.serve(async (req) => {
  const evento = await req.json();
  if (evento.type === "checkout.session.completed") {
    // marca pedido como pago
  }
  return new Response("ok", { headers: { "Access-Control-Allow-Origin": "*" } });
});
