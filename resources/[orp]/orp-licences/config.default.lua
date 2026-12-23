-- orp-licences settings. Exam centres work on every map: staff put one where they stand with
-- /exam add <id> [label] and build the driving route with /exam route (see docs/LICENCES.md);
-- both are saved on the server. Centres written here are added, for example:
-- { id = 'dmv', label = 'Driving School', pos = { x = 0, y = 60, z = 0 },
--   route = { { x = 20, y = 60, z = 0 }, { x = 80, y = 60, z = 40 } } }
Config = {
    Centres = {},

    -- Fees are paid from this account: 'cash' or 'bank'
    Account = 'bank',

    -- The exams. kind = the licence in orp-core (its Licenses list). fee is paid when the exam starts and
    -- is not given back. questions = how many questions are asked from the pool, pass = how many must be
    -- right. practical = true: after the theory the candidate drives the centre's route.
    -- retryMinutes = wait after failing.
    Exams = {
        { kind = 'driver',  fee = 500,  questions = 8, pass = 6, practical = true,  retryMinutes = 30 },
        { kind = 'hunting', fee = 300,  questions = 6, pass = 5, practical = false, retryMinutes = 30 },
        { kind = 'weapon',  fee = 1500, questions = 8, pass = 7, practical = false, retryMinutes = 120 },
    },

    -- Minutes to answer the theory, and seconds to drive the route
    TheoryMinutes = 10,
    PracticalSeconds = 300,

    -- The practical only counts from a vehicle, and a checkpoint is reached within this many metres
    RequireVehicle = true,
    CheckpointRadius = 8,

    -- Hours before someone may take an exam again after the police took that licence away; 0 = at once
    RevokedWaitHours = 24,

    -- Show every exam centre on the map and the compass
    Blips = true,

    -- The question pools, per licence kind. a = the answers, right = the number of the right answer.
    Questions = {
        driver = {
            { q = 'A traffic light turns amber as you reach it. What do you do?', a = { 'Speed up', 'Stop if you safely can', 'Honk and drive on' }, right = 2 },
            { q = 'Zombies block the road ahead. What is the safe choice?', a = { 'Ram through at full speed', 'Slow down and find another way', 'Get out and fight' }, right = 2 },
            { q = 'Who may you give a lift in a police car?', a = { 'Anyone who asks', 'Nobody, unless you are police', 'Only friends' }, right = 2 },
            { q = 'You hit another vehicle. What now?', a = { 'Drive away fast', 'Stop and exchange details', 'Blame the zombies' }, right = 2 },
            { q = 'An ambulance comes up behind you with lights on. What do you do?', a = { 'Make room and let it pass', 'Race it', 'Brake hard in front of it' }, right = 1 },
            { q = 'What do you need to drive a car in the city?', a = { 'A driver licence', 'A shotgun', 'Nothing' }, right = 1 },
            { q = 'Your fuel is almost empty at night. What is smart?', a = { 'Drive into the wasteland', 'Refuel at a station before leaving town', 'Hope for the best' }, right = 2 },
            { q = 'Where do you park?', a = { 'In the middle of the road', 'Where you do not block others', 'On the sidewalk at the hospital entrance' }, right = 2 },
            { q = 'A police officer signals you to stop. What do you do?', a = { 'Stop at a safe place', 'Drive faster', 'Turn off your lights' }, right = 1 },
            { q = 'What does a solid white line between lanes mean?', a = { 'You may not cross it', 'Overtake here', 'Park here' }, right = 1 },
            { q = 'You had a lot to drink. Can you drive?', a = { 'Yes, slowly', 'No', 'Only at night' }, right = 2 },
            { q = 'When do you use your horn?', a = { 'To greet friends all the time', 'To warn of danger', 'At zombies for fun' }, right = 2 },
        },
        hunting = {
            { q = 'What may you hunt with a hunting licence?', a = { 'Wild animals', 'Other players', 'Farm animals of a neighbour' }, right = 1 },
            { q = 'Before you shoot, you must be sure of...', a = { 'Your target and what is behind it', 'The weather', 'Your score' }, right = 1 },
            { q = 'Where is hunting not allowed?', a = { 'In the forest', 'Inside the city limits', 'In the snow' }, right = 2 },
            { q = 'A wounded animal runs off. What do you do?', a = { 'Follow it and end its suffering', 'Leave it', 'Shoot wildly after it' }, right = 1 },
            { q = 'What do you carry your bow or rifle like in town?', a = { 'Away and not aimed at anyone', 'Aimed at people', 'Loaded and pointed forward' }, right = 1 },
            { q = 'You see a person in the bushes where you hunt. What do you do?', a = { 'Hold fire', 'Shoot to scare them', 'Shoot, it may be a deer' }, right = 1 },
            { q = 'Can you sell meat from your hunt?', a = { 'Yes, to shops that buy it', 'Never', 'Only to the police' }, right = 1 },
            { q = 'Who checks hunting licences?', a = { 'The police', 'The trader cat', 'Nobody' }, right = 1 },
        },
        weapon = {
            { q = 'When may you draw a weapon in public?', a = { 'To defend a life', 'To look tough', 'When you are bored' }, right = 1 },
            { q = 'How do you store a firearm at home?', a = { 'Locked away, out of reach of others', 'On the kitchen table', 'Loaded under the pillow' }, right = 1 },
            { q = 'A police officer asks for your weapon licence. What do you do?', a = { 'Show it calmly', 'Run', 'Draw your weapon' }, right = 1 },
            { q = 'May you lend your licensed weapon to a friend without a licence?', a = { 'No', 'Yes', 'Only on weekends' }, right = 1 },
            { q = 'You are drunk. May you carry a weapon?', a = { 'No', 'Yes, if it is holstered', 'Only a small one' }, right = 1 },
            { q = 'What is the first rule of weapon handling?', a = { 'Treat every weapon as loaded', 'Always keep your finger on the trigger', 'Point it at whatever you look at' }, right = 1 },
            { q = 'Where may you not carry a weapon?', a = { 'In the hospital and the police station', 'In your own house', 'In the wasteland' }, right = 1 },
            { q = 'You see someone commit a crime. What is your job?', a = { 'Call the police and stay safe', 'Shoot them', 'Chase them through town' }, right = 1 },
            { q = 'Can the police take your weapon licence away?', a = { 'Yes', 'No, it is for life', 'Only the mayor can' }, right = 1 },
            { q = 'You want to practise shooting. Where?', a = { 'Far outside town, away from people', 'In the city park', 'From your balcony' }, right = 1 },
        },
    },
}
