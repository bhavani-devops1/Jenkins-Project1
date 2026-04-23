<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NexusShop Premium UI</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Poppins:wght@600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
:root{
--bg:#ffffff;
--primary:#0a2540;
--accent:linear-gradient(135deg,#00d4ff,#007cf0);
--card:#ffffff;
--surface:#f1f5f9;
}

body.dark{
--bg:#0f172a;
--primary:#f1f5f9;
--card:#1e293b;
--surface:#334155;
}

body{
margin:0;
font-family:Inter;
background:var(--bg);
color:var(--primary);
transition:.3s;
}

header{
position:sticky;
top:0;
display:flex;
justify-content:space-between;
padding:15px 30px;
backdrop-filter:blur(12px);
background:rgba(255,255,255,0.7);
}

.brand{font-family:Poppins;font-size:22px;}

.btn{
padding:10px 18px;
border-radius:25px;
border:none;
cursor:pointer;
}

.btn-primary{
background:var(--accent);
color:#fff;
}

.hero{
text-align:center;
padding:80px 20px;
background:linear-gradient(rgba(0,0,0,.5),rgba(0,0,0,.5)),url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a');
color:white;
}

.hero h1{
font-size:48px;
background:linear-gradient(to right,#fff,#00d4ff);
-webkit-background-clip:text;
-webkit-text-fill-color:transparent;
}

.grid{
display:grid;
gap:20px;
padding:40px;
grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
}

.product{
background:rgba(255,255,255,0.8);
border-radius:12px;
overflow:hidden;
backdrop-filter:blur(10px);
transition:.3s;
}

.product:hover{
transform:translateY(-8px) scale(1.02);
}

.product img{
width:100%;
height:180px;
object-fit:cover;
transition:.4s;
}

.product:hover img{
transform:scale(1.1);
}

.product-body{padding:10px;}

.add-btn{
width:100%;
background:#0a2540;
color:white;
padding:10px;
border:none;
border-radius:8px;
cursor:pointer;
}

.add-btn:hover{
background:#00d4ff;
}

.hidden{opacity:0;transform:translateY(30px);transition:.6s}
.show{opacity:1;transform:translateY(0)}

</style>
</head>

<body>

<header>
<div class="brand">NexusShop</div>
<button id="themeToggle">🌙</button>
</header>

<section class="hero">
<h1>Premium Shopping Experience</h1>
<p>Modern UI with animations & effects</p>
<button class="btn btn-primary">Shop Now</button>
</section>

<section class="grid" id="products"></section>

<script>
const PRODUCTS=[
{title:"iPhone 14",price:999,img:"https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb"},
{title:"MacBook",price:1999,img:"https://images.unsplash.com/photo-1593642632823"},
{title:"Headphones",price:299,img:"https://images.unsplash.com/photo-1600185365483"}
];

const container=document.getElementById("products");

PRODUCTS.forEach(p=>{
let el=document.createElement("div");
el.className="product hidden";
el.innerHTML=`
<img src="${p.img}">
<div class="product-body">
<h4>${p.title}</h4>
<p>$${p.price}</p>
<button class="add-btn">Add to Cart</button>
</div>`;
container.appendChild(el);
});

// scroll animation
const obs=new IntersectionObserver(entries=>{
entries.forEach(e=>{
if(e.isIntersecting)e.target.classList.add("show");
});
});

document.querySelectorAll(".product").forEach(el=>obs.observe(el));

// dark mode
document.getElementById("themeToggle").onclick=()=>{
document.body.classList.toggle("dark");
};
</script>

</body>
</html>
