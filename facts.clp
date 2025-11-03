;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; HECHOS 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deffacts productos-inventario
   ;; Smartphones
   (smartphone (marca apple) (modelo iphone16) (color rojo) (precio 27000) (stock 100))
   (smartphone (marca apple) (modelo iphone15) (color negro) (precio 23000) (stock 50))
   (smartphone (marca samsung) (modelo note21) (color azul) (precio 25000) (stock 75))
   
   ;; Computadoras
   (computer (marca apple) (modelo macbookair) (color gris) (precio 35000) (stock 30))
   (computer (marca apple) (modelo macbookpro) (color gris) (precio 47000) (stock 20))
   
   ;; Accesorios
   (accesorio (tipo funda-premium) (modelo-compatible iphone16) (precio 600) (stock 200))
   (accesorio (tipo mica-premium) (modelo-compatible iphone16) (precio 200) (stock 150))
   (accesorio (tipo cargador) (modelo-compatible universal) (precio 700) (stock 100))
   (accesorio (tipo audifonos) (modelo-compatible airpods-pro) (precio 5000) (stock 80)))

(deffacts clientes
   (cliente (nombre juan) (tipo vip))
   (cliente (nombre maria) (tipo estudiante))
   (cliente (nombre carlos) (tipo vip))
   (cliente (nombre ana) (tipo estudiante)))

(deffacts tarjetas
   (tarjetacred (banco banamex) (grupo oro) (exp-date 12-12-26))
   (tarjetacred (banco liverpool) (grupo visa) (exp-date 01-01-26))
   (tarjetacred (banco santander) (grupo mastercard) (exp-date 10-08-25))
   (tarjetacred (banco bbva) (grupo visa) (exp-date 11-11-25)))

(deffacts vales
   (vale (descripcion "100 pesos por cada 1000 de compra") (valor 100)))

(deffacts ordenes
   ;; ORDEN 1: Mayorista VIP + iPhone16 + Banamex (Tarjeta de Crédito)
   ;; Prueba: oferta-banamex-iphone16, cliente-mayorista, beneficios-vip, 
   ;;         recomendar-accesorios-iphone16, seguro-premium-apple, financiamiento-especializado
   
   (orden (id 1) (cliente carlos) (marca-smartphone apple) (modelo-smartphone iphone16) (qty 12) (pago credito) (banco-tarjeta banamex) (se-compro-con banamex))
   
   ;; ORDEN 2: Combo Apple completo + Pago en efectivo en tienda BBVA
   ;; Prueba: combo-apple-premium, descuento-contado, oferta-accesorios-apple,
   ;;         recomendar-ecosistema-apple, combo-accesorios-premium
   
   (orden (id 2) (cliente juan) (marca-smartphone apple) (modelo-smartphone iphone16) (marca-computer apple) (modelo-computer macbookair) (qty 4) (pago contado) (banco-tarjeta none) (se-compro-con efectivo))
   
   ;; ORDEN 3: Estudiante + APPLE + Liverpool (Tarjeta Liverpool)
   ;; Prueba: cliente-menudista, promocion-estudiantes, descuento-accesorios-smartphone,
   ;;         recomendar-accesorios-iphone16
   
   (orden (id 3) (cliente ana) (marca-smartphone apple) (modelo-smartphone iphone16) (qty 2) (pago credito) (banco-tarjeta liverpool) (se-compro-con liverpool))
   
   ;; ORDEN 4: Samsung + Liverpool (Tarjeta Liverpool)  
   ;; Prueba: oferta-liverpool-note21, recomendar-samsung,
   ;;         actualizar-stock-smartphone, resumen-orden, fin-procesamiento
   
   (orden (id 4) (cliente maria) (marca-smartphone samsung) (modelo-smartphone note21) (qty 1) (pago credito) (banco-tarjeta liverpool) (se-compro-con liverpool)))