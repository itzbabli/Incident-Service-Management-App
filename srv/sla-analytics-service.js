const cds = require('@sap/cds')

module.exports = class SLAAnalyticsService extends cds.ApplicationService {
    init() {
        const { Incidents, EscalationLogs } = this.entities;

    // --- Handler to automatically set createdAt for logs ---
    this.before('CREATE', 'EscalationLogs', (req) => {
        // You can add validation logic here
        if (!req.data.reason) {
            req.error(400, 'Reason is mandatory for escalation');
        }
        console.log('Creating escalation log for incident:', req.data.incident_ID);
    });

    // --- Alternative handler using the 'managed' aspect if not done automatically ---
    this.before('CREATE', 'EscalationLogs', (req) => {
        req.data.createdAt = new Date();
    });
        return super.init();
    }
}