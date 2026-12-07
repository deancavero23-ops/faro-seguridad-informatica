// FARO Alerta Phishing - popup
function render(r) {
  var badge = document.getElementById('nivel');
  badge.textContent = r.nivel === 'ALTO' ? 'ALTO RIESGO' : (r.nivel === 'MEDIO' ? 'RIESGO MEDIO' : 'SIN RIESGO FUERTE');
  badge.className = 'badge ' + r.nivel;
  document.getElementById('puntos').textContent = r.puntos + ' puntos';
  document.getElementById('host').textContent = r.host || '-';
  var box = document.getElementById('razones');
  box.innerHTML = '';
  if (r.nivel === 'BAJO') {
    var ok = document.createElement('div');
    ok.className = 'okmsg';
    ok.textContent = 'Sin senales fuertes de suplantacion. Aun asi, verificá quien envio el enlace y nunca cumplas urgencias por correo.';
    box.appendChild(ok);
    return;
  }
  var ul = document.createElement('ul');
  r.razones.forEach(function (x) {
    var li = document.createElement('li');
    li.textContent = x;
    ul.appendChild(li);
  });
  box.appendChild(ul);
  if (r.nivel === 'ALTO') {
    var adv = document.createElement('div');
    adv.className = 'okmsg';
    adv.style.background = 'rgba(179,38,30,.14)';
    adv.style.borderColor = '#b3261e';
    adv.style.color = '#ff9a93';
    adv.style.marginTop = '10px';
    adv.textContent = 'No ingreses contrasenas ni datos. Cerra la pestana y escribi el dominio oficial manualmente.';
    box.appendChild(adv);
  }
}

function fallback() {
  document.getElementById('fallback').hidden = false;
  document.getElementById('host').textContent = '-';
}

chrome.tabs.query({ active: true, currentTab: true }, function (tabs) {
  var tab = tabs && tabs[0];
  if (!tab) { fallback(); return; }
  document.getElementById('host').textContent = tab.url ? tab.url.replace(/^https?:\/\//, '').split('/')[0] : tab.title || '-';
  try {
    chrome.tabs.sendMessage(tab.id, { type: 'ASK' }, function (r) {
      if (chrome.runtime.lastError || !r) { fallback(); return; }
      render(r);
    });
  } catch (e) { fallback(); }
});
