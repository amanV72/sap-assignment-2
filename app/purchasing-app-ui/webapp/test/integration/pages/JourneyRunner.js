sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/demo/purchasingappui/test/integration/pages/PurchasingDocumentsList",
	"com/demo/purchasingappui/test/integration/pages/PurchasingDocumentsObjectPage",
	"com/demo/purchasingappui/test/integration/pages/PurchasingItemsObjectPage"
], function (JourneyRunner, PurchasingDocumentsList, PurchasingDocumentsObjectPage, PurchasingItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/demo/purchasingappui') + '/test/flp.html#app-preview',
        pages: {
			onThePurchasingDocumentsList: PurchasingDocumentsList,
			onThePurchasingDocumentsObjectPage: PurchasingDocumentsObjectPage,
			onThePurchasingItemsObjectPage: PurchasingItemsObjectPage
        },
        async: true
    });

    return runner;
});

