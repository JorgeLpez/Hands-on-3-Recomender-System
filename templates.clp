;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; TEMPLATES 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deftemplate smartphone
   (slot marca)
   (slot modelo)
   (slot color)
   (slot precio)
   (slot stock))

(deftemplate computer
   (slot marca)
   (slot modelo)
   (slot color)
   (slot precio)
   (slot stock))

(deftemplate accesorio
   (slot tipo)
   (slot modelo-compatible)
   (slot precio)
   (slot stock))

(deftemplate cliente
   (slot nombre)
   (slot tipo))

(deftemplate tarjetacred
   (slot banco)
   (slot grupo)
   (slot exp-date))

(deftemplate vale
   (slot descripcion)
   (slot valor))

(deftemplate orden
   (slot id (default 1))
   (slot cliente (default desconocido))
   (slot marca-smartphone (default none))
   (slot modelo-smartphone (default none)) 
   (slot marca-computer (default none))
   (slot modelo-computer (default none))
   (slot tipo-accesorio (default none))
   (slot banco-tarjeta (default none))
   (slot qty (default 1))
   (slot pago (default credito))
   (slot se-compro-con (default none)))