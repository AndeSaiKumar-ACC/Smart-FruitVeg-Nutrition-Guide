const statusEl = document.getElementById('status');
const gridEl = document.getElementById('foodGrid');
const searchInput = document.getElementById('searchInput');
const searchButton = document.getElementById('searchButton');

const DEFAULT_API_BASE = 'https://smart-fruitveg-nutrition-guide.onrender.com';

function getApiBase() {
  const params = new URLSearchParams(window.location.search);
  if (params.get('api')) return params.get('api');

  const hostname = window.location.hostname;
  const protocol = window.location.protocol;

  if (window.__API_BASE__) {
    return window.__API_BASE__;
  }

  if (hostname.includes('.app.github.dev')) {
    if (hostname.includes('-8002.')) {
      return `${protocol}//${hostname}`;
    }
    if (hostname.includes('-8001.')) {
      return `${protocol}//${hostname.replace('-8001.', '-8002.')}`;
    }
    if (hostname.includes('-8000.')) {
      return `${protocol}//${hostname.replace('-8000.', '-8002.')}`;
    }
  }

  return DEFAULT_API_BASE;
}

async function loadFoods(query = '') {
  statusEl.textContent = 'Loading foods…';
  try {
    const url = query ? `${getApiBase()}/foods/search?query=${encodeURIComponent(query)}` : `${getApiBase()}/foods`;
    const response = await fetch(url);
    if (!response.ok) throw new Error('Unable to load foods');
    const foods = await response.json();
    renderFoods(foods);
    statusEl.textContent = foods.length ? `Showing ${foods.length} food items` : 'No foods found';
  } catch (error) {
    statusEl.textContent = 'Could not connect to the nutrition API.';
    gridEl.innerHTML = '<p>Check that the backend is available and try again.</p>';
  }
}

function renderFoods(foods) {
  if (!foods.length) {
    gridEl.innerHTML = '<p>No foods match this search.</p>';
    return;
  }

  gridEl.innerHTML = foods.map((food) => `
    <article class="card">
      <img src="${food.image || ''}" alt="${food.name}" />
      <div class="card-content">
        <h3>${food.name}</h3>
        <p><strong>${food.scientificName}</strong></p>
        <p>${food.category} • ${food.season}</p>
        <p>${food.description}</p>
        <span class="badge">${food.calories} kcal</span>
      </div>
    </article>
  `).join('');
}

searchButton.addEventListener('click', () => loadFoods(searchInput.value));
searchInput.addEventListener('keydown', (event) => {
  if (event.key === 'Enter') loadFoods(searchInput.value);
});

loadFoods();
