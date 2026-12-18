-- orp-taximeter settings. The fare is an invoice from orp-billing, so the job also needs a line in
-- orp-billing's BillingJobs (taxi has one by default, at most 1000 per invoice).
Config = {
    -- The job that drives taxis, and whether the driver must be on duty
    Job = 'taxi',
    RequireDuty = true,

    -- Fare = BaseFare + PerKm for every kilometre driven, at most MaxFare
    BaseFare = 20,
    PerKm = 40,
    MaxFare = 1000,

    -- With more passengers, each pays an equal part of the fare (true) or the full fare (false)
    SplitFare = true,

    -- How often the meter reads the taxi's position, in seconds. A jump faster than MaxSpeed
    -- (metres per second) between two readings is not counted.
    SampleSeconds = 5,
    MaxSpeed = 60,
}
