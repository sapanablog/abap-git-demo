package customer.frps_meditech.handlers;
import com.sap.cds.ql.Update;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.EventContext;
import com.sap.cds.services.cds.CdsDeleteEventContext;
import com.sap.cds.ql.Select;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.services.persistence.PersistenceService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

// These lines import the auto-generated data classes compiled from your services.cds file
import cds.gen.logisticsservice.LogisticsService;
import cds.gen.logisticsservice.LogisticsService_;
import cds.gen.logisticsservice.Inventory;
import cds.gen.logisticsservice.Inventory_;
import cds.gen.logisticsservice.OrderItems;
import cds.gen.logisticsservice.OrderItems_;

import cds.gen.logisticsservice.Orders;
import cds.gen.logisticsservice.Orders_;

import com.sap.cds.services.cds.CdsCreateEventContext;

import java.util.Optional;
import java.math.BigDecimal;
import java.util.List;

@Component
@ServiceName(LogisticsService_.CDS_NAME) // Connects this class directly to LogisticsService

public class LogisticsServiceHandler implements EventHandler {
    @Autowired
    PersistenceService db; // This acts like your C# _db context to query the database

    /**
     * Translated from C# UpdateInventoryDetailsAsync
     * Rule: You cannot lower the 'Initial Quantity' below what physically remains in 'Total Quantity'.
     */
    @Before(event = { LogisticsService.EVENT_UPDATE, LogisticsService.EVENT_UPSERT })
    public void beforeInventoryUpdate(Inventory inventory, EventContext context) {
        // Only run validation if the initial quantity field is being updated
        if (inventory.getInitialQuantity() != null) {
            
            // 1. Query the database to find the current state of this stock row
            CqnSelect selectObj = Select.from(Inventory_.class).where(i -> i.ID().eq(inventory.getId()));
            Optional<Inventory> existingInventory = db.run(selectObj).first(Inventory.class);

            if (existingInventory.isPresent()) {
                Integer currentTotal = existingInventory.get().getTotalQuantity();
                
                // 2. Validate the rule
                if (inventory.getInitialQuantity() < currentTotal) {
                    throw new IllegalArgumentException(
                        "Initial quantity cannot be less than current total quantity (" + currentTotal + ")"
                    );
                }
            }
        }
    }

    /**
     * Translated from C# DeleteInventoryAsync & CanDeleteInventoryAsync
     * Rule: Block data deletions if records are historically referenced anywhere else.
     */
    @Before(event = LogisticsService.EVENT_DELETE)
    public void beforeInventoryDelete(CdsDeleteEventContext context) {
        // By default, you can safely code extra check logic here to query Orders or Invoices.
        // If your checks find references, toggle this to false to raise an exception.
        boolean canDelete = true; 

        if (!canDelete) {
            throw new IllegalStateException("Cannot delete inventory that is referenced in orders, packing lists, or invoices");
        }
    }
   
@Before(event = LogisticsService.EVENT_CREATE,
        entity = OrderItems_.CDS_NAME)
public void beforeCreateOrderItem(OrderItems item,
                                  CdsCreateEventContext context) {

    // Validation
    if (item.getArticle() == null) {
        throw new IllegalArgumentException("Article is required.");
    }

    if (item.getQuantity() == null || item.getQuantity() <= 0) {
        throw new IllegalArgumentException("Quantity must be greater than zero.");
    }

    if (item.getUnitPrice() == null ||
        item.getUnitPrice().compareTo(BigDecimal.ZERO) <= 0) {

        throw new IllegalArgumentException("Unit Price must be greater than zero.");
    }

    // Find inventory
    CqnSelect select = Select.from(Inventory_.class)
            .where(i -> i.article_code().eq(item.getArticle().getCode()));

    Optional<Inventory> inventory =
            db.run(select).first(Inventory.class);

    if (inventory.isEmpty()) {
        throw new IllegalArgumentException("Inventory not found.");
    }

    Inventory stock = inventory.get();

    // Check stock availability
    if (stock.getTotalQuantity() < item.getQuantity()) {

        throw new IllegalArgumentException(
                "Only " + stock.getTotalQuantity() + " items available."
        );
    }

    // Reduce inventory
    stock.setTotalQuantity(
            stock.getTotalQuantity() - item.getQuantity());

    stock.setAvailableQuantity(
            stock.getAvailableQuantity() - item.getQuantity());

    db.run(Update.entity(Inventory_.class)
            .data(stock));
}
/**
 * Automatically calculate Line Total.
 */
@Before(event = { LogisticsService.EVENT_CREATE,
                  LogisticsService.EVENT_UPDATE },
        entity = OrderItems_.CDS_NAME)
public void calculateLineTotal(OrderItems item) {

    if (item.getQuantity() != null &&
        item.getUnitPrice() != null) {

        BigDecimal total =
                item.getUnitPrice()
                    .multiply(BigDecimal.valueOf(item.getQuantity()));

        item.setLineTotal(total);
    }
}

}
