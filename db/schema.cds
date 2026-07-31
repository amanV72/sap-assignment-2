namespace my.purchase;
entity EKKO {
key ebeln : String(10);
bukrs : String(4);
bstyp : String(1);
bsart : String(4);
aedat : Date;
ernam : String(12);
lifnr : String(10);
ekorg : String(4);
ekgrp : String(3);
waers : String(5);
items : Composition of many EKPO on items.ebeln = $self.ebeln;
}
entity EKPO {
key ebeln : String(10);
key ebelp : String(5);
matnr : String(18);
txz01 : String(40);
menge : Decimal(15, 3);
meins : String(3);
netpr : Decimal(15, 2);
peinh : String(5);
werks : String(4);
lgort : String(4);
}