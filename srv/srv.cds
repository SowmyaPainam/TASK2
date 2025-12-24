using { my.db as db } from '../db/schema';

service SalesService {
  @restrict : [
     {
            grant : '*',
            to : 'IsManager'
        },
        {
            grant : ['READ','CREATE'],
            to : 'Employee'
        }
  ]
    @odata.draft.enabled:true
  entity SalesOrders      as projection on db.SalesOrders;
  entity SalesOrderItems  as projection on db.SalesOrderItems;

}
