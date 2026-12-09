(()=>{'use strict';
const cfg=window.NCS_CONFIG||{},db=window.supabase?.createClient(cfg.SUPABASE_URL,cfg.SUPABASE_ANON_KEY);
const $=s=>document.querySelector(s),esc=v=>String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
let cats=[],products=[],activeCat='all',activeSub='all',query='';
const localCategoryImages={
 'packaging':'assets/products/sindapac-650ml-hd.webp',
 'flour':'assets/products/perfect-original-breading-12-5kg.webp',
 'flours':'assets/products/perfect-original-breading-12-5kg.webp',
 'bakery':'assets/products/sabat-naan-bread.webp',
 'oils':'assets/products/unity-vegetable-oil-20l.webp',
 'cooking ingredients':'assets/products/unity-vegetable-oil-20l.webp'
};
function localProductImage(p){
 const n=String(p.name||'').toLowerCase();
 if(n.includes('breading') && n.includes('perfect')) return 'assets/products/perfect-original-breading-12-5kg.webp';
 if(n.includes('unity oil') && n.includes('20')) return 'assets/products/unity-vegetable-oil-20l.webp';
 if(n.includes('golden wonder')) return 'assets/products/golden-wonder-frying-oil-20l.webp';
 if(n.includes('nan bread') || n.includes('naan')) return 'assets/products/sabat-naan-bread.webp';
 if(n.includes('a650 cont') || n.includes('650 cont')) return 'assets/products/sindapac-650ml-hd.webp';
 if(n.includes('4oz ice cream') || n.includes('4 oz')) return 'assets/products/sindapac-4oz-hd.webp';
 return null;
}
function categoryLocalImage(category){
 const n=String(category?.name||'').toLowerCase();
 return localCategoryImages[n] || 'assets/warehouse.png';
}
function imageCandidates(product,category){
 const candidates=[product?.image_url,localProductImage(product||{}),categoryLocalImage(category),'assets/warehouse.png'];
 return [...new Set(candidates.filter(Boolean))];
}
function applyImageFallback(img,candidates){
 const list=candidates.filter(Boolean);let index=Math.max(0,list.indexOf(img.getAttribute('src')));
 img.addEventListener('error',()=>{index+=1;if(index<list.length){img.src=list[index];}else{img.removeAttribute('src');img.alt='Product image unavailable';img.classList.add('image-unavailable');}});
}
function renderCats(){const all=`<button class="cat-filter ${activeCat==='all'?'active':''}" data-cat="all">All categories <span>↗</span></button>`;$('#categoryList').innerHTML=cats.map(c=>`<button class="cat-filter ${activeCat===c.id?'active':''}" data-cat="${esc(c.id)}">${esc(c.name)} <span>↗</span></button>`).join('');document.querySelectorAll('[data-cat]').forEach(b=>b.addEventListener('click',()=>{activeCat=b.dataset.cat;activeSub='all';render()}));}
function render(){renderCats();const cat=cats.find(c=>String(c.id)===String(activeCat));$('#categoryFeature').innerHTML=`<div><small>PRODUCT RANGE</small><h3>${esc(cat?.name||'All products')}</h3><p>${esc(cat?.description||'Browse our complete catering and foodservice catalogue.')}</p></div>`;const scoped=products.filter(p=>activeCat==='all'||String(p.category_id)===String(activeCat));const subs=[...new Set(scoped.map(p=>p.subcategory).filter(Boolean))].sort();$('#subcategories').innerHTML=subs.length?`<button class="sub-filter ${activeSub==='all'?'active':''}" data-sub="all">All groups</button>`+subs.map(s=>`<button class="sub-filter ${activeSub===s?'active':''}" data-sub="${esc(s)}">${esc(s)}</button>`).join(''):'';document.querySelectorAll('[data-sub]').forEach(b=>b.addEventListener('click',()=>{activeSub=b.dataset.sub;render()}));const filtered=scoped.filter(p=>(activeSub==='all'||p.subcategory===activeSub)&&(`${p.name} ${p.description||''} ${p.subcategory||''} ${cat?.name||''}`).toLowerCase().includes(query));$('#resultCount').textContent=`${filtered.length} product${filtered.length===1?'':'s'} shown`;$('#productGrid').innerHTML=filtered.length?filtered.map(p=>{const category=cats.find(c=>String(c.id)===String(p.category_id));const image=imageCandidates(p,category)[0];return `<article class="product-card" data-product="${esc(p.id)}"><div class="product-image"><img loading="lazy" src="${esc(image)}" data-fallbacks="${esc(JSON.stringify(imageCandidates(p,category)))}" alt="${esc(p.name)}"><span class="image-tag">${esc(category?.name||'NORTHERN CS')}</span></div><div class="product-info"><small>${esc(p.subcategory||category?.name||'Product')}</small><h3>${esc(p.name)}</h3><p>${esc(p.description||'Contact our team for product details and availability.')}</p><span class="product-link">VIEW PRODUCT DETAILS ↗</span></div></article>`}).join(''):'<div class="loading">No products found in this selection.</div>';$('#emptyState').hidden=!!filtered.length;document.querySelectorAll('[data-product]').forEach(card=>card.addEventListener('click',()=>openProduct(card.dataset.product)));document.querySelectorAll('.product-image img[data-fallbacks]').forEach(img=>{try{applyImageFallback(img,JSON.parse(img.dataset.fallbacks));}catch(_){applyImageFallback(img,['assets/warehouse.png']);}});}
function openProduct(id){const p=products.find(x=>String(x.id)===String(id));if(!p)return;const c=cats.find(x=>String(x.id)===String(p.category_id));const candidates=imageCandidates(p,c);$('#dialogImage').src=candidates[0];$('#dialogImage').onerror=()=>{const next=candidates.findIndex(x=>x===$('#dialogImage').src);$('#dialogImage').src=candidates[next+1]||'assets/warehouse.png';$('#dialogImage').onerror=()=>{$('#dialogImage').style.visibility='hidden';};};$('#dialogImage').style.visibility='visible';$('#dialogImage').alt=p.name;$('#dialogCategory').textContent=c?.name||'Northern CS Ltd';$('#dialogName').textContent=p.name;$('#dialogDescription').textContent=p.description||'Contact our team for details and availability.';$('#dialogSubcategory').textContent=p.subcategory||'';$('#productDialog').hidden=false}
$('#searchInput').addEventListener('input',e=>{query=e.target.value.trim().toLowerCase();render()});document.querySelectorAll('[data-close]').forEach(b=>b.addEventListener('click',()=>$('#productDialog').hidden=true));document.addEventListener('keydown',e=>{if(e.key==='Escape')$('#productDialog').hidden=true});$('#mobileMenu').addEventListener('click',()=>document.querySelector('.nav nav').classList.toggle('mobile-open'));
async function init(){if(!db){$('#productGrid').innerHTML='<div class="loading">Catalogue configuration is missing. Please contact Northern CS.</div>';return}try{const [c,p]=await Promise.all([db.from('categories').select('id,name,description,image_url,sort_order').eq('is_active',true).order('sort_order'),db.from('products').select('id,name,description,subcategory,image_url,category_id,is_published').eq('is_published',true).order('name')]);if(c.error)throw c.error;if(p.error)throw p.error;cats=c.data||[];products=p.data||[];render()}catch(e){$('#productGrid').innerHTML=`<div class="loading">Could not load catalogue: ${esc(e.message)}</div>`}}init();
})();