sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"tech/guru/incident/test/integration/pages/Total_IncidentsList",
	"tech/guru/incident/test/integration/pages/Total_IncidentsObjectPage"
], function (JourneyRunner, Total_IncidentsList, Total_IncidentsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('tech/guru/incident') + '/test/flp.html#app-preview',
        pages: {
			onTheTotal_IncidentsList: Total_IncidentsList,
			onTheTotal_IncidentsObjectPage: Total_IncidentsObjectPage
        },
        async: true
    });

    return runner;
});

