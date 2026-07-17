INSERT INTO Item (item_ID, fileLink) VALUES ('IT0001', 'ocean_land.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0002', 'Painting.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0003', 'Rainbow_Serpent.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0004', 'rainbow_turtle.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0005', 'Sacred_stone.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0006', 'seven_sisters.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0007', 'symbols_dots.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0008', 'three_valleys.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0009', 'Time_Out_Koala.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0010', 'water_stories.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0011', 'Wovenbasket.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0012', 'baby_serpent.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0013', 'floral_painting.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0014', 'kangaroo_song.jpg');
INSERT INTO Item (item_ID, fileLink) VALUES ('IT0015', 'king_lizard.jpg');

-- Collection
INSERT INTO Collection (collectionID, collectionName, description) VALUES
('C00001', 'Open Collection', 'A publicly accessible collection of Aboriginal artworks, cultural artefacts and knowledge records available to all visitors of the digital library. This collection showcases the richness and diversity of indigenous cultures across Australia, including works from Noongar, Yamatji, Walpiri and Pintupi communities.');

INSERT INTO Collection (collectionID, collectionName, description) VALUES
('C00002', 'Restricted Collection', 'A restricted collection containing culturally sensitive materials including sacred artworks, ceremonial knowledge and restricted Dreaming stories. Access to this collection is managed by community elders and library staff, and requires approval from the appropriate cultural custodians before viewing.');

