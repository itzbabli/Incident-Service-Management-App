using SLAAnalyticsService as service from '../../srv/sla-analytics-service';

// --- Combine Annotations for Incidents ---
annotate service.Incidents with @(
    
    // 1. Define the Presentation Variant to hold the cards
    UI.PresentationVariant : {
        Visualizations : [
            '@UI.LineItem',
            '@UI.Chart#IncidentChart' 
        ]
    },
    
   // 2. Define the Table card columns
    UI.LineItem : [
        {Value : ID, Label : 'Incident ID'},
        {Value : title, Label : 'Title'},
        {Value : priority, Label : 'Priority'},
        {Value : status, Label : 'Status'},
        {Value : slaStatus, Label : 'SLA Status'},
        {Value : slaStartTime, Label : 'SLA Start Time'},
        {Value : slaDueTime, Label : 'SLA Due Time'}
    ],
    
    // 3. Define the Chart Card
    UI.Chart #IncidentChart : {
        $Type : 'UI.ChartDefinitionType',
        ChartType : #Donut,
        // Dimension is set to slaStatus
        Dimensions : [ slaStatus ], 
        Measures : [ ID ], 
        MeasureAttributes : [{
            $Type : 'UI.ChartMeasureAttributeType',
            Measure : ID,
            Role : #Axis1,
            DataPoint : '@UI.DataPoint#IncidentCount'
        }],
        DimensionAttributes : [{
            $Type : 'UI.ChartDimensionAttributeType',
            Dimension : slaStatus,
            Role : #Category
        }]
    },
    
    // 4. Define a DataPoint to act as the measure for the chart
    UI.DataPoint #IncidentCount : {
        Value : ID,
        Title : 'Incident Count',
        Visualization : #Number
    },

    UI.DataLoadSettings : {
        Expand : [ 'escalatedTo', 'incident' ]
    }
);

// --- Annotations for SLAPolicies ---
annotate service.SLAPolicies with @(
    UI.LineItem : [
        {Value : ID, Label : 'Policy ID'},
        {Value : priority, Label : 'Priority'},
        {Value : resolution_Time_Hours, Label : 'Resolution Hours'},
        {Value : active, Label : 'Active'}
    ]
);

// --- Annotations for EscalationLogs ---
annotate service.EscalationLogs with @(
    UI.LineItem : [
        {Value : createdAt, Label : 'Escalation Time'},
        {Value : incident.title, Label : 'Incident'},
        {Value : incident.priority, Label : 'Priority'},
        {Value : reason, Label : 'Reason'}
    ]
);
