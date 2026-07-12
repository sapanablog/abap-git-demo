using { sap.meditech.erp as my } from '../db/schema';

/**
 * Service used by warehouse and logistics teams to manage inventory, 
 * assign traceable lots, and process partial shipments.
 */
service LogisticsService {

    entity Inventory as projection on my.Inventory;
    
    entity Orders as projection on my.Orders;
    
    entity OrderItems as projection on my.OrderItems;
    
    entity PackingLists as projection on my.PackingLists;

    entity Articles as projection on my.Articles;

    entity Customers as projection on my.Customers;
}
/**to create button for order in fiori app */
annotate LogisticsService.Inventory with @odata.draft.enabled;
annotate LogisticsService.Orders with @odata.draft.enabled;

annotate LogisticsService with @(requires: 'logistics'); 
annotate LogisticsService with @(requires: 'logistics');
/**
 * Service used by accounting and billing personnel to manage billing loops.
 */
service FinanceService {

    entity Invoices as projection on my.Invoices;

    @readonly
    entity Customers as projection on my.Customers;

    @readonly
    entity Orders as projection on my.Orders;
}
annotate FinanceService with @(requires: 'finance');

/**
 * Service used to maintain core corporate master data entries cleanly.
 */
service AdminService {
    entity Articles as projection on my.Articles;
    entity Customers as projection on my.Customers;
    entity Providers as projection on my.Providers;
}
annotate AdminService with @(requires: 'admin');