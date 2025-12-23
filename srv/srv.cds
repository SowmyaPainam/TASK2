using { my.db as db } from '../db/schema';

service SalesService {
    @odata.draft.enabled:true
  entity SalesOrders      as projection on db.SalesOrders;
  entity SalesOrderItems  as projection on db.SalesOrderItems;

}
