namespace my.flipKart;

using { cuid, managed } from '@sap/cds/common';

entity Electronics : cuid, managed {
  name        : String(100);
  description : String(200);

  mobiles     : Composition of many Mobiles
                  on mobiles.electronics = $self;

  laptops     : Composition of many Laptops
                  on laptops.electronics = $self;

  washingMachines : Composition of many WashingMachines
                      on washingMachines.electronics = $self;
}

entity Mobiles : cuid, managed {
  name   : String(200);
  brand  : String(200);
  price  : Decimal(15,2);

  electronics : Association to Electronics;  // foreign key relationship
}

entity Laptops : cuid, managed {
  name        : String(200);
  model       : String(20);
  ram         : Integer;

  electronics : Association to Electronics;  // foreign key
}

entity WashingMachines : cuid, managed {
  name        : String(200);
  model       : String(20);
  warranty    : Integer;

  electronics : Association to Electronics;  // foreign key
}
