namespace techno.helpdesk;
using { cuid, managed} from '@sap/cds/common';
using { helpdesk.types as types } from './types';

// --- Separate Customer Entity ---
entity Customers : cuid,managed {
    @mandatory
    username         : String;
    department       : String;
    contact : types.ContactInfo;
}

// --- Separate Agent Entity ---
entity Agents : cuid, managed {
    @mandatory
    username       : String;
    specialization : String;
    email  : String;
}

// --- Incidents Entity ---

entity Incidents : cuid, managed, types.Temporal {
    @mandatory
    title       : String;
    description : String;
    priority    : types.Priority;
    status      : types.TicketStatus;
    slaStatus   : types.SlaStatus;
    
    // --- Associations (Link to independent entities) ---
    reporter    : Association to Customers;
    assignedTo  : Association to Agents;
    
    // --- Composition (Parent-Child relationship) ---
    // If an incident is deleted, all its logs are deleted automatically
    logs        : Composition of many IncidentLog on logs.incident = $self;
    
    // SLA Tracking Fields
    slaStartTime : DateTime;
    slaDueTime   : DateTime;
}

// --- Incident Log Entity (Child Entity) ---
entity IncidentLog : cuid, managed, types.Temporal {
    // --- Parent Association ---
    incident    : Association to Incidents;                
    description : String;
    logDate     : DateTime;
    reported_by : String; // Name or ID of user adding log
}

// --- SLA Policy Entity ---
entity SLAPolicies : cuid,types.Temporal {
    priority              : types.Priority;
    @assert.range : [ 1, 72 ]
    resolution_Time_Hours : Integer;
    active                : Boolean;
}

// --- Escalation Logs Entity ---
entity EscalationLogs : cuid, managed {
    incident    : Association to Incidents;
    // --- Association to Agent for escalation tracking ---
    escalatedTo : Association to Agents;
    reason      : String;
}