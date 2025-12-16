import express from 'express';
import fs from 'fs';
import path from 'path';
import slideshow from './slideshow.js';
import weather from './weather.js';

const app = express();
const PORT = 3000;

app.use(express.json());
app.use(express.static('../public'));

/* ───── IMAGES ───── */
app.get('/api/images', (req, res) => {
  const imgDir = '../public/images';
  const files = fs.readdirSync(imgDir)
    .filter(f => f.match(/\.(jpg|jpeg|png)$/));

  res.json(files.map(f => ({
    original: `/images/${f}`,
    thumb: `/images/thumbs/${f}`
  })));
});

/* ───── SLIDESHOW STATE ───── */
app.get('/api/slideshow', (req,res) =>
  res.json(slideshow.state)
);

app.post('/api/slideshow', (req,res)=>{
  slideshow.handle(req.body.action);
  res.json({ ok:true });
});

/* ───── CONFIG ───── */
app.get('/api/config', (req,res)=>{
  res.json(JSON.parse(
    fs.readFileSync('./config.json')
  ));
});

/* ───── WEATHER ───── */
app.get('/api/weather', async (req,res)=>{
  res.json(await weather());
});

app.listen(PORT, ()=>{
  console.log(`InfoMagic2 running on http://localhost:${PORT}`);
});
