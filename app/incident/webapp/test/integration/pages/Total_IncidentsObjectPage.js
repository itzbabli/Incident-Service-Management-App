sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'tech.guru.incident',
            componentId: 'Total_IncidentsObjectPage',
            contextPath: '/Total_Incidents'
        },
        CustomPageDefinitions
    );
});