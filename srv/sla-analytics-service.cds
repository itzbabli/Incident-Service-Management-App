using { techno.helpdesk as db } from '../db/schema';

service SLAAnalyticsService {
    
    

    @readonly @cds.redirection.target
    entity Incidents as projection on db.Incidents;
    @readonly
    entity SLAPolicies as projection on db.SLAPolicies;

    // --- FIX: Correct the projection and association for EscalationLogs ---
   @readonly
    entity EscalationLogs as projection on db.EscalationLogs
}