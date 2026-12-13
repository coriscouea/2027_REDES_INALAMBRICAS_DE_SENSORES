// =========================================================================
// Firmware: Punto de Acceso Wi-Fi Empresarial (IEEE 802.11b - 2.4 GHz)
// Nodo:     AP Wi-Fi #10 (Trafico ERP continuo en Canal 1 / 2412 MHz)
// Funcion:  Emite rafagas interferentes co-canal (tipo 999) cada 300 ms
// =========================================================================
loop
  mark 1
  data r 999 10 0 0
  send $r
  delay 550
  mark 0
  delay 50
