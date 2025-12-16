export default async function(){
  const url =
    'https://api.open-meteo.com/v1/forecast?' +
    'latitude=63.29&longitude=18.71&' +
    'daily=temperature_2m_max,temperature_2m_min,windspeed_10m_max&' +
    'timezone=Europe%2FStockholm';

  const res = await fetch(url);
  const data = await res.json();

  return data.daily.time.map((date, i) => ({
    date,
    min: data.daily.temperature_2m_min[i],
    max: data.daily.temperature_2m_max[i],
    wind: data.daily.windspeed_10m_max[i]
  })).slice(0, 5);
}
