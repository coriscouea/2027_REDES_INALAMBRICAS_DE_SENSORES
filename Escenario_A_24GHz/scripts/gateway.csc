// =========================================================================
// Firmware: Gateway Central TIC (basestation_1 - ID 1)
// Proyecto: Smart Farming Pastaza - IEEE 802.15.4 (CupCarbon Klaines 8.3)
// Funcion:  Recepcion de telemetria multisalto (80 paquetes esperados),
//           conteo de PDR y deteccion de interferencia co-canal Wi-Fi
// =========================================================================
set rx 0
set ruido 0

loop
  wait
  set m 0
  read m
  set tipo 0
  set origen 0
  set sec 0
  set hum 0
  rdata $m tipo origen sec hum

  if($tipo==100)
    inc rx
    mark 1
    delay 50
    mark 0
  end

  if($tipo==999)
    inc ruido
  end

  print "RX:" $rx "/80|R:" $ruido
