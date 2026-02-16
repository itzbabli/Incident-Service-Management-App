const cds = require('@sap/cds')

module.exports = class IncidentService extends cds.ApplicationService {
    init() {
      // Access the entities from the service
    const { Total_Incidents } = this.entities;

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
        return super.init();
    }
}