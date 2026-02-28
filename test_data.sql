-- FieldFlow Test Data
-- insert order corresponds with the table dependency chain
-- Person -> Region -> Skill -> Client -> Dispatcher -> Technician -> TechnicianSkill -> Job -> Review

-- 1. PERSON (20 people: 8 clients, 4 dispatchers, 8 technicians)
INSERT INTO Person (personId, name, email, phone) VALUES (1, "Alice Johnson", "alice.johnson@email.com", "555-0101");
INSERT INTO Person (personId, name, email, phone) VALUES (2, "Bob Martinez", "bob.martinez@email.com", "555-0102");
INSERT INTO Person (personId, name, email, phone) VALUES (3, "Carol Chen", "carol.chen@email.com", "555-0103");
INSERT INTO Person (personId, name, email, phone) VALUES (4, "David Kim", "david.kim@email.com", "555-0104");
INSERT INTO Person (personId, name, email, phone) VALUES (5, "Emily Davis", "emily.davis@email.com", "555-0105");
INSERT INTO Person (personId, name, email, phone) VALUES (6, "Frank Wilson", "frank.wilson@email.com", "555-0106");
INSERT INTO Person (personId, name, email, phone) VALUES (7, "Grace Lee", "grace.lee@email.com", "555-0107");
INSERT INTO Person (personId, name, email, phone) VALUES (8, "Henry Brown", "henry.brown@email.com", "555-0108");
INSERT INTO Person (personId, name, email, phone) VALUES (9, "Irene Patel", "irene.patel@email.com", "555-0201");
INSERT INTO Person (personId, name, email, phone) VALUES (10, "Jack Thompson", "jack.thompson@email.com", "555-0202");
INSERT INTO Person (personId, name, email, phone) VALUES (11, "Karen White", "karen.white@email.com", "555-0203");
INSERT INTO Person (personId, name, email, phone) VALUES (12, "Leo Garcia", "leo.garcia@email.com", "555-0204");
INSERT INTO Person (personId, name, email, phone) VALUES (13, "Mike Rivera", "mike.rivera@email.com", "555-0301");
INSERT INTO Person (personId, name, email, phone) VALUES (14, "Nina Scott", "nina.scott@email.com", "555-0302");
INSERT INTO Person (personId, name, email, phone) VALUES (15, "Oscar Nguyen", "oscar.nguyen@email.com", "555-0303");
INSERT INTO Person (personId, name, email, phone) VALUES (16, "Paula Adams", "paula.adams@email.com", "555-0304");
INSERT INTO Person (personId, name, email, phone) VALUES (17, "Quinn Harris", "quinn.harris@email.com", "555-0305");
INSERT INTO Person (personId, name, email, phone) VALUES (18, "Rachel Turner", "rachel.turner@email.com", "555-0306");
INSERT INTO Person (personId, name, email, phone) VALUES (19, "Sam Cooper", "sam.cooper@email.com", "555-0307");
INSERT INTO Person (personId, name, email, phone) VALUES (20, "Tina Brooks", "tina.brooks@email.com", "555-0308");

-- 2. REGION (5 regions)
INSERT INTO Region (regionId, regionName, city, state) VALUES (1, "Downtown", "Portland", "OR");
INSERT INTO Region (regionId, regionName, city, state) VALUES (2, "Eastside", "Portland", "OR");
INSERT INTO Region (regionId, regionName, city, state) VALUES (3, "Westside", "Portland", "OR");
INSERT INTO Region (regionId, regionName, city, state) VALUES (4, "North Bay", "San Francisco", "CA");
INSERT INTO Region (regionId, regionName, city, state) VALUES (5, "South Bay", "San Jose", "CA");

-- 3. SKILL (6 skills)
INSERT INTO Skill (skillId, skillName, category) VALUES (1, "HVAC Repair", "Heating & Cooling");
INSERT INTO Skill (skillId, skillName, category) VALUES (2, "Electrical Wiring", "Electrical");
INSERT INTO Skill (skillId, skillName, category) VALUES (3, "Plumbing", "Plumbing");
INSERT INTO Skill (skillId, skillName, category) VALUES (4, "Appliance Repair", "General");
INSERT INTO Skill (skillId, skillName, category) VALUES (5, "Network Installation", "IT");
INSERT INTO Skill (skillId, skillName, category) VALUES (6, "Solar Panel Installation", "Electrical");

-- 4. CLIENT (personId 1-8)
INSERT INTO Client (personId, address, regionId) VALUES (1, "123 Oak St", 1);
INSERT INTO Client (personId, address, regionId) VALUES (2, "456 Maple Ave", 1);
INSERT INTO Client (personId, address, regionId) VALUES (3, "789 Pine Rd", 2);
INSERT INTO Client (personId, address, regionId) VALUES (4, "321 Elm Blvd", 2);
INSERT INTO Client (personId, address, regionId) VALUES (5, "654 Cedar Ln", 3);
INSERT INTO Client (personId, address, regionId) VALUES (6, "987 Birch Way", 3);
INSERT INTO Client (personId, address, regionId) VALUES (7, "147 Spruce Dr", 4);
INSERT INTO Client (personId, address, regionId) VALUES (8, "258 Willow Ct", 5);

