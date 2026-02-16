using IncidentService as service from '../../srv/incident-service';

/// --- UX Highlight: Incident List & Object Page ---
annotate service.Total_Incidents with @(
    // --- UX Highlight: Header Info for Object Page ---
    UI.HeaderInfo : {
        TypeName : 'Incident',
        TypeNamePlural : 'Incidents',
        Title : { $Type : 'UI.DataField', Value : title },
        Description : { $Type : 'UI.DataField', Value : ID }
    },
    
    // --- UX Highlight: Selection Fields for Filtering ---
    UI.SelectionFields : [ priority, status, slaStatus ],

    // --- UX Highlight: Line Item View ---
    UI.LineItem : [
        { $Type : 'UI.DataField', Value : title, Label : 'Incident Title' },
        { $Type : 'UI.DataField', Value : priority, Label : 'Priority' },
        { 
            $Type : 'UI.DataField', 
            Value : slaStatus, 
            Label : 'SLA Status',
            Criticality : slaStatus_code
        },
        { $Type : 'UI.DataField', Value : status, Label : 'Status' }
    ],
    
    // --- RESTRUCTURED FACETS ---
    UI.Facets : [
        // 1. General Info Facet (Title, Description, Priority, Status)
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneralInfoFacet',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneralInfoGroup',
        },
        // 2. Assignment Facet (Reporter, Assigned Agent)
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'AssignmentFacet',
            Label : 'Assignment',
            Target : '@UI.FieldGroup#AssignmentGroup',
        },
        // 3. SLA Tracking Facet (Times and Status)
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'SLAFacet',
            Label : 'SLA Tracking',
            Target : '@UI.FieldGroup#SLAGroup',
        },
        // 4. Resolution & Closure Facet
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'ResolutionFacet',
            Label : 'Resolution & Closure',
            Target : '@UI.FieldGroup#ResolutionGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'LogFacet',
            Label : 'Incident History',
            Target : 'logs/@UI.LineItem', // References the logs for this incident
        },
    ],

    // --- Field Groups Defining Facet Content ---
    UI.FieldGroup #GeneralInfoGroup : {
        $Type : 'UI.DataFieldGroupType',
        Data : [
            { $Type : 'UI.DataField', Value : title, Label : 'Incident Title' },
            { $Type : 'UI.DataField', Value : description, Label : 'Description' },
            { $Type : 'UI.DataField', Value : priority, Label : 'Priority' },
            { $Type : 'UI.DataField', Value : status, Label : 'Status' }
        ],
    },
    UI.FieldGroup #AssignmentGroup : {
        $Type : 'UI.DataFieldGroupType',
        Data : [
            { $Type : 'UI.DataField', Value : reporter_ID, Label : 'Reporter' },
            { $Type : 'UI.DataField', Value : assignedTo_ID, Label : 'Assigned Agent' }
        ],
    },
    UI.FieldGroup #SLAGroup : {
        $Type : 'UI.DataFieldGroupType',
        Data : [
            { $Type : 'UI.DataField', Value : slaStartTime, Label : 'SLA Start Time' },
            { $Type : 'UI.DataField', Value : slaDueTime, Label : 'SLA Due Time' },
            { $Type : 'UI.DataField', Value : slaStatus, Label : 'SLA Status' }
        ],
    },
    UI.FieldGroup #ResolutionGroup : {
        $Type : 'UI.DataFieldGroupType',
        Data : [
            // Assuming closure fields exist in your model, otherwise keep status here
            { $Type : 'UI.DataField', Value : status, Label : 'Status' } 
        ],
    },
);

// --- Value Help Annotations (remains same) ---
annotate service.Total_Incidents with {
    reporter @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Customers',
        Parameters : [
            { $Type : 'Common.ValueListParameterInOut', LocalDataProperty : reporter_ID, ValueListProperty : 'ID' },
            { $Type : 'Common.ValueListParameterDisplayOnly', ValueListProperty : 'username' }
        ],
    };
    @Common.Text : reporter.username 
    @Common.TextArrangement : #TextOnly
    reporter;

    assignedTo @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Agents',
        Parameters : [
            { $Type : 'Common.ValueListParameterInOut', LocalDataProperty : assignedTo_ID, ValueListProperty : 'ID' },
            { $Type : 'Common.ValueListParameterDisplayOnly', ValueListProperty : 'username' }
        ],
    };
    @Common.Text : assignedTo.username
    @Common.TextArrangement : #TextOnly
    assignedTo;


};
annotate service.Customers with @(
    UI.LineItem : [
        { $Type : 'UI.DataField', Value : ID, Label : 'Customer ID' },
        { $Type : 'UI.DataField', Value : username, Label : 'Username' },
        { $Type : 'UI.DataField', Value : department, Label : 'Department' }
    ]
);

annotate service.Agents with @(
    UI.LineItem : [
        { $Type : 'UI.DataField', Value : ID, Label : 'Agent ID' },
        { $Type : 'UI.DataField', Value : username, Label : 'Username' },
        { $Type : 'UI.DataField', Value : specialization, Label : 'Specialization' },
        { $Type : 'UI.DataField', Value : email, Label : 'Email' }
    ]
);
annotate service.IncidentLog with @(
    UI.LineItem : [
        // --- FIX: Use field names from schema.cds ---
        { $Type : 'UI.DataField', Value : logDate, Label : 'Time' },
        { $Type : 'UI.DataField', Value : reported_by, Label : 'User' }, // Matches schema.cds
        { $Type : 'UI.DataField', Value : description, Label : 'Message' } // Matches schema.cds
    ]
);