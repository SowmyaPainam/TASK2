namespace my.db;

using { cuid, managed } from '@sap/cds/common';

entity SalesOrders : cuid, managed {

  @mandatory
  @assert.format: '^[A-Z0-9]+$'
  OrderNo        : String(20);

  @mandatory
  CustomerName   : String(100);

  @assert.range: [0, 1000000]
  TotalAmount    : Decimal(15,2);

  @assert.enum: ['NEW', 'PROCESSING', 'COMPLETED', 'CANCELLED']
  Status         : String(20);

  Items          : Association to many SalesOrderItems
                     on Items.salesOrder = $self;
}

entity SalesOrderItems : cuid, managed {

  @mandatory
  ProductName    : String(100);

  @assert.range: [1, 1000]
  Quantity       : Integer;

  @assert.range: [0, 100000]
  UnitPrice      : Decimal(13,2);

  @mandatory
  Currency       : String(3);

  salesOrder     : Association to SalesOrders;
}
