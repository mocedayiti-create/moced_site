export async function onRequestPost({ request, env }) {
  try {
    const data = await request.json();
    const fields = ["nom","prenom","naissance","lieu","type","identite","sexe","adresse","departement","commune","telephone","whatsapp","email","profession","kalite_manm","wol_manm"];
    const clean = {};
    for (const key of fields) clean[key] = String(data[key] ?? "").trim().slice(0, 500);
    if (!clean.nom || !clean.prenom || !clean.telephone || !clean.kalite_manm || !clean.wol_manm)
      return Response.json({error:"Tanpri ranpli tout chan obligatwa yo."},{status:400});
    const bytes = crypto.getRandomValues(new Uint8Array(8));
    const token = [...bytes].map(x=>x.toString(16).padStart(2,"0")).join("").toUpperCase();
    const id = `MEM-${token.slice(0,10)}`, code = `MOCED-${token}`, date = new Date().toISOString().slice(0,10);
    await env.DB.prepare(`INSERT INTO members
      (id,code,date,nom,prenom,naissance,lieu,type,identite,sexe,adresse,departement,commune,telephone,whatsapp,email,profession,kalite_manm,wol_manm)
      VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)`)
      .bind(id,code,date,...fields.map(k=>clean[k])).run();
    return Response.json({id,code,date});
  } catch (e) {
    return Response.json({error:"Nou pa kapab anrejistre enskripsyon an kounye a."},{status:500});
  }
}
