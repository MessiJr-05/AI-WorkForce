-- Create tenants table
CREATE TABLE IF NOT EXISTS tenants (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    status VARCHAR(50) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL REFERENCES tenants(id),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Insert test tenant
INSERT INTO tenants (id, name, slug, status) VALUES
    ('550e8400-e29b-41d4-a716-446655440000'::uuid, 'Test Tenant', 'test-tenant', 'ACTIVE')
ON CONFLICT DO NOTHING;

-- Insert test user
INSERT INTO users (id, tenant_id, email, password_hash, status) VALUES
    ('660e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440000'::uuid, 'testuser@example.com', '$2a$10$DXJ3SW6G7P50ecc.WYIA2OPST9/PgBkqquzi.Ss686KUUgzrnf36', 'ACTIVE')
ON CONFLICT DO NOTHING;

-- Verify data
SELECT 'Tenants:' as info;
SELECT * FROM tenants;
SELECT 'Users:' as info;
SELECT * FROM users;
