using { my.purchase as purchase } from '../db/schema';

service PurchaseService {
entity PurchasingDocuments as projection on purchase.EKKO;
entity PurchasingItems as projection on purchase.EKPO;

}