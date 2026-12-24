function authorized(request, env) {
  const email = request.headers.get("CF-Access-Authenticated-User-Email") || "";
  return email.toLowerCase() === (env.ADMIN_EMAIL || "").toLowerCase();
}
export async function onRequestGet({ request, env }) {
  if (!authorized(request,env)) return Response.json({error:"Accès refusé"},{status:403});
  const {results=[]} = await env.DB.prepare("SELECT * FROM members ORDER BY created_at DESC").all();
  return Response.json({members:results});
}
