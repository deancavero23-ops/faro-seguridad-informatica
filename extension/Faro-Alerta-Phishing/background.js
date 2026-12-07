// FARO Alerta Phishing - service worker
// Recibe el puntaje del content script y pinta el badge del icono.
chrome.runtime.onMessage.addListener(function (msg, sender) {
  if (!msg || msg.type !== 'SCORE' || !sender.tab) return;
  var color, text;
  if (msg.level === 'ALTO') { color = '#b3261e'; text = 'ALTO'; }
  else if (msg.level === 'MEDIO') { color = '#9a6a00'; text = 'MED'; }
  else { color = '#1f7a4d'; text = 'OK'; }
  chrome.action.setBadgeBackgroundColor({ tabId: sender.tab.id, color: color });
  chrome.action.setBadgeText({ tabId: sender.tab.id, text: text });
});
