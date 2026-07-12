using {
  cuid,
  managed
} from '@sap/cds/common';

namespace sap.meditech.erp;

/**
* Master Catalog of Articles (Products)
* 'Company Code' serves as the internal master identifier across the ERP.
*/
entity Articles : managed {
  key code        : String(50)  @title: 'Company Code'; 
      name        : String(255) @title: 'Name';         
      type        : String(100) @title: 'Type';         
      price       : Decimal(15, 2) @title: 'Price';
      inventory   : Association to many Inventory on inventory.article = $self;
}

/**
* Inventory Management tracking physical batches and locations.
* Lot mapping provides regulatory traceability for healthcare distribution.
*/
entity Inventory : cuid, managed {
  article         : Association to Articles;
  lotNumber       : String(50)  @title: 'Lot Number';
  initialQuantity : Integer     @title: 'Initial Quantity';
  totalQuantity   : Integer     @title: 'Total Quantity';
  reservedQuantity: Integer     @title: 'Reserved Quantity';
  availableQuantity: Integer    @title: 'Available Quantity';
  location        : String(50)  @title: 'Location';     
}

/**
* Customer Master Data
*/
entity Customers : managed {
  key code        : String(50)  @title: 'Code';         
      name1       : String(100) @title: 'Name 1';
      name2       : String(100) @title: 'Name 2';
      city        : String(100) @title: 'City';
      country     : String(100) @title: 'Country';
      orders      : Association to many Orders on orders.customer = $self;
}

/**
* Provider / Supplier Master Data
*/
entity Providers : managed {
  key code        : String(50)  @title: 'Code';
      name        : String(255) @title: 'Name';
}

/**
* Order Management Header
*/
entity Orders : managed {
  key orderNo      : String(50) @title: 'Order No';

      customer     : Association to Customers;

      date         : Date @title: 'Created Date';

      transStatus  : String(50) @title: 'Transaction Status';

      invStatus    : String(50) @title: 'Inventory Status';
      totalAmount : Decimal(15,2) @title:'Total Amount';

      items         : Association to many OrderItems
                      on items.order = $self;

      packingLists : Association to many PackingLists
                      on packingLists.order = $self;
}
/**
* Order Line Items
* Stores all products belonging to one customer order.
*/
entity OrderItems : cuid, managed {

    order       : Association to Orders;

    article     : Association to Articles;

    quantity    : Integer @title: 'Quantity';

    unitPrice   : Decimal(15,2) @title: 'Unit Price';

    lineTotal   : Decimal(15,2) @title: 'Line Total';

    status      : String(30) @title: 'Status';
}
/**
* Packing Lists for logistics handling partial shipments
*/
entity PackingLists : cuid, managed {
  packingListName : String(100) @title: 'Packing List Name';
  order           : Association to Orders;
  deliveryDate    : Date        @title: 'Delivery Date';
  shippedQuantity : Integer     @title: 'Shipped Quantity';
}

/**
* Invoice Tracking supporting partial billing loops
*/
entity Invoices : managed {
  key invoiceNo   : String(50)  @title: 'Invoice No';   
      customer    : Association to Customers;
      status      : String(30)  @title: 'Status';       
      amount      : Decimal(15, 2) @title: 'Amount';
      createdDate : Date        @title: 'Created Date';
}