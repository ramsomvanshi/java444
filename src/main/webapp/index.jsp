<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Tractor World</title>

<style>
body{
    margin:0;
    font-family: Arial, Helvetica, sans-serif;
    background:#f2f4f7;
}
header{
    background:linear-gradient(to right,#0f2027,#203a43,#2c5364);
    color:white;
    padding:20px;
    text-align:center;
    font-size:30px;
    font-weight:bold;
}
.container{
    display:flex;
}
.companies{
    width:26%;
    background:#1f2a36;
    min-height:100vh;
    padding:20px;
    color:white;
}
.companies h2{
    text-align:center;
}
.company{
    background:#2e3d4f;
    margin:10px 0;
    padding:12px;
    text-align:center;
    border-radius:6px;
    cursor:pointer;
    transition:0.3s;
}
.company:hover{
    background:#1abc9c;
}
.content{
    width:74%;
    padding:20px;
}
.tractor-card{
    background:white;
    display:flex;
    margin-bottom:20px;
    border-radius:10px;
    overflow:hidden;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}
.tractor-card img{
    width:260px;
    height:180px;
    object-fit:cover;
}
.tractor-info{
    padding:15px;
}
.tractor-info h3{
    margin:0;
    color:#2c3e50;
}
.tractor-info p{
    margin:6px 0;
}
.tractor-info a{
    display:inline-block;
    margin-top:8px;
    background:#27ae60;
    color:white;
    padding:7px 14px;
    text-decoration:none;
    border-radius:5px;
}
footer{
    background:#1f2a36;
    color:white;
    text-align:center;
    padding:10px;
}
</style>
</head>

<body>

<header>🚜 Tractor World – India’s Tractor Guide</header>

<div class="container">
<div class="companies">
<h2>Companies</h2>

<div class="company" onclick="show('swaraj')">Swaraj</div>
<div class="company" onclick="show('newholland')">New Holland</div>
<div class="company" onclick="show('farmtrac')">Farmtrac</div>
<div class="company" onclick="show('powertrac')">Powertrac</div>
<div class="company" onclick="show('indofarm')">Indo Farm</div>
<div class="company" onclick="show('standard')">Standard Tractor</div>

</div>

<div class="content" id="content">
<h2>Select a company to view tractor models 🚜</h2>
</div>
</div>

<footer>© 2026 Tractor World | Made for Farmers</footer>

<script>
const data = {

swaraj:[
{
name:"Swaraj 855 FE",
hp:"52 HP",
engine:"3 Cylinder",
price:"₹7.80 – 8.20 Lakh",
use:"Heavy Farming",
img:"https://i.imgur.com/7N9Yp8H.jpg",
link:"https://www.swarajtractors.com"
},
{
name:"Swaraj 744 FE",
hp:"48 HP",
engine:"3 Cylinder",
price:"₹6.90 – 7.30 Lakh",
use:"Medium Farming",
img:"https://i.imgur.com/fQeG4N5.jpg",
link:"https://www.swarajtractors.com"
}
],

newholland:[
{
name:"New Holland 3630 TX Plus",
hp:"55 HP",
engine:"3 Cylinder",
price:"₹8.30 – 8.80 Lakh",
use:"Commercial Farming",
img:"https://i.imgur.com/Yp1pZ8y.jpg",
link:"https://www.newhollandindia.co.in"
}
],

farmtrac:[
{
name:"Farmtrac 60 PowerMaxx",
hp:"55 HP",
engine:"3 Cylinder",
price:"₹8.40 – 8.90 Lakh",
use:"Heavy Duty",
img:"https://i.imgur.com/3kT9TnA.jpg",
link:"https://www.farmtrac.com"
}
],

powertrac:[
{
name:"Powertrac Euro 50",
hp:"50 HP",
engine:"3 Cylinder",
price:"₹7.50 – 7.90 Lakh",
use:"Multi-purpose",
img:"https://i.imgur.com/bv8Y6XG.jpg",
link:"https://www.powertrac.in"
}
],

indofarm:[
{
name:"Indo Farm 4195 DI",
hp:"95 HP",
engine:"4 Cylinder",
price:"₹13.50 – 14.00 Lakh",
use:"Heavy Agriculture",
img:"https://i.imgur.com/dfK8zGi.jpg",
link:"https://www.indofarm.in"
}
],

standard:[
{
name:"Standard DI 450",
hp:"45 HP",
engine:"3 Cylinder",
price:"₹6.00 – 6.40 Lakh",
use:"General Farming",
img:"https://i.imgur.com/8oGmZzH.jpg",
link:"https://www.standardtractor.com"
}
]

};

function show(company){
let area=document.getElementById("content");
area.innerHTML="";
data[company].forEach(t=>{
area.innerHTML+=`
<div class="tractor-card">
<img src="${t.img}">
<div class="tractor-info">
<h3>${t.name}</h3>
<p><b>HP:</b> ${t.hp}</p>
<p><b>Engine:</b> ${t.engine}</p>
<p><b>Usage:</b> ${t.use}</p>
<p><b>Price:</b> ${t.price}</p>
<a href="${t.link}" target="_blank">Official Website</a>
</div>
</div>`;
});
}
</script>

</body>
</html>
s