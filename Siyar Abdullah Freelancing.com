<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Siyar Abdullah | Freelancing Services</title>

<style>
*{
  margin:0;
  padding:0;
  box-sizing:border-box;
  font-family:Poppins, sans-serif;
}

body{
  background:#0f172a;
  color:white;
}

/* HERO */
.hero{
  min-height:100vh;
  background:linear-gradient(135deg,#7c3aed,#2563eb,#06b6d4);
  display:flex;
  align-items:center;
  justify-content:center;
  text-align:center;
  padding:40px;
}

.hero h1{
  font-size:3rem;
  font-weight:700;
}

.hero span{
  color:#22c55e;
}

.hero p{
  margin:20px auto;
  max-width:600px;
  font-size:1.1rem;
}

.hero .buttons{
  margin-top:30px;
}

.btn{
  padding:15px 30px;
  border:none;
  border-radius:50px;
  font-size:1rem;
  cursor:pointer;
  margin:10px;
}

.btn-whatsapp{
  background:#25D366;
  color:black;
}

.btn-contact{
  background:white;
  color:black;
}

/* STEPS */
.steps{
  background:#020617;
  padding:80px 20px;
}

.steps h2{
  text-align:center;
  font-size:2.5rem;
  margin-bottom:50px;
}

.step-box{
  display:grid;
  grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
  gap:30px;
  max-width:1200px;
  margin:auto;
}

.step{
  background:linear-gradient(135deg,#1e293b,#020617);
  padding:30px;
  border-radius:20px;
  text-align:center;
  transition:0.3s;
}

.step:hover{
  transform:translateY(-10px);
  background:linear-gradient(135deg,#2563eb,#7c3aed);
}

.step h3{
  font-size:1.5rem;
  margin-bottom:10px;
}

/* SERVICES */
.services{
  padding:80px 20px;
  background:#020617;
}

.services h2{
  text-align:center;
  font-size:2.5rem;
  margin-bottom:50px;
}

.service-grid{
  display:grid;
  grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
  gap:25px;
  max-width:1200px;
  margin:auto;
}

.service{
  background:#0f172a;
  padding:25px;
  border-radius:15px;
  border:2px solid transparent;
  transition:0.3s;
}

.service:hover{
  border-color:#22c55e;
}

/* CONTACT */
.contact{
  padding:80px 20px;
  background:linear-gradient(135deg,#2563eb,#7c3aed);
}

.contact h2{
  text-align:center;
  font-size:2.5rem;
  margin-bottom:40px;
}

form{
  max-width:600px;
  margin:auto;
  background:white;
  padding:30px;
  border-radius:20px;
}

form input, form textarea{
  width:100%;
  padding:12px;
  margin-bottom:15px;
  border-radius:10px;
  border:1px solid #ccc;
}

form button{
  width:100%;
  padding:15px;
  background:#22c55e;
  border:none;
  font-size:1rem;
  border-radius:50px;
  cursor:pointer;
}

/* FLOATING WHATSAPP */
.whatsapp-float{
  position:fixed;
  bottom:20px;
  right:20px;
  background:#25D366;
  color:black;
  padding:15px 20px;
  border-radius:50px;
  font-weight:600;
  text-decoration:none;
  box-shadow:0 10px 30px rgba(0,0,0,0.3);
}

footer{
  background:#020617;
  text-align:center;
  padding:20px;
}
</style>
</head>

<body>

<!-- HERO -->
<section class="hero">
  <div>
    <h1> <span>Siyar Abdullah</span></h1>
    <p>I help clients worldwide with Web Development, Data Entry, MS Office, Excel, Content Writing & SEO.</p>
    <div class="buttons">
      <a href="https://wa.me/923099743820" class="btn btn-whatsapp">WhatsApp Me</a>
      <button class="btn btn-contact" onclick="document.getElementById('contact').scrollIntoView({behavior:'smooth'})">
        Start Project
      </button>
    </div>
  </div>
</section>

<!-- STEPS -->
<section class="steps">
  <h2>How We Work</h2>
  <div class="step-box">
    <div class="step">
      <h3>Step 1</h3>
      <p>Contact me on WhatsApp or form</p>
    </div>
    <div class="step">
      <h3>Step 2</h3>
      <p>Discuss project details & budget</p>
    </div>
    <div class="step">
      <h3>Step 3</h3>
      <p>I start working professionally</p>
    </div>
    <div class="step">
      <h3>Step 4</h3>
      <p>Delivery & long-term support</p>
    </div>
  </div>
</section>

<!-- SERVICES -->
<section class="services">
  <h2>Services I Offer</h2>
  <div class="service-grid">
    <div class="service">Web Development</div>
    <div class="service">Data Entry</div>
    <div class="service">MS Office (Word, Excel, PPT)</div>
    <div class="service">Excel & Spreadsheet Management</div>
    <div class="service">Content Writing</div>
    <div class="service">SEO Optimization</div>
  </div>
</section>

<!-- CONTACT -->
<section class="contact" id="contact">
  <h2>Start Your Project</h2>
  <form onsubmit="event.preventDefault(); alert('Message sent! I will contact you shortly.')">
    <input type="text" placeholder="Your Name" required>
    <input type="email" placeholder="Your Email" required>
    <textarea rows="5" placeholder="Tell me about your project" required></textarea>
    <button type="submit">Submit Project</button>
  </form>
</section>

<a href="https://wa.me/923099743820" class="whatsapp-float">💬 WhatsApp</a>

<footer>
  © 2026 | Siyar Abdullah – Professional Freelancer
</footer>

</body>
</html>
