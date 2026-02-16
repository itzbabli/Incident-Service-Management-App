const cds = require('@sap/cds')

module.exports = class SLAAnalyticsService extends cds.ApplicationService {
    init() {
        const { Incidents, EscalationLogs } = this.entities;

    // --- Workflow: Escalation trigger after UPDATE ---
    this.after('UPDATE', 'Incidents', async (data, req) => {
        // Check if the incident is now breached
        if (data.slaStatus === 'Breached') {
            // Create an escalation log entry
            await INSERT.into(EscalationLogs).entries({
                incident_ID: data.ID,
                reason: 'SLA Time Limit Exceeded',
                escalatedTo_ID: data.assignedTo_ID // Escalating to current agent
            });
            console.log(`Escalation triggered for incident: ${data.ID}`);
        }
    });

        return super.init();
    }
}