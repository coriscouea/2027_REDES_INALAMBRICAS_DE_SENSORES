// =========================================================================
// Firmware: Mote Sensor y Repetidor Multisalto (S6 -> S4)
// Escenario: Escenario B - IEEE 802.15.4 Sub-GHz @ 915 MHz (Canal 1 + Atenuacion Follaje)
// Rutina:   Duty Cycling 20% (1000 ms activo / 4000 ms sleep)
// =========================================================================
set next 4
set espera 1000
atget id id
set k 0
set ruido 0

// Desfase inicial escalonado para evitar colisiones de arranque
delay $espera

loop
  // --- FASE 1: ACTIVACION, SENSADO Y TRANSMISION (TX) ---
  mark 1
  if($k<10)
    // Lectura analogica nativa en CupCarbon (equivalente funcional a atread)
    areadsensor raw
    // Simulacion de humedad relativa/suelo en Pastaza (85% - 98%)
    randb hum 85 98
    data p 100 $id $k $hum
    send $p $next
    print "H:" $hum "%"
    inc k
  end

  // --- FASE 2: VENTANA DE ESCUCHA ACTIVA / RELAY (4 x 250 ms = 1000 ms) ---
  // Ranura 1
  wait 250
  set m 0
  read m
  set tipo 0
  set origen 0
  set sec 0
  set hum 0
  rdata $m tipo origen sec hum
  if($tipo==100)
    send $m $next
  end
  if($tipo==999)
    inc ruido
    print "INT:" $ruido
  end

  // Ranura 2
  wait 250
  set m 0
  read m
  set tipo 0
  set origen 0
  set sec 0
  set hum 0
  rdata $m tipo origen sec hum
  if($tipo==100)
    send $m $next
  end
  if($tipo==999)
    inc ruido
    print "INT:" $ruido
  end

  // Ranura 3
  wait 250
  set m 0
  read m
  set tipo 0
  set origen 0
  set sec 0
  set hum 0
  rdata $m tipo origen sec hum
  if($tipo==100)
    send $m $next
  end
  if($tipo==999)
    inc ruido
    print "INT:" $ruido
  end

  // Ranura 4
  wait 250
  set m 0
  read m
  set tipo 0
  set origen 0
  set sec 0
  set hum 0
  rdata $m tipo origen sec hum
  if($tipo==100)
    send $m $next
  end
  if($tipo==999)
    inc ruido
    print "INT:" $ruido
  end

  // --- FASE 3: SUSPENSION / BAJO CONSUMO (SLEEP - 4000 ms) ---
  mark 0
  delay 4000
