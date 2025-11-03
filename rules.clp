;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; REGLAS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; ========== Ofertas ==========

(defrule oferta-banamex-iphone16
   (orden (id ?id) (modelo-smartphone iphone16) (se-compro-con banamex))
   =>
   (printout t crlf "*** ORDEN " ?id ": OFERTA APLICADA: iPhone 16 con Banamex - 24 MESES SIN INTERESES ***" crlf))

(defrule oferta-liverpool-note21
   (orden (id ?id) (modelo-smartphone note21) (se-compro-con liverpool))
   =>
   (printout t crlf "*** ORDEN " ?id ": OFERTA APLICADA: Samsung Note21 con Liverpool VISA - 12 MESES SIN INTERESES ***" crlf))

(defrule combo-apple-premium
   (orden (id ?id) (modelo-smartphone iphone16) (modelo-computer macbookair) (pago contado))
   =>
   (printout t crlf "*** ORDEN " ?id ": OFERTA APLICADA: Combo MacBookAir + iPhone16 - 100 pesos en vales por cada 1000 de compra ***" crlf))

;; ========== Descuentos ==========

(defrule descuento-accesorios-smartphone
   (orden (id ?id) (modelo-smartphone ?modelo))
   (accesorio (modelo-compatible ?modelo))
   (not (descuento-accesorios-aplicado ?id))
   =>
   (assert (descuento-accesorios-aplicado ?id))
   (printout t crlf "*** ORDEN " ?id ": DESCUENTO APLICADO: 15% descuento en accesorios para " ?modelo " ***" crlf))

(defrule descuento-contado
   (orden (id ?id) (pago contado))
   =>
   (printout t crlf "*** ORDEN " ?id ": DESCUENTO APLICADO: 3% adicional por pago de contado ***" crlf))

(defrule oferta-accesorios-apple
   (orden (id ?id) (marca-computer apple))
   =>
   (printout t crlf "*** ORDEN " ?id ": DESCUENTO APLICADO: 10% descuento en accesorios Apple con computadora ***" crlf))

;; ========== Clasificación de clientes ==========

(defrule cliente-mayorista
   (orden (id ?id) (qty ?q&:(> ?q 10)))
   =>
   (printout t crlf "*** ORDEN " ?id ": CLIENTE CLASIFICADO: MAYORISTA (cantidad: " ?q ") ***" crlf)
   (printout t "*** BENEFICIO: Descuento del 15% por volumen aplicado ***" crlf))

(defrule cliente-menudista
   (orden (id ?id) (qty ?q&:(<= ?q 10)))
   =>
   (printout t crlf "*** ORDEN " ?id ": CLIENTE CLASIFICADO: MENUDISTA (cantidad: " ?q ") ***" crlf)
   (printout t "*** BENEFICIO: Ofertas especiales para compras individuales ***" crlf))

(defrule beneficios-vip
   (cliente (nombre ?nombre) (tipo vip))
   (orden (id ?id) (cliente ?nombre))
   =>
   (printout t crlf "*** ORDEN " ?id ": BENEFICIO VIP: Envío gratis y 5% descuento adicional ***" crlf))

;; ========== Recomendaciones ==========

(defrule recomendar-accesorios-iphone16
   (orden (id ?id) (modelo-smartphone iphone16))
   =>
   (printout t crlf "*** ORDEN " ?id ": RECOMENDACION: Para iPhone16 - mica-premium, funda-premium, airpods-pro ***" crlf))

(defrule recomendar-ecosistema-apple
   (orden (id ?id) (marca-smartphone apple) (marca-computer apple))
   =>
   (printout t crlf "*** ORDEN " ?id ": RECOMENDACION: Bundle ecosistema Apple - Descuento adicional en accesorios ***" crlf))

(defrule recomendar-samsung
   (orden (id ?id) (marca-smartphone samsung))
   =>
   (printout t crlf "*** ORDEN " ?id ": RECOMENDACION: Para Samsung - Galaxy Buds, funda oficial, garantía extendida ***" crlf))

;; ========== Alertas ==========

(defrule alerta-stock-bajo
   (smartphone (modelo ?modelo) (stock ?s&:(< ?s 20)))
   (orden (id ?id) (modelo-smartphone ?modelo))
   =>
   (printout t crlf "*** ORDEN " ?id ": ALERTA INVENTARIO: Stock bajo de " ?modelo " (" ?s " unidades) ***" crlf))

