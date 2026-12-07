// FARO Alerta Phishing - content script
// Analiza la pagina actual sin enviar nada a internet y avisa si el riesgo es ALTO o MEDIO.
(function () {
  'use strict';

  function analizar() {
    var h = location.hostname;
    var s = 0;
    var razones = [];
    function suma(p, t) { s += p; razones.push(t); }

    if (/^\d{1,3}(\.\d{1,3}){3}$/.test(h)) suma(3, 'La direccion usa una IP en lugar de un nombre de dominio.');
    if (/xn--/.test(h)) suma(3, 'Usa caracteres que imitan letras (punycode xn--).');
    if (location.href.indexOf('@') >= 0) suma(2, 'Signo @ en la URL: puede ocultar el destino real.');
    var partes = h.split('.');
    if (partes.length > 4) suma(1, 'Muchos niveles de subdominio.');
    if (h.split('-').length > 3) suma(1, 'Varios guiones en el dominio.');
    if (/(login|signin|verify|secure|account|update|bank|banco|paypal|appleid|microsoft|support|urgent|urgente|cuenta)/i.test(h)) suma(2, 'Palabra tipo gancho: login, banco, secure, paypal...');
    if (['bit.ly', 'tinyurl.com', 't.co', 'goo.gl', 'cutt.ly', 'is.gd', 'ow.ly', 'rb.gy', 't.ly'].indexOf(h) >= 0) suma(2, 'Es un acortador de URL: no se ve el destino real.');
    if (location.protocol !== 'https:') suma(2, 'La pagina no usa HTTPS: la conexion viaja sin cifrar.');
    if (document.querySelectorAll('input[type=password]').length > 0 && s > 0) suma(2, 'Hay campos de contrasena junto a senales de riesgo.');

    var nivel = s >= 4 ? 'ALTO' : (s >= 2 ? 'MEDIO' : 'BAJO');
    return { nivel: nivel, puntos: s, razones: razones, host: h, https: location.protocol === 'https:' };
  }

  var resultado = analizar();

  try {
    chrome.runtime.sendMessage({ type: 'SCORE', nivel: resultado.nivel, puntos: resultado.puntos, host: resultado.host });
  } catch (e) { /* service worker ausente en prueba local: no afecta el banner */ }

  chrome.runtime.onMessage.addListener(function (msg, sender, sendResponse) {
    if (msg && msg.type === 'ASK') {
      sendResponse({
        nivel: resultado.nivel,
        puntos: resultado.puntos,
        razones: resultado.razones,
        host: resultado.host,
        https: resultado.https
      });
    }
    return true;
  });

  function banner() {
    if (document.getElementById('faro-alerta-banner')) return;
    var colores = {
      ALTO: '#b3261e',
      MEDIO: '#9a6a00'
    };
    var c = colores[resultado.nivel];
    if (!c) return;

    var box = document.createElement('div');
    box.id = 'faro-alerta-banner';
    box.style.cssText = 'position:fixed;z-index:2147483647;top:14px;right:14px;max-width:370px;background:' + c +
      ';color:#fff;font:14px/1.45 system-ui,"Segoe UI",sans-serif;padding:14px 16px;border-radius:12px;' +
      'box-shadow:0 12px 34px rgba(0,0,0,.5);border:1px solid rgba(255,255,255,.25)';

    var titulo = document.createElement('div');
    titulo.style.fontWeight = '700';
    titulo.style.marginBottom = '6px';
    titulo.textContent = 'FARO - Riesgo ' + resultado.nivel + ' (' + resultado.puntos + ' puntos)';

    var host = document.createElement('div');
    host.style.fontSize = '13px';
    host.style.opacity = '.92';
    host.style.wordBreak = 'break-all';
    host.textContent = resultado.host;

    var lista = document.createElement('ul');
    lista.style.margin = '8px 0 0 18px';
    lista.style.padding = '0';
    resultado.razones.forEach(function (r) {
      var li = document.createElement('li');
      li.style.marginBottom = '3px';
      li.textContent = r;
      lista.appendChild(li);
    });

    var nota = document.createElement('div');
    nota.style.marginTop = '9px';
    nota.style.fontSize = '12.5px';
    nota.style.opacity = '.9';
    nota.textContent = resultado.nivel === 'ALTO'
      ? 'No ingreses contrasenas ni datos bancarios. Cerra la pestana y escribi el sitio oficial manualmente.'
      : 'Verifica el dominio real y el candado del navegador antes de escribir contrasenas.';

    var cerrar = document.createElement('button');
    cerrar.textContent = 'Cerrar aviso';
    cerrar.style.cssText = 'margin-top:10px;background:transparent;color:#fff;border:1px solid rgba(255,255,255,.6);border-radius:8px;padding:5px 10px;cursor:pointer;font:12px system-ui,sans-serif';
    cerrar.addEventListener('click', function () { box.remove(); });

    box.append(titulo, host, lista, nota, cerrar);
    document.body.appendChild(box);
  }

  if (document.body) {
    banner();
  } else {
    document.addEventListener('DOMContentLoaded', banner, { once: true });
  }
})();
