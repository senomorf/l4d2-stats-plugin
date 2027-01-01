-- Name and mark the official campaigns. The plugin stores a map without the official flag, and under the game's own
-- title, which is an untranslated token (#L4D360UI_CampaignName_C8) for these. The plugin leaves a map that is there alone,
-- so run this once per database, after stats_database.sql (a new container's init folder runs them in name order); running
-- it again changes nothing.
INSERT INTO stats_map_info (mapid, name, chapter_count, flags) VALUES
    ('c1m4_atrium', 'Dead Center', 4, 1),
    ('c2m5_concert', 'Dark Carnival', 5, 1),
    ('c3m4_plantation', 'Swamp Fever', 4, 1),
    ('c4m5_milltown_escape', 'Hard Rain', 5, 1),
    ('c5m5_bridge', 'The Parish', 5, 1),
    ('c6m3_port', 'The Passing', 3, 1),
    ('c7m3_port', 'The Sacrifice', 3, 1),
    ('c8m5_rooftop', 'No Mercy', 5, 1),
    ('c9m2_lots', 'Crash Course', 2, 1),
    ('c10m5_houseboat', 'Death Toll', 5, 1),
    ('c11m5_runway', 'Dead Air', 5, 1),
    ('c12m5_cornfield', 'Blood Harvest', 5, 1),
    ('c13m4_cutthroatcreek', 'Cold Stream', 4, 1),
    ('c14m2_lighthouse', 'The Last Stand', 2, 1)
ON DUPLICATE KEY UPDATE name = VALUES(name), flags = flags | 1;
