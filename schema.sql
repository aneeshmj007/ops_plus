-- Enable PostGIS if you want to use geography types, or just use lat/lng floats
-- CREATE EXTENSION IF NOT EXISTS postgis;

-- Create Enum Types
CREATE TYPE category_enum AS ENUM ('Roads', 'Water', 'Electricity', 'Sanitation');
CREATE TYPE severity_enum AS ENUM ('Low', 'Medium', 'High', 'Emergency');
CREATE TYPE status_enum AS ENUM ('Reported', 'Acknowledged', 'Dispatched', 'Resolved', 'Reopened', 'Closed');

-- Create Complaints Table
CREATE TABLE complaints (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    category category_enum NOT NULL,
    severity severity_enum NOT NULL,
    status status_enum NOT NULL DEFAULT 'Reported',
    latitude DOUBLE PRECISION NOT NULL,
    longitude DOUBLE PRECISION NOT NULL,
    reopen_count INT DEFAULT 0,
    reopen_reason TEXT,
    nudge_count INT DEFAULT 0,
    last_nudge_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    evidence_url TEXT,
    resolution_image_url TEXT
);

-- Optional: Create an index for spatial queries if needed
-- CREATE INDEX complaints_geo_index ON complaints USING GIST (
--   ST_SetSRID(ST_MakePoint(longitude, latitude), 4326)
-- );