-- 5. DISPATCHER (personId 9-12)
INSERT INTO Dispatcher (personId, department) VALUES (9, "Central Dispatch");
INSERT INTO Dispatcher (personId, department) VALUES (10, "Central Dispatch");
INSERT INTO Dispatcher (personId, department) VALUES (11, "West Coast Dispatch");
INSERT INTO Dispatcher (personId, department) VALUES (12, "West Coast Dispatch");

-- 6. TECHNICIAN (personId 13-20)
INSERT INTO Technician (personId, isAvailable, regionId) VALUES (13, 1, 1);
INSERT INTO Technician (personId, isAvailable, regionId) VALUES (14, 1, 1);
INSERT INTO Technician (personId, isAvailable, regionId) VALUES (15, 0, 2);
INSERT INTO Technician (personId, isAvailable, regionId) VALUES (16, 1, 2);
INSERT INTO Technician (personId, isAvailable, regionId) VALUES (17, 1, 3);
INSERT INTO Technician (personId, isAvailable, regionId) VALUES (18, 0, 3);
INSERT INTO Technician (personId, isAvailable, regionId) VALUES (19, 1, 4);
INSERT INTO Technician (personId, isAvailable, regionId) VALUES (20, 1, 5);

-- 7. TECHNICIAN_SKILL (each tech has 1-3 skills)
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (13, 1);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (13, 4);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (14, 2);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (14, 6);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (15, 3);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (15, 1);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (16, 2);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (16, 5);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (16, 3);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (17, 4);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (17, 1);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (18, 3);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (18, 6);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (19, 5);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (19, 2);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (19, 1);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (20, 4);
INSERT INTO TechnicianSkill (technicianId, skillId) VALUES (20, 3);

-- 8. JOB (15 jobs with varied statuses and priorities)
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (1, "AC unit not cooling", "Completed", "2026-01-10", "2026-01-10", "High", 1, 13, 9);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (2, "Outlet sparking in kitchen", "Completed", "2026-01-12", "2026-01-12", "High", 2, 14, 9);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (3, "Leaking bathroom faucet", "Completed", "2026-01-15", "2026-01-16", "Medium", 3, 15, 10);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (4, "Dishwasher not draining", "Completed", "2026-01-18", "2026-01-18", "Low", 4, 16, 10);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (5, "Install home network", "Completed", "2026-01-20", "2026-01-21", "Medium", 5, 17, 11);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (6, "Furnace making noise", "Completed", "2026-01-25", "2026-01-26", "High", 1, 13, 9);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (7, "Toilet running constantly", "Completed", "2026-02-01", "2026-02-01", "Medium", 6, 18, 11);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (8, "Solar panel inspection", "Completed", "2026-02-05", "2026-02-06", "Low", 7, 19, 12);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (9, "Garbage disposal jammed", "In Progress", "2026-02-20", NULL, "Medium", 8, 20, 12);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (10, "Rewire basement lights", "In Progress", "2026-02-22", NULL, "Low", 3, 16, 10);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (11, "AC maintenance checkup", "Assigned", "2026-03-01", NULL, "Low", 2, 13, 9);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (12, "Pipe burst in basement", "Assigned", "2026-03-02", NULL, "High", 4, 15, 10);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (13, "Install solar panels", "Pending", "2026-03-10", NULL, "Medium", 5, NULL, NULL);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (14, "Flickering office lights", "Pending", "2026-03-12", NULL, "Low", 7, NULL, NULL);
INSERT INTO Job (jobId, description, status, scheduledDate, completedDate, priority, clientId, technicianId, dispatcherId) VALUES (15, "Water heater replacement", "Pending", "2026-03-15", NULL, "High", 6, NULL, NULL);

-- 9. REVIEW (10 reviews for completed jobs)
INSERT INTO Review (reviewId, rating, comment, reviewDate, jobId) VALUES (1, 5, "Excellent service, fixed the AC quickly!", "2026-01-11", 1);
INSERT INTO Review (reviewId, rating, comment, reviewDate, jobId) VALUES (2, 4, "Good work, very professional.", "2026-01-13", 2);
INSERT INTO Review (reviewId, rating, comment, reviewDate, jobId) VALUES (3, 3, "Job done but took longer than expected.", "2026-01-17", 3);
INSERT INTO Review (reviewId, rating, comment, reviewDate, jobId) VALUES (4, 5, "Quick and clean fix.", "2026-01-19", 4);
INSERT INTO Review (reviewId, rating, comment, reviewDate, jobId) VALUES (5, 4, "Network works great, minor cable mess.", "2026-01-22", 5);
INSERT INTO Review (reviewId, rating, comment, reviewDate, jobId) VALUES (6, 2, "Furnace still makes a faint noise.", "2026-01-27", 6);
INSERT INTO Review (reviewId, rating, comment, reviewDate, jobId) VALUES (7, 5, "Perfect, no more running toilet.", "2026-02-02", 7);
INSERT INTO Review (reviewId, rating, comment, reviewDate, jobId) VALUES (8, 4, "Thorough inspection, good recommendations.", "2026-02-07", 8);
INSERT INTO Review (reviewId, rating, comment, reviewDate, jobId) VALUES (9, 1, "Technician was late and unprofessional.", "2026-01-11", 1);
INSERT INTO Review (reviewId, rating, comment, reviewDate, jobId) VALUES (10, 5, "Above and beyond service!", "2026-02-02", 7);