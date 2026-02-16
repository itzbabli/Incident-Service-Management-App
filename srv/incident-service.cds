using { techno.helpdesk as db } from '../db/schema';

service IncidentService {
    // CRUD access to main entities
    @odata.draft.enabled
    entity Total_Incidents as projection on db.Incidents;
    @odata.draftenabled
    entity Customers as projection on db.Customers;
    @odata.draftenabled
    entity Agents    as projection on db.Agents;
    
    // Child entities accessed via parent
    entity IncidentLog as projection on db.IncidentLog;
}