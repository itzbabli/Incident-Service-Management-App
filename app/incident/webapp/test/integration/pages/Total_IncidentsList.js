sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'tech.guru.incident',
            componentId: 'Total_IncidentsList',
            contextPath: '/Total_Incidents'
        },
        CustomPageDefinitions
    );
});