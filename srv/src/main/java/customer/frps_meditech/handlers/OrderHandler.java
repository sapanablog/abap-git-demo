package customer.frps_meditech.handlers;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import cds.gen.logisticsservice.Inventory;
import cds.gen.logisticsservice.Inventory_;

import com.sap.cds.ql.Select;
import com.sap.cds.ql.Update;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.logisticsservice.LogisticsService;
import cds.gen.logisticsservice.LogisticsService_;
import cds.gen.logisticsservice.Orders;
import cds.gen.logisticsservice.Orders_;


import cds.gen.logisticsservice.OrderItems;
import cds.gen.logisticsservice.OrderItems_;
import cds.gen.logisticsservice.Articles;
import cds.gen.logisticsservice.Articles_;
@Component
@ServiceName(LogisticsService_.CDS_NAME)
public class OrderHandler implements EventHandler {

    @Autowired
    PersistenceService db;

    @Before(event = LogisticsService.EVENT_CREATE, entity = Orders_.CDS_NAME)
    public void beforeCreateOrder(Orders order) {

        // Customer validation
        if (order.getCustomerCode() == null || order.getCustomerCode().isBlank()) {
            throw new IllegalArgumentException("Customer is required.");
        }

        // Generate Order Number
        if (order.getOrderNo() == null || order.getOrderNo().isBlank()) {

            CqnSelect select =
                    Select.from(Orders_.class)
                          .columns(o -> o.orderNo());

            List<Orders> orders =
                    db.run(select).listOf(Orders.class);

            int max = 300000;

            for (Orders o : orders) {

                try {

                    int value = Integer.parseInt(o.getOrderNo());

                    if (value > max) {
                        max = value;
                    }

                } catch (Exception ignored) {

                }
            }

            order.setOrderNo(String.valueOf(max + 1));
        }

        // Default Date
        if (order.getDate() == null) {
            order.setDate(LocalDate.now());
        }

        // Default Transaction Status
        if (order.getTransStatus() == null) {
            order.setTransStatus("Created");
        }

        // Default Inventory Status
        if (order.getInvStatus() == null) {
            order.setInvStatus("Pending");
        }

    }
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

    if (item.getStatus() == null || item.getStatus().isBlank()) {
        item.setStatus("Pending");
    }
}

@Before(event = LogisticsService.EVENT_CREATE,
        entity = OrderItems_.CDS_NAME)
public void beforeCreateOrderItem(OrderItems item) {

    // Validate Article
    if (item.getArticle() == null) {
        throw new IllegalArgumentException("Article is required.");
    }

    // Validate Quantity
    if (item.getQuantity() == null || item.getQuantity() <= 0) {
        throw new IllegalArgumentException("Quantity must be greater than zero.");
    }

    // Read Article Price
    CqnSelect select =
            Select.from(Articles_.class)
                  .where(a -> a.code().eq(item.getArticle().getCode()));

    Articles article =
            db.run(select)
              .single(Articles.class);

    if (article == null) {
        throw new IllegalArgumentException("Article not found.");
    }
// Check Inventory

CqnSelect invSelect =
        Select.from(Inventory_.class)
              .where(i -> i.article().code().eq(article.getCode()));

Inventory inventory =
        db.run(invSelect)
          .single(Inventory.class);

if (inventory == null) {
    throw new IllegalArgumentException("No inventory found for this article.");
}

if (inventory.getAvailableQuantity() < item.getQuantity()) {
    throw new IllegalArgumentException(
        "Insufficient inventory. Available: "
        + inventory.getAvailableQuantity()
    );
}
    // Fill Unit Price automatically
    item.setUnitPrice(article.getPrice());

    // Calculate Line Total
    item.setLineTotal(
            article.getPrice()
                    .multiply(BigDecimal.valueOf(item.getQuantity()))
    );
inventory.setReservedQuantity(
        inventory.getReservedQuantity() + item.getQuantity());

inventory.setAvailableQuantity(
        inventory.getAvailableQuantity() - item.getQuantity());

db.run(
    Update.entity(Inventory_.class)
          .data(inventory)
);

// Default Item Status
if (item.getStatus() == null || item.getStatus().isBlank()) {
    item.setStatus("Created");
}

}   // end beforeCreateOrderItem

}   // end OrderHandler

