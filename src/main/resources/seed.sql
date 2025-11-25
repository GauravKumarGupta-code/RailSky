USE railsky;

------------------------------------------------------------
-- MORE USERS (Admin, Agents, Travelers)
------------------------------------------------------------

-- Additional Admin
INSERT INTO users (name, email, password_hash, role) VALUES
('Admin', 'admin@railsky.com', 'admin123role', 'ADMIN'),
('System Admin', 'sysadmin@railsky.com', 'sysadmin123', 'ADMIN');

-- More Agents
INSERT INTO users (name, email, password_hash, role) VALUES
('MakeMyTrip Agent', 'mmt.agent@railsky.com', 'mmt123', 'AGENT'),
('Yatra Agent', 'yatra.agent@railsky.com', 'yatra123', 'AGENT'),
('Goibibo Agent', 'goibibo.agent@railsky.com', 'goibibo123', 'AGENT');

-- More Travelers
INSERT INTO users (name, email, password_hash, role) VALUES
('User', 'user@railsky.com', 'user123', 'TRAVELER'),
('Rahul Sharma', 'rahul@railsky.com', 'rahul123', 'TRAVELER'),
('Priya Verma', 'priya@railsky.com', 'priya123', 'TRAVELER'),
('Arjun Mehta', 'arjun@railsky.com', 'arjun123', 'TRAVELER'),
('Sneha Kapoor', 'sneha@railsky.com', 'sneha123', 'TRAVELER');

------------------------------------------------------------
-- MORE SETTINGS
------------------------------------------------------------
INSERT INTO settings (key_name, value) VALUES
('gst_rate', '18'),
('support_email', 'support@railsky.com'),
('max_listing_per_agent', '20'),
('default_currency', 'INR');

------------------------------------------------------------
-- INDIA-SPECIFIC LISTINGS (Flights / Trains / Buses)
------------------------------------------------------------

-- Flight Listings
INSERT INTO listings 
(agent_id, type, route_source, route_destination, departure_time, arrival_time, operator, price, status)
VALUES
(3, 'FLIGHT', 'Delhi', 'Mumbai', '2023-12-05 06:00:00', '2023-12-05 08:10:00', 'IndiGo', 4500.00, 'ACTIVE'),
(3, 'FLIGHT', 'Bengaluru', 'Kolkata', '2023-12-06 14:00:00', '2023-12-06 17:00:00', 'Air India', 6200.00, 'ACTIVE'),
(4, 'FLIGHT', 'Hyderabad', 'Chennai', '2023-12-07 09:30:00', '2023-12-07 10:45:00', 'SpiceJet', 3500.00, 'PENDING'),
(5, 'FLIGHT', 'Mumbai', 'Goa', '2023-12-08 17:00:00', '2023-12-08 18:10:00', 'Vistara', 3900.00, 'ACTIVE');

-- Train Listings
INSERT INTO listings 
(agent_id, type, route_source, route_destination, departure_time, arrival_time, operator, price, status)
VALUES
(3, 'TRAIN', 'Delhi', 'Jaipur', '2023-12-03 07:00:00', '2023-12-03 11:00:00', 'Shatabdi Express', 850.00, 'ACTIVE'),
(4, 'TRAIN', 'Mumbai', 'Pune', '2023-12-04 10:00:00', '2023-12-04 12:50:00', 'Deccan Express', 350.00, 'ACTIVE'),
(5, 'TRAIN', 'Kolkata', 'Bhubaneswar', '2023-12-05 16:00:00', '2023-12-05 22:00:00', 'Howrah Express', 500.00, 'PENDING');

-- Bus Listings
INSERT INTO listings 
(agent_id, type, route_source, route_destination, departure_time, arrival_time, operator, price, status)
VALUES
(4, 'BUS', 'Bengaluru', 'Mysuru', '2023-12-03 09:00:00', '2023-12-03 12:00:00', 'VRL Travels', 499.00, 'ACTIVE'),
(5, 'BUS', 'Chennai', 'Coimbatore', '2023-12-04 21:00:00', '2023-12-05 05:00:00', 'KPN Travels', 899.00, 'ACTIVE'),
(3, 'BUS', 'Hyderabad', 'Vijayawada', '2023-12-06 18:00:00', '2023-12-06 22:00:00', 'Orange Travels', 650.00, 'PENDING');
