namespace helpdesk.types;
aspect Temporal {
    validFrom : DateTime @cds.on.insert: $now;
    validTo   : DateTime default '9999-12-31T23:59:59Z';
}

type TicketStatus : String(20) enum {
    New        = 'NEW';
    Assigned   = 'ASSIGNED';
    InProgress = 'IN_PROGRESS';
    OnHold     = 'ON_HOLD';
    Resolved   = 'RESOLVED';
    Closed     = 'CLOSED';
    Cancelled  = 'CANCELLED';
};

type SlaStatus : String enum {
    OnTrack = 'ON_TRACK';
    AtRisk  = 'AT_RISK';
    Breached = 'BREACHED';
};

type Priority : String(10) enum {
    Low    = 'LOW';
    Medium = 'MEDIUM';
    High   = 'HIGH';
    Urgent = 'URGENT';
};

// Categorization for Service Requests
type RequestCategory : String(30) enum {
    Hardware  = 'HARDWARE';
    Software  = 'SOFTWARE';
    Network   = 'NETWORK';
    Access    = 'ACCESS';
    Security  = 'SECURITY';
    Other     = 'OTHER';
};


// Ensures consistent formatting for ticket IDs if not using UUIDs
type TicketID : String(20);


type ContactInfo {
    email    : String(100);
    phone    : String(30);
    location : String(100);
}