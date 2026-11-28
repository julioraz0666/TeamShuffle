import {supabaseConfig} from './config.mjs';
export async function connect(){
 const {createClient}=await import('https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm');
 const db=createClient(supabaseConfig.url,supabaseConfig.key);
 const check=({data,error})=>{if(error)throw Error(error.message);return data};
 return {
 watch:fn=>db.auth.onAuthStateChange((_event,session)=>fn(session?.user??null)),
 login:async(email,password)=>{const data=check(await db.auth.signInWithPassword({email,password}));const rows=check(await db.from('admins').select('id').eq('id',data.user.id));if(!rows.length){await db.auth.signOut();throw Error('Accès refusé')}return data;},
 logout:async()=>check(await db.auth.signOut()),
 save:async r=>check(await db.from('draws').insert({id:r.id, payload:r})),
 list:async()=>check(await db.from('draws').select('payload').order('created_at',{ascending:false}).limit(100)).map(x=>x.payload),
 publish:async r=>check(await db.rpc('publish_draw',{draw_id:r.id})),
 read:async id=>check(await db.rpc('read_published_draw',{draw_id:id}))
 };
}