-- Metadata Table Entries
INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0001', 'IT0001', 'Ocean and Land',
'A vivid depiction of the relationship between ocean and land, capturing the meeting of sea and earth through traditional dot painting techniques.',
'This artwork reflects the Noongar peoples deep spiritual connection to both the ocean and the land, representing the balance between water and earth in creation stories.',
'absent', 'Open access', '2023-01-15 09:00:00', 'C00001', 'video', 'noongar', 'Digital Vault', 'noongar', 'public', '2024-01-10 10:00:00', 'U00001');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0002', 'IT0002', 'Traditional Painting',
'A traditional Aboriginal painting featuring intricate patterns and symbols representing ancestral beings and their journeys across the landscape.',
'This painting carries knowledge of the Yamatji peoples ancestral songlines, with each symbol representing a specific location or event in the Dreaming narrative.',
'absent', 'Open access', '2023-02-20 10:00:00', 'C00001', 'image', 'yamatji', 'Digital Vault', 'yamatji', 'public', '2024-01-11 10:00:00', 'U00001');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0003', 'IT0003', 'Rainbow Serpent',
'A powerful depiction of the Rainbow Serpent, one of the most widely known ancestral beings in Aboriginal mythology, shown moving across the landscape creating rivers and valleys.',
'The Rainbow Serpent is a creator being central to Walpiri spiritual beliefs. This artwork contains sacred knowledge and should be viewed with cultural sensitivity and respect.',
'present', 'Restricted to community members', '2023-03-10 11:00:00', 'C00002', 'image', 'walpiri', 'Secure Archive', 'walpiri', 'restricted', '2024-01-12 10:00:00', 'U00002');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0004', 'IT0004', 'Rainbow Turtle',
'An artwork depicting a turtle adorned with rainbow colours, symbolising longevity, wisdom and the connection between water and land in Aboriginal cosmology.',
'Among the Noongar people, the turtle holds significance as a totem animal representing patience and ancient wisdom. The rainbow colouring reflects its spiritual nature as a messenger between worlds.',
'absent', 'Open access', '2023-04-05 09:30:00', 'C00001', 'video', 'noongar', 'Digital Vault', 'noongar', 'public', '2024-01-13 10:00:00', 'U00001');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0005', 'IT0005', 'Sacred Stone',
'A depiction of a sacred stone formation, rendered in ochre tones, representing a significant ceremonial site used for generations by traditional custodians.',
'Sacred stones hold deep ceremonial significance for the Pintupi people. This image documents a site of spiritual importance and is restricted to those with appropriate cultural authority.',
'present', 'Restricted to elders and community custodians', '2023-05-12 14:00:00', 'C00002', 'image', 'pintupi', 'Secure Archive', 'pintupi', 'restricted', '2024-01-14 10:00:00', 'U00002');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0006', 'IT0006', 'Seven Sisters',
'An artwork depicting the Seven Sisters Dreaming story, one of the oldest and most widespread stories across Aboriginal Australia, showing the sisters journeying across the night sky.',
'The Seven Sisters story is one of the most sacred and widely shared narratives in Aboriginal culture. This work documents the Yamatji interpretation of the story and contains knowledge of significant spiritual importance.',
'present', 'Restricted to initiated community members', '2023-06-18 10:00:00', 'C00002', 'image', 'yamatji', 'Secure Archive', 'yamatji', 'restricted', '2024-01-15 10:00:00', 'U00002');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0007', 'IT0007', 'Symbols and Dots',
'A traditional dot painting featuring a rich vocabulary of symbols commonly used in Western Desert art, including concentric circles, straight lines and U-shapes representing people and places.',
'This artwork documents the visual language of the Pintupi people. Each symbol carries specific meaning within the Dreaming narrative system and reflects the knowledge passed down through generations of artists.',
'absent', 'Open access', '2023-07-22 09:00:00', 'C00001', 'image', 'pintupi', 'Digital Vault', 'pintupi', 'public', '2024-01-16 10:00:00', 'U00001');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0008', 'IT0008', 'Three Valleys',
'A landscape artwork depicting three sacred valleys rendered in traditional earth tones, capturing the spiritual significance of the geography as understood through the Dreaming.',
'For the Walpiri people, valleys and waterways are living parts of the Dreaming landscape. This artwork maps three spiritually significant valleys and the stories associated with each.',
'absent', 'Open access', '2023-08-30 11:00:00', 'C00001', 'document', 'walpiri', 'Digital Vault', 'walpiri', 'public', '2024-01-17 10:00:00', 'U00001');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0009', 'IT0009', 'Time Out Koala',
'A contemporary Aboriginal artwork depicting a koala in a restful pose, blending traditional dot painting techniques with a modern subject to reflect the ongoing relationship between people and native animals.',
'Among Noongar communities, native animals such as the koala are considered important parts of the natural and spiritual world. This work reflects the continuing tradition of depicting animal relationships in art.',
'absent', 'Open access', '2023-09-14 13:00:00', 'C00001', 'audio', 'noongar', 'Digital Vault', 'noongar', 'public', '2024-01-18 10:00:00', 'U00001');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0010', 'IT0010', 'Water Stories',
'An artwork capturing the importance of water in desert survival and spirituality, depicting waterholes, rain and rivers through traditional symbols and flowing patterns.',
'Water holds profound spiritual and practical significance for the Pintupi people of the Western Desert. This work encodes knowledge of water sources and the ceremonial responsibilities associated with their custodianship.',
'absent', 'Open access', '2023-10-05 09:00:00', 'C00001', 'image', 'pintupi', 'Digital Vault', 'pintupi', 'public', '2024-01-19 10:00:00', 'U00001');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0011', 'IT0011', 'Woven Basket',
'A photograph of a traditionally woven basket crafted using techniques passed down through generations, demonstrating the skill and knowledge involved in fibre art traditions.',
'Basket weaving is an important cultural practice among Yamatji women, carrying knowledge of plant materials, weaving patterns and the social contexts in which these objects are made and used.',
'absent', 'Open access', '2023-11-10 10:00:00', 'C00001', 'document', 'yamatji', 'Digital Vault', 'yamatji', 'public', '2024-01-20 10:00:00', 'U00001');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0012', 'IT0012', 'Baby Serpent',
'An artwork depicting a young Rainbow Serpent moving through the landscape, representing the continuation and renewal of creation stories across generations.',
'This image documents the beginning of the Rainbow Serpent story as told by Walpiri elders. It represents the passing of sacred knowledge to younger generations and contains elements of restricted ceremonial knowledge.',
'present', 'Restricted to community members', '2023-12-01 11:00:00', 'C00002', 'audio', 'walpiri', 'Secure Archive', 'walpiri', 'restricted', '2024-01-21 10:00:00', 'U00002');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0013', 'IT0013', 'Floral Painting',
'A vibrant artwork blending traditional Aboriginal painting styles with floral motifs, reflecting the deep knowledge of plant life and seasonal patterns held by community members.',
'Plant knowledge is an important part of Noongar cultural heritage. This artwork documents the spiritual and practical relationships between the Noongar people and the flowering plants of their country.',
'absent', 'Open access', '2024-01-08 09:00:00', 'C00001', 'audio', 'noongar', 'Digital Vault', 'noongar', 'public', '2024-01-22 10:00:00', 'U00001');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0014', 'IT0014', 'Kangaroo Song',
'An artwork accompanying a traditional song about the kangaroo, one of the most important animals in Aboriginal Dreaming stories, depicted moving across a dot-painted landscape.',
'The kangaroo holds a central place in Yamatji Dreaming stories and ceremonial life. This work documents the visual component of a traditional song cycle and contains knowledge passed down through oral tradition.',
'absent', 'Open access', '2024-02-14 10:00:00', 'C00001', 'other', 'yamatji', 'Digital Vault', 'yamatji', 'public', '2024-01-23 10:00:00', 'U00001');

INSERT INTO Metadata (metadataID, item_ID, title, description, culturalSummary, warning, restrictions, dateMetadata, collection, format, language, physicalLocation, mob, recordClassification, lastAccessed, lastAccessedBy) VALUES
('MD0015', 'IT0015', 'King Lizard',
'A striking depiction of a goanna or monitor lizard, rendered in bold colours and traditional patterns, representing one of the most significant totemic animals in Western Desert culture.',
'The goanna is a powerful totemic animal for the Pintupi people, featuring prominently in Dreaming stories and ceremonial practice. This artwork encodes knowledge of the animals spiritual significance and its role in the Dreaming landscape.',
'absent', 'Open access', '2024-03-20 11:00:00', 'C00001', 'audio', 'pintupi', 'Digital Vault', 'pintupi', 'public', '2024-01-24 10:00:00', 'U00001');