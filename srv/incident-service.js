const cds = require('@sap/cds')

module.exports = class IncidentService extends cds.ApplicationService {
    async init() {
      // Access the entities from the service
    const { Total_Incidents, IncidentLog } = this.entities;

    // --- 1. Validation Handler: Check SLA Times before CREATE ---
    this.before('CREATE', 'Total_Incidents', async (req) => {
        const { slaStartTime, slaDueTime } = req.data;

        // If either date is missing, skip validation
        if (!slaStartTime || !slaDueTime) return;

        // Convert to Date objects for comparison
        const start = new Date(slaStartTime);
        const due = new Date(slaDueTime);

        // Validation logic: Due time must be after Start time
        if (due <= start) {
            req.error(400, 'SLA Due Time must be after SLA Start Time');
        }
    });

    // --- 2. Default Value Handler & SLA Calculation before CREATE ---
    this.before('CREATE', 'Total_Incidents', async (req) => {
        // Set default Statuses
        if (!req.data.status) {
            req.data.status = 'NEW'; // Default status
        }
        if (!req.data.slaStatus) {
            req.data.slaStatus = 'PENDING'; // Default SLA status
        }

        // --- NEW LOGIC: Calculate SLA Due Time based on Priority ---
        if (req.data.priority && !req.data.slaDueTime) {
            const start = req.data.slaStartTime ? new Date(req.data.slaStartTime) : new Date();
            let hoursToAdd = 0;

            switch (req.data.priority) {
                case 'URGENT': hoursToAdd = 2; break;
                case 'HIGH':   hoursToAdd = 8; break;
                case 'MEDIUM': hoursToAdd = 24; break;
                case 'LOW':    hoursToAdd = 48; break;
                default:       hoursToAdd = 24;
            }

            const due = new Date(start.getTime() + hoursToAdd * 60 * 60 * 1000);
            req.data.slaDueTime = due.toISOString();
            
            // Also set start time if it was missing
            if (!req.data.slaStartTime) {
                req.data.slaStartTime = start.toISOString();
            }
        }
    });

    // --- 3. Close Incident Logic: Set status to CLOSED when resolved ---
    this.before('UPDATE', 'Total_Incidents', async (req) => {
        const { status } = req.data;

        // If the status is being updated to RESOLVED, automatically set to CLOSED
        if (status === 'RESOLVED') {
            req.data.status = 'CLOSED';
        }
    });

this.after('UPDATE', 'Total_Incidents', async (data, req) => {
    // --- DEBUG: Log the user object to the terminal ---
    console.log("Current User:", req.user);
    const incidentID = data.ID;
    let logMessage = '';

    if (req.data.status) {
        logMessage += `Status changed to ${data.status}. `;
    }
    
    if (req.data.assignedTo_ID) {
        logMessage += `Agent assigned (ID: ${data.assignedTo_ID}).`;
    }

    if (logMessage) {
        await INSERT.into(IncidentLog).entries({
            incident_ID: incidentID,                
            description: logMessage, // This maps to the UI 'Message' field
            logDate: new Date(),
            reported_by: req.user.id || 'system' // This maps to the UI 'User' field
        });
    }
});
    const analytics = await cds.connect.to('SLAAnalyticsService');
    const { EscalationLogs } = analytics.entities;

    this.after('UPDATE', 'Incidents', async (data, req) => {
        // Check if the priority was updated to HIGH
        if (data.priority === 'HIGH') {
            console.log(`Priority updated to HIGH for incident: ${data.ID}. Triggering escalation.`);
            
            // Create a log entry automatically
            await INSERT.into(EscalationLogs).entries({
                incident_ID: data.ID,
                reason: 'Auto-escalated: Priority updated to HIGH'
                // You might need to determine a default agent here
            });
        }
    });
        return super.init();
    }
}