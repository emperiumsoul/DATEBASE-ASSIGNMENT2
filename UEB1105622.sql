-- ================================
-- RESEARCH COLLABORATION DATABASE
-- ================================

-- Create database
CREATE DATABASE IF NOT EXISTS research_collaboration;
USE research_collaboration;

-- ================================
-- CONTACTS TABLE
-- ================================

CREATE TABLE IF NOT EXISTS contacts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(255) NOT NULL,
    lastName VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    institution VARCHAR(255),
    researchArea VARCHAR(255),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Indexes for better performance
    INDEX idx_email (email),
    INDEX idx_created_at (created_at),
    INDEX idx_research_area (researchArea)
);

-- ================================
-- SAMPLE DATA (Optional)
-- ================================

-- Insert sample contact data
INSERT INTO contacts (firstName, lastName, email, institution, researchArea, message) VALUES
('John', 'Smith', 'john.smith@university.edu', 'Stanford University', 'Machine Learning', 'Interested in collaborating on AI research projects.'),
('Sarah', 'Johnson', 'sarah.j@techcorp.com', 'MIT', 'Biotechnology', 'Looking for partners in biotech innovation.'),
('Michael', 'Chen', 'mchen@research.org', 'Harvard Medical School', 'Medical Research', 'Seeking collaboration on clinical trials.'),
('Emily', 'Davis', 'emily.davis@lab.gov', 'NASA', 'Space Technology', 'Working on satellite communication systems.'),
('David', 'Wilson', 'dwilson@institute.edu', 'Oxford University', 'Quantum Computing', 'Research on quantum algorithms and applications.');

-- ================================
-- DATABASE VIEWS (Optional)
-- ================================

-- View for recent contacts (last 30 days)
CREATE VIEW recent_contacts AS
SELECT id, firstName, lastName, email, institution, researchArea, 
       DATE_FORMAT(created_at, '%Y-%m-%d') as submission_date
FROM contacts 
WHERE created_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
ORDER BY created_at DESC;

-- View for contact statistics by research area
CREATE VIEW research_area_stats AS
SELECT researchArea, COUNT(*) as contact_count
FROM contacts 
WHERE researchArea IS NOT NULL 
GROUP BY researchArea
ORDER BY contact_count DESC;

-- ================================
-- USEFUL QUERIES
-- ================================

-- Get all contacts
-- SELECT * FROM contacts ORDER BY created_at DESC;

-- Get contacts from specific institution
-- SELECT * FROM contacts WHERE institution LIKE '%University%';

-- Get contacts by research area
-- SELECT * FROM contacts WHERE researchArea = 'Machine Learning';

-- Get contact statistics
-- SELECT 
--     COUNT(*) as total_contacts,
--     COUNT(DISTINCT institution) as unique_institutions,
--     COUNT(DISTINCT researchArea) as unique_research_areas
-- FROM contacts;

-- Get contacts from last week
-- SELECT * FROM contacts 
-- WHERE created_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)
-- ORDER BY created_at DESC;

-- ================================
-- BACKUP COMMANDS
-- ================================

-- To backup the database (run in command line):
-- mysqldump -u [username] -p research_collaboration > research_collaboration_backup.sql

-- To restore the database (run in command line):
-- mysql -u [username] -p research_collaboration < research_collaboration_backup.sql

-- ================================
-- TABLE MAINTENANCE
-- ================================

-- Check table status
-- SHOW TABLE STATUS FROM research_collaboration;

-- Optimize table performance
-- OPTIMIZE TABLE contacts;

-- Check table structure
-- DESCRIBE contacts;