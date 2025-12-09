using my.flipKart as db from '../db/data-model';

service FlipKartService {
    
    entity Electronics as projection on db.Electronics;
    entity Mobiles as projection on db.Mobiles;
    entity Laptops as projection on db.Laptops;
    entity WashingMachines as projection on db.WashingMachines;

}
