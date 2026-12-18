import Stripe from "https://esm.sh/stripe@14";
const stripe = new Stripe(Deno.env.get("STRIPE_SECRET_KEY")!);
Deno.serve(async (req) => {
  const assinatura = req.headers.get("stripe-signature")!;
  const corpo = await req.text();
  const evento = await stripe.webhooks.constructEventAsync(corpo, assinatura, Deno.env.get("STRIPE_WEBHOOK_SECRET")!);
  return new Response("ok");
});
