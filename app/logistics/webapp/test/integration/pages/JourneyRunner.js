sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"erp/logistics/test/integration/pages/InventoryList",
	"erp/logistics/test/integration/pages/InventoryObjectPage"
], function (JourneyRunner, InventoryList, InventoryObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('erp/logistics') + '/test/flpSandbox.html#erplogistics-tile',
        pages: {
			onTheInventoryList: InventoryList,
			onTheInventoryObjectPage: InventoryObjectPage
        },
        async: true
    });

    return runner;
});