;; ========== Ofertas adicionales ==========

(defrule descuento-contado-volumen
   (orden (id ?id) (pago contado) (qty ?q&:(> ?q 3)))
   =>
   (printout t crlf "*** ORDEN " ?id ": DESCUENTO ESPECIAL: Pago contado + volumen - 5% descuento adicional (3+ unidades) ***" crlf))

(defrule santander-cashback
   (orden (id ?id) (se-compro-con santander))
   (smartphone (modelo ?modelo) (precio ?p&:(> ?p 20000)))
   (orden (modelo-smartphone ?modelo))
   =>
   (printout t crlf "*** ORDEN " ?id ": SANTANDER: 2% cashback en productos premium (+$20,000) ***" crlf))

(defrule seguro-premium-apple
   (orden (id ?id) (marca-smartphone apple) (qty ?q&:(<= ?q 2)))
   =>
   (printout t crlf "*** ORDEN " ?id ": SEGURO APPLE: Cobertura total 12 meses - $500 por dispositivo ***" crlf))

(defrule combo-accesorios-premium
   (orden (id ?id) (modelo-smartphone ?modelo) (qty ?q&:(> ?q 1)))
   (accesorio (modelo-compatible ?modelo))
   (not (combo-premium-aplicado ?id))
   =>
   (assert (combo-premium-aplicado ?id))
   (printout t crlf "*** ORDEN " ?id ": COMBO PREMIUM: Paquete accesorios " ?modelo " - 30% descuento por volumen ***" crlf))

(defrule promocion-estudiantes
   (cliente (nombre ?nombre) (tipo estudiante))
   (orden (id ?id) (cliente ?nombre) (marca-smartphone apple))
   =>
   (printout t crlf "*** ORDEN " ?id ": PROMOCION ESTUDIANTE: 12% descuento en productos Apple + mochila gratis ***" crlf))

(defrule financiamiento-especializado
   (orden (id ?id) (pago credito) (modelo-smartphone ?m&iphone16|note21) (qty ?q&:(> ?q 2)))
   =>
   (printout t crlf "*** ORDEN " ?id ": FINANCIAMIENTO ESPECIAL: " ?m " - 24 meses sin intereses para volumen ***" crlf))

;; ========== Gestión de inventario ==========

(defrule actualizar-stock-smartphone
   ?orden <- (orden (id ?id) (modelo-smartphone ?modelo) (qty ?cantidad))
   ?stock <- (smartphone (modelo ?modelo) (stock ?actual))
   (not (inventario-actualizado ?orden))
   =>
   (bind ?nuevo-stock (- ?actual ?cantidad))
   (modify ?stock (stock ?nuevo-stock))
   (assert (inventario-actualizado ?orden))
   (printout t crlf "*** ORDEN " ?id ": INVENTARIO ACTUALIZADO: " ?modelo " - Stock anterior: " ?actual " - Stock nuevo: " ?nuevo-stock " - Vendido: " ?cantidad " ***" crlf))

(defrule actualizar-stock-computer
   ?orden <- (orden (id ?id) (modelo-computer ?modelo) (qty ?cantidad))
   ?stock <- (computer (modelo ?modelo) (stock ?actual))
   (not (inventario-actualizado ?orden))
   =>
   (bind ?nuevo-stock (- ?actual ?cantidad))
   (modify ?stock (stock ?nuevo-stock))
   (assert (inventario-actualizado ?orden))
   (printout t crlf "*** ORDEN " ?id ": INVENTARIO ACTUALIZADO: " ?modelo " - Stock anterior: " ?actual " - Stock nuevo: " ?nuevo-stock " - Vendido: " ?cantidad " ***" crlf))

;; ========== Resumen de orden y fin ==========

(defrule resumen-orden
   ?orden <- (orden (id ?id) (modelo-smartphone ?sm) (qty ?q) (pago ?pago) (cliente ?cliente))
   =>
   (printout t crlf "========== RESUMEN DE ORDEN " ?id " ==========" crlf)
   (printout t "Producto: " ?sm crlf)
   (printout t "Cantidad: " ?q crlf) 
   (printout t "Cliente: " ?cliente crlf)
   (printout t "Metodo de pago: " ?pago crlf)
   (printout t "======================================" crlf))

(defrule fin-procesamiento
   =>
   (printout t crlf "*** FIN DE EVALUACION ***" crlf)
   (printout t "*** INVENTARIO ACTUALIZADO ***" crlf))