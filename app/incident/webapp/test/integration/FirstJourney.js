sap.ui.define([
    "sap/ui/test/opaQunit",
    "./pages/JourneyRunner"
], function (opaTest, runner) {
    "use strict";

    function journey() {
        QUnit.module("First journey");

        opaTest("Start application", function (Given, When, Then) {
            Given.iStartMyApp();

            Then.onTheTotal_IncidentsList.iSeeThisPage();
            Then.onTheTotal_IncidentsList.onFilterBar().iCheckFilterField("priority");
            Then.onTheTotal_IncidentsList.onFilterBar().iCheckFilterField("status");
            Then.onTheTotal_IncidentsList.onFilterBar().iCheckFilterField("slaStatus");
            Then.onTheTotal_IncidentsList.onTable().iCheckColumns(4, {"title":{"header":"Incident Title"},"priority":{"header":"Priority"},"slaStatus":{"header":"SLA Status"},"status":{"header":"Status"}});

        });


        opaTest("Navigate to ObjectPage", function (Given, When, Then) {
            // Note: this test will fail if the ListReport page doesn't show any data
            
            When.onTheTotal_IncidentsList.onFilterBar().iExecuteSearch();
            
            Then.onTheTotal_IncidentsList.onTable().iCheckRows();

            When.onTheTotal_IncidentsList.onTable().iPressRow(0);
            Then.onTheTotal_IncidentsObjectPage.iSeeThisPage();

        });

        opaTest("Teardown", function (Given, When, Then) { 
            // Cleanup
            Given.iTearDownMyApp();
        });
    }

    runner.run([journey]);
});