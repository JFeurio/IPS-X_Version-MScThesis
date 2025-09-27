extensions[GIS]

;...define global variables..........................................................................
globals [
  attractiveness-expiry  ; Number of trees that became unattractive for beetles due to too much time passed since successful infestation

  base-day               ; Base Day used to calculate detection cycles
  b_airline              ; List of bark beetles' bee line distances between their source and final destination
  b_flightdist           ; List of flight distances of beetles
  b_traveldist           ; List of travel distances (flight and wind-driven) of beetles
  beetle_dispersing      ; Number of beetles currently dispersing
  beetle_emerged         ; Total number of beetles emerged from source
  beetle_infesting       ; Number of beetles successfully infesting
  beetle_killed          ; Number of beetles that died attacking a tree
  beetle_killed_manag    ; Number of beetles that died due to removal of host tree
  beetle_locked          ; Number of beetles locked through detention devices
  beetle_lost            ; Number of beetles moved out of the world
  beetle_percentsucc     ; Percentage of successful beetles (from total beetles emerged)
  beetle_sisterbrood     ; Number of beetles that performed the sister brood (dispersed again after x days)
  beetle_starved         ; Number of starved beetles
  beetle_staying         ; Number of beetles staying on trees
  cluster-centers        ; Stores all cluster center patches
  cluster-size           ; Size distribution of clusters of source trees
  connectivity           ; Distance of the closest neighbouring source cluster global list
  day                    ; Current day number starting from April 1st
  detection_runs         ; Maximum number of detection runs to execute
  development-delay      ; Beetle development time in days
  device                 ; All patches containing detention devices (e.g., pheromone trap): infestlev 4, primattract 0, secattract device-attract, nmin 0
  diffusionrate          ; Maximum distance volatiles are capable of traveling
  export-raster          ; Data to store as ASC raster file
  generations            ; Number of beetle generations
  host                   ; All infested spruce trees
  infestedtree           ; All infested trees (without removing trees when switching from one generation to the next)
  initial-beetle-source  ; All initial beetle source trees
  infest-dist            ; Flight distance of all beetles infesting
  management-days        ; List of days on which management occurred
  management-executed-today? ; Flag to check if management already happened today
  management-triggered   ; Number of management cycles
  max_airline           ; Maximum bark beetle bee line distance between their source and final destination
  max-delay              ; Maximum delay before beetle flight
  max_distance_host     ; Maximum infestation distance (infested trees)
  max_flightdist_inf    ; Maximum dispersal distance (infesting beetle distance)
  max_traveldist        ; Maximum travel distance (flight and wind-driven) of beetles
  min-delay              ; First day of beetle flight
  moveangle              ; Angle from which the heading is chosen during undirected beetle flight
  n_detection_runs       ; Current number of detection runs executed so far
  ngeneration            ; Current generation number dispersing
  nhost                  ; Number of trees infested
  nhost_se               ; Number of host trees seasonend
  ninfestedtree_se       ; Number of infestedtrees seasonend
  ninfestedtree          ; Number of infestedtrees
  ntrees                 ; Total number of trees
  not-successful-detections ; Number of not successful detections
  perceptdist            ; Distance within which beetles perceive volatiles
  probability-list       ; List to store the probabilities while detecting infested trees
  removed-trees          ; Number of trees removed by management measures
  sdheight-dec           ; Standard deviation of height of deciduous trees (in meters)
  sdheight-spruce        ; Standard deviation of height of spruce trees (in meters)
  season-end             ; Day which defines the end of the season/simulation based on climate
  season-start           ; Day of the beginning of the season
  simulation-end-date        ; Day of the end of the simulation
  simulation-end-calculated? ; Flag to check if the end of the simulation has been calculated
  sisterbrood-delay      ; Delay after which beetles start to begin sister brood
  sisterbrood_infesting_count  ; Tracks the number of beetles successfully infesting after sisterbrood
  source                 ; All patches containing a beetle source
  spotdiameter-patches   ; Diameter of deciduous tree spots (in number of patches)
  successful-detections  ; Number of successful detections
  swarming               ; Number of days which beetles swarm out of a tree
  total-prevented-beetles; Total number of beetes prevented to emerge due to tree removal
  total-removed-volume   ; Total volume of removed trees
  tree-removal-exec      ; Number of tree removal runs
  tree-removal-executed-today ; Daily flag for tree removal
  vol_damaged            ; Total volume of damaged spruces (in solid cubic meters)
  vol_damaged_se         ; Total volume of damaged spruces (in solid cubic meters) at the end of the season
  vol_damaged_inf        ; Total volume of damaged spruces / infestedtree (in solid cubic meters)
  vol_damaged_inf_se     ; Total volume of damaged spruces / infestedtree (in solid cubic meters) at the end of the season
  vol_spruce             ; Total volume of spruces (in solid cubic meters)
  vol_spruce_se          ; Total volume of spruces (in solid cubic meters) at the end of the beetle season
  waiting-tree           ; All spruce trees with waiting beetles on them
]

;...define properties of patches.....................................................................
patches-own [
  already-uninteresting  ; Boolean to indicate if the patch/tree has become uninteresting for beetles due to too much time passed since successful infestation
  checked-but-not-detected? ; Boolean to indicate if the patch has been checked but the infestation was not detected
  delay                  ; Defines how long the first beetle flight wave is delayed (in days); assigned randomly between 0 and a chosen value
  dbh                    ; Diameter at breast height (DBH) of the tree
  detected?              ; Boolean to indicate if the infested tree has been detected
  detected-and-removed   ; Boolean to indicate if detected infested tree have already been removed from the forest stand
  fh                     ; Form height, calculated as height multiplied by form factor (volume of tree stem in ratio to a cylinder)
  height                 ; Height of the tree in meters
  infestday              ; Day of infestation
  infestlev              ; Infestation level of the tree: 0 = non-infested, 1 = infested, 2 = fully occupied, 3 = non-susceptible, 4 = detention device
  local-speed            ; Calculated wind speed on the patch
  neighbor-height        ; Mean height of neighboring trees
  nearest-cluster-dist   ; Distance of closest neighbouring cluster
  ninf                   ; Number of beetles infesting a tree
  nlock                  ; Number of beetles locked through a detention device
  nmax                   ; Upper threshold: maximum number of beetles possible for infestation, depending on tree size
  nmin                   ; Lower threshold: minimum number of beetles necessary for infestation, depending on primary attractiveness
  nstart                 ; Maximum number of beetles possible to start their dispersal flight, depending on tree size
  nstay                  ; Number of beetles staying at a tree
  primattract            ; Primary attractiveness of the tree
  roughness              ; Calculated roughness of the patch
  secattract             ; Secondary attractiveness of the tree
  spruce-neighbors       ; Number of neighboring spruce patches
  totalattract           ; Total attractiveness of the tree
  tree                   ; Indicator if the patch is depicting a tree: 0 = no, 1 = yes
  tree_infestdist        ; Net distance of trees infested or fully occupied from the nearest beetle source
  treespecies            ; Tree species: 1 = spruce, 2 = deciduous tree
  vol                    ; Volume of the tree
  wave-count             ; Counts how many flight waves each beetle source has produced so far
  tree-generation        ; Tracks the generation of beetles emerging from this tree (e.g., "P-tree", "F1-tree")
]

;... define breeds...................................................................................
breed [beetles beetle]
breed [volatiles volatile]

;...define properties of beetles.....................................................................
beetles-own [
  airline                ; Bee line distance between source and final destination
  driftdist              ; Distance driven by wind
  efficiency             ; Efficiency of using energy (calculated as 1 / consumption rate)
  energy                 ; Current energy level of the beetle
  flightdist             ; Flight distance from source to the actual point
  origin                 ; Location of the beetle's source tree
  starttime              ; Tick of the start time
  status                 ; Status of beetle: dispersing, staying, or infesting
  staytime               ; Time which beetles with "staying" status remain at a tree
  t_dispers              ; Time step counter during flight
  traveldist             ; Total distance traveled over ground (flight distance + wind-driven distance)
  sisterbrood-performed  ; True if the beetle has already performed a sister brood
  sisterbrood-status     ; Sisterbrood status of the beetle: waiting, dispersing or infesting
  start-infest-day       ; Day of the Beginning of the infestation
  max-energy             ; Variable to save the maximum energy of a beetle (used in sister brood waiting process)
  beetle-generation      ; Tracks the generation of the beetle (e.g., "P", "F1")
]

;...define properties of volatiles...................................................................
volatiles-own [
  driftdist              ; Distance traveled by wind
  flightdist             ; Distance the volatile flew during diffusion movement
  origin                 ; Source patch ID
  traveldist             ; Total distance traveled over ground (flight distance + drift distance)
  voattract              ; Total attractiveness of the source tree at the time of release
]

;...startup message....................................................................................
to startup
  user-message "To optimize the view, please press Ctrl and the dash (-) key (next to the period key) twice to zoom out and see the full interface."
end

;...general setup....................................................................................
to setup
  clear-all ; Clear everything (all beetles, trees, links, and sets)
  reset-ticks ; Reset the tick counter to zero

  set infestedtree no-patches ; Clear agent-set for infested trees
  set initial-beetle-source no-patches ; Clear agent-set for initial beetle sources
  set host no-patches ; Clear agent-set for host trees
  set waiting-tree no-patches ; Clear agent-set for waiting trees
  set source no-patches ; Clear agent-set for source trees
  set device no-patches ; Clear agent-set for device patches
  set b_airline (list) ; Clear the list for beetles' bee line distances
  set b_traveldist (list) ; Clear the list for beetles' travel distances
  set b_flightdist (list) ; Clear the list for beetles' flight distances
  setup-climate ; Initialize climate settings
  set day season-start ; Initialize the day to the start of beetle activity based on climate
  set ngeneration 0 ; Set the generation counter to 0
  set connectivity [] ; Initialize list for nest distances
  ask patches [ set nearest-cluster-dist 1e9 ] ; High value used in calculation process of the nest distances
  set beetle_infesting 0      ; Initialize infesting beetles counter
  set beetle_dispersing 0     ; Initialize dispersing beetles counter
  set beetle_killed 0         ; Initialize killed beetles counter
  set beetle_sisterbrood 0    ; Initialize sister brood beetles counter
  set beetle_killed_manag 0    ; Initialize killed beetles by removing trees counter
  set attractiveness-expiry 0 ; Initialize the variable tracking if trees become unattractive due to time since infestation
  set removed-trees 0         ; Initialize the variable to store the number of trees removed by management measures
  set management-triggered 0 ; Initialize the management trigger count to zero
  set successful-detections 0 ; Initialize the count of successful detections to zero
  set management-days [] ; Initialize an empty list to track days of management activities
  set probability-list [] ; Initialize an empty list to track detection probabilities
  set total-prevented-beetles 0 ; Initialize count of beetles prevented from emerging due to tree removal
  set total-removed-volume 0 ; Initialize the total volume of removed trees
  set tree-removal-exec 0 ; Initialize count of tree removal executions
  set vol_spruce 0 ; Initialize the total volume of spruce trees in the simulation
  set nhost 0 ; Initialize count of currently infested host trees
  set ninfestedtree 0 ; Initialize count of total infested trees
  set vol_damaged 0 ; Initialize the total volume of damaged spruce trees
  set vol_damaged_inf 0 ; Initialize the total volume of damaged spruce per infested tree
  set beetle_percentsucc 0 ; Initialize the percentage of beetles successfully infesting trees
  set nhost_se 0 ; Initialize count of host trees at season end
  set ninfestedtree_se 0 ; Initialize count of infested trees at season end
  set vol_damaged_se 0 ; Initialize the total volume of damaged spruce trees at season end
  set vol_damaged_inf_se 0 ; Initialize the total volume of damaged spruce per infested tree at season end
  set n_detection_runs 0 ; Initialize count of detection runs executed
  set simulation-end-date 0 ; Initialize the simulation end date
  set simulation-end-calculated? false ; Initialize the flag to check if the simulation end date is calculated
  set tree-removal-executed-today false ; Initialize the flag to track whether tree removal was executed today
  set management-executed-today? false ; Initialize the flag to track whether management was executed today
  set moveangle 45 ; Set the beetles' movement angle to 45 degrees
  set perceptdist 3 ; Set the beetles' perception distance to 3 meters
  set diffusionrate 12 ; Set the diffusion rate for volatiles to 12 meters
  set sdheight-spruce (sd-spruce / 100) * meanheight-spruce ; Calculate the standard deviation of height for spruce trees in meters
  set sdheight-dec (sd-dec / 100) * meanheight-dec ; Calculate the standard deviation of height for deciduous trees in meters

  ifelse seed = 0 [
    ; If seed is 0, let the seed be completely random
  ][
    random-seed seed ; Set the random seed to a given value
  ]

  create-environment ; Create the forest stand and assign patch variables
  distribute-source-trees ; Place beetle source trees
  draw-plots ; Draw initial plots

  ifelse seed = 0 [
    ; Do nothing if seed is 0 (completely random)
  ][
    random-seed new-seed ; Set the random seed to a new value for different dispersal and infestation patterns for each run
  ]

  ask patches [
    set detected? false ; Initialize detection status of trees to false
    set detected-and-removed false ; Initialize status of trees removed after detection to false
    set checked-but-not-detected? false ; Initialize status of trees checked but not detected to false
  ]

  ask source [
    set initial-beetle-source (patch-set initial-beetle-source self) ; Add initial source trees to the agent set of initial-beetle-source
  ]

  set base-day delay-of-management-measurements + (1 + random 28) ; Choose a random day within 4 weeks


end

;...running processes................................................................................
to go

  handle-day-start ; Handles day initialization and spawns beetles from sources if it's the start of the simulation

  if (winter-management = true) and (day = season-start) and (ticks = 0) [
  print "Winter management tasks triggered."
  check-management ; Run detection and removal tasks once
  to-cut-infested-and-detected-trees
]

  tick ; Advance the simulation clock by one tick

  daily-updates ; Handle daily updates, increment the day counter, and spawn beetles from sources

    ; Check if the active season has ended
  if (day >= season-end) [
    calculate-results-seasonend
    ; Stop all beetle and tree activities (but continue management tasks)
    ask beetles [ die ]
    ask patches with [infestlev = 1 or infestlev = 2 or infestlev = 3] [
      set wave-count 0 ; Stop trees from emitting new beetle waves
    ]
  ]


; Generational progression procedure
if (day < season-end) [
  ; Check if there are any sources before calculating the mean
  if any? source [
    if ((mean [wave-count] of source) = swarming) [

      ; Check if all beetles finished dispersing or staying
      if (count beetles with [status = "dispersing" and sisterbrood-performed = false] = 0) and
      (count beetles with [status = "staying" and sisterbrood-performed = false] = 0) [

        ; Increment the generation counter
        draw-plots
        set ngeneration (ngeneration + 1)

        ; Adjust development delay based on generation and climate
        if climate = "warm" [
          if ngeneration = 1 [ set development-delay 56 ]  ; 8 weeks
          if ngeneration = 2 [ set development-delay 49 ]  ; 7 weeks
          if ngeneration = 3 [ set development-delay 42 ]  ; 6 weeks
        ]

        if climate = "moderate" [
          if ngeneration = 1 [ set development-delay 70 ]  ; 10 weeks
          if ngeneration = 2 [ set development-delay 56 ]   ; 8 weeks
        ]

        if climate = "cold" [
          set development-delay 91  ; 13 weeks for cold climate
        ]

        ; Update source and host patches
        ask source [
          set source (source with [self != myself])  ; Remove old sources from the agent set source
        ]
        ask host [
          if ngeneration = 2 [ set pcolor violet ]  ; Color for 2nd generation
          if ngeneration = 3 [ set pcolor sky ]     ; Color for 3rd generation
          set wave-count 0                          ; Reset the wave count
          set delay (infestday + development-delay) ; Set the development delay based on infestation day
          set primattract 0                         ; Reset primary attractiveness
          set secattract 0                          ; Reset secondary attractiveness
          set totalattract 0                        ; Reset total attractiveness
          set source (patch-set source self)        ; Add current patch to the source set
          set host (host with [self != myself])     ; Remove current patch from the host set
          set infestlev 3                           ; Set infestation level as not susceptible
        ]
      ]
    ]
  ]
]


  spawn-volatiles ; Detention devices and host trees spawn volatiles
  move-volatiles ; Volatiles drift with the wind and perform diffusion movement
  manage-beetles ; Manage beetles (dispersing, staying, and sisterbrood behavior)
  update-tree-attractiveness ; Update tree attractiveness based on beetle activity

  ask waiting-tree [
    tree-defense ; Perform tree-sided infestation procedure
  ]

   check-management-tasks ; Run management tasks if enabled and check for delays
  check-delay-function ; Check and apply any delays in the simulation process
  check-simulation-end ; Verify if the simulation should end based on predefined conditions

  ; Check if the current day surpasses the simulation end date
  if day >= simulation-end-date [
    print "Simulation end triggered" ; Log message indicating the simulation has ended
    calculate-results-simulationend ; Compute and finalize results before stopping
    stop ; Terminate the simulation
  ]
end

to check-management-tasks
  if management-enabled and not management-executed-today? [

    if (day >= base-day) and ((day - base-day) mod management-frequency = 0) [

      if n_detection_runs < detection_runs [ ; Ensure we don't exceed the detection run limit
        check-management ; Run management tasks
        set n_detection_runs n_detection_runs + 1 ; Increment detection run counter
      ]
    ]

    ;Ensure the task is only executed once today
    set management-executed-today? true
  ]
end

to check-simulation-end
  ; Ensure the simulation end date is only calculated once
  if not simulation-end-calculated? [
    ; Dynamically calculate the simulation end date
    let last-management-day base-day + ((max (list 0 (detection_runs - 1))) * management-frequency)
    set simulation-end-date last-management-day + tree-cutting-delay + 1

    ; Update the flag to indicate this block has been executed
    set simulation-end-calculated? true
  ]
end

; Handles day initialization and spawns beetles from sources if the day is appropriate
to handle-day-start
  if day = season-start and ticks = 0 [
    ; Ensure the correct initialization of the simulation day
    set min-delay (min [delay] of source) ; Calculate the first flight wave day
    if min-delay > season-start [
      set day min-delay ; Adjust the day to the earliest beetle activity if needed
    ]
    repeat (day - season-start) [draw-plots] ; Update plots for the period between season start and beetle activity
    ask source [
      if (day >= [delay] of self) and (day < season-end) [
        spawn-beetles ; Spawn beetles from the source
      ]
    ]
  ]
end

; Handles daily updates, spawns beetles from sources, and updates plots
to daily-updates
  ifelse ticks mod 200 = 0 [
    set tree-removal-executed-today false ; Reset the tree removal flag
    set management-executed-today? false ; Reset the management executed flag
    set day day + 1 ; Increment the day counter
    ask source [
      if (day >= [delay] of self) and (day < season-end) [
        spawn-beetles ; Spawn beetles from the source
      ]
    ]
    draw-plots ; Update plots for the new day
  ][
    set management-executed-today? true] ;Flag for safety
end

; Manages beetles that are dispersing, staying, and performing sisterbrood
to manage-beetles
  ; Handle sister brood beetles that are waiting to perform their second dispersal
  ask beetles with [sisterbrood-status = "waiting"] [
    if (day - start-infest-day) >= sisterbrood-delay [
      perform-sisterbrood ; Perform sister brood dispersal
    ]
  ]

  ask beetles [
    ; Handle dispersing beetles
    if (status = "dispersing") [
      move-beetles ; Move all dispersing beetles
      if ([totalattract] of patch-here - energy) >= 0 [
        try-to-infest ; Attempt to infest the current patch
      ]
    ]

    ; Check for beetles transitioning from dispersing to infesting due to sisterbrood
    if (sisterbrood-status = "dispersing" and status = "infesting") [
      set sisterbrood-status "infesting" ; Flag beetle as successfully performing sisterbrood
      set sisterbrood_infesting_count (sisterbrood_infesting_count + 1) ; Increment the counter
    ]

    ; Handle staying beetles
    if (status = "staying") [
      set staytime (staytime + 1) ; Increment staytime
      if staytime >= var_stay [
        set beetle_killed (beetle_killed + 1) ; Increment killed counter
        set beetle_staying (beetle_staying - 1) ; Decrement staying counter
        ask patch-here [
          set nstay (nstay - 1) ; Decrement staying counter on the patch
        ]
        die ; Remove the beetle
      ]
    ]
  ]
end

; Updates tree attractiveness based on staying and infesting beetles, and handles trees becoming unattractive after x days
to update-tree-attractiveness
  if day >= decay [
    attractiveness-expired
  ]

  ; Updates tree attractiveness based on staying and infesting beetles
  ask host [
    set secattract ((0.1 * nstay) + ninf) ; Update secondary attractiveness
    set totalattract (primattract + secattract) ; Calculate total attractiveness
    if ninf >= nmax [ ; If capacity is reached
      set totalattract 0 ; Reset attractiveness
      set infestlev 2 ; Mark tree as fully occupied
    ]
  ]
end

to check-delay-function
  if not tree-removal-executed-today [ ; Ensure tree removal only runs once per day
    ; Calculate the first removal day based on the base day and tree-cutting delay
    let removal-day base-day + tree-cutting-delay

    ; Iterate dynamically to calculate the next removal day for each detection run
    let scheduled-day removal-day
    while [scheduled-day <= day] [
      if day = scheduled-day [
        to-cut-infested-and-detected-trees ; Execute tree removal
        set tree-removal-executed-today true ; Mark removal as executed for today
      ]
      set scheduled-day scheduled-day + management-frequency ; Increment to the next removal day
    ]
  ]
end

; Function(s) to find or not find infested or occupied trees based on the probability of detection.
; If the tree is found, it will be removed in x days based on the configuration of the cutting trees delay.

; The check-management procedure iterates over all patches in the world.
; For each patch, it checks whether the patch is found or not based on the calculated probability of detection.
; If the patch is found, it gets flagged as detected.
to check-management
  ; Increment the total management triggers count
  set management-triggered (management-triggered + 1)

  ; Create the list entry for the management-days list to use in another function
  set management-days lput day management-days

  ; Combine infestedtree and initial-beetle-source into a single agentset
  let combined-agentset (patch-set infestedtree initial-beetle-source)

  ; Check each infested tree for detection
  ask combined-agentset [
    let method management-method ; Get the current management method
    if method != "" [
      let probability 0

      ; Set fixed probability for initial-beetle-source trees, otherwise use management method
      ifelse member? self initial-beetle-source [
        set probability 0.5 ; Fixed probability for initial-beetle-source
      ] [
        ; Set probability based on management-method for non-initial-beetle-source trees
        if method = "terrestrial" [
          set probability probability-terrestrial ; Set probability for terrestrial method
        ]
        if method = "terrestrial with dogs" [
          set probability probability-terrestrialdogs ; Set probability for terrestrial method with dogs
        ]
        if method = "remote sensing" [
          set probability probability-remotesensing ; Set probability for remote sensing method
        ]
      ]

      ; Detection process with adjusted probability
      let random-number random-float 1 ; Generate a random number between 0 and 1
      ifelse random-number < probability [
        ; Flag the patch as detected if probability condition is met
        if not detected? [
          set detected? true
          set successful-detections successful-detections + 1
          set probability-list lput probability probability-list ; Store the probability in the list
        ]
      ][
        if not checked-but-not-detected? [
          set checked-but-not-detected? true ; Flag as checked but not detected
          set not-successful-detections not-successful-detections + 1
        ]
      ]
    ]
  ]

  ; Detect neighboring infested trees if the method is "remote sensing"
  ask infestedtree with [detected? = true and management-method = "remote sensing"] [
    ; Identify neighboring patches within a radius of 1 that are infested but not yet detected
    let neighboring-patches patches in-radius 1 with [(infestlev = 1 or infestlev = 2) and detected? = false]

    ask neighboring-patches [
      let probability probability-terrestrial ; Set probability for detection using the terrestrial method
      let random-number random-float 1 ; Generate a random number between 0 and 1

      ; Check if the random number is less than the probability
      if random-number < probability [
        set detected? true ; Mark the patch as detected
        set successful-detections successful-detections + 1 ; Increment the count of successfully detected patches
        set pcolor yellow ; Change patch color to yellow to indicate detection
      ]
    ]
  ]
end

to to-cut-infested-and-detected-trees
; Combine infestedtree and initial-beetle-source into a single agentset
  let combined-agentset (patch-set infestedtree initial-beetle-source)
  ; Iterate over all detected hosts
  ask combined-agentset with [detected? = true and detected-and-removed = false] [

    ; Calculate the remaining waves and prevented beetles before removing the tree
    let remaining-waves (swarming - wave-count)
    let prevented-beetles round (remaining-waves * (nstart / swarming))

    ; Update the total number of beetles prevented from emerging
    set total-prevented-beetles (total-prevented-beetles + prevented-beetles)

    ; Track the volume of the tree being removed
    set total-removed-volume (total-removed-volume + vol)

    ; Kill all beetles that are infesting this tree
    ask beetles-here with [status = "infesting"] [
      set beetle_infesting (beetle_infesting - 1) ; Decrease the infesting beetle count
      set beetle_killed_manag (beetle_killed_manag + 1) ; Increase the killed beetle count
      die ; Remove the beetle from the simulation
    ]

    ; Tree removal steps
    set host other host ; Remove felled trees from hosts
    set infestedtree other infestedtree ; Remove felled trees from infested trees
    set source other source ; Remove felled trees from source trees
    set pcolor pink ; Set patch color to pink
    set primattract 0 ; Reset primary attractiveness to 0
    set secattract 0 ; Reset secondary attractiveness to 0
    set totalattract 0 ; Reset total attractiveness to 0
    set infestlev 3 ; Make cut trees "invisible" to beetles
    set removed-trees removed-trees + 1 ; Update the number of removed trees
    set wave-count swarming ; Reset wave count for swarming to ensure that no more beetles emerge from the tree
    set detected-and-removed true ; Flag the patch as detected and removed
  ]

  set  tree-removal-exec (tree-removal-exec + 1) ; Track how often tree removal got executed
end

; Report procedure to calculate the probability of detection for remote sensing method with climate checks
to-report probability-remotesensing
  let timediff (day + 1 - infestday) ; Calculate the time difference since infestation
  let base-probability 0

  ; Check the climate type and adjust probabilities accordingly
  if climate = "warm" [
    ; Warm climate probabilities
    ifelse timediff >= 1 and timediff <= 7 [
      set base-probability 0.1
    ] [
      ifelse timediff >= 8 and timediff <= 14 [
        set base-probability 0.1
      ] [
        ifelse timediff >= 15 and timediff <= 21 [
          set base-probability 0.1
        ] [
          ifelse timediff >= 22 and timediff <= 28 [
            set base-probability 0.2
          ] [
            ifelse timediff >= 29 and timediff <= 35 [
              set base-probability 0.3
            ] [
              ifelse timediff >= 36 and timediff <= 42 [
                set base-probability 0.6
              ] [
                ifelse timediff >= 43 and timediff <= 49 [
                  set base-probability 0.7
                ] [
                  ifelse timediff >= 50 and timediff <= 56 [
                    set base-probability 0.8
                  ] [
                    ifelse timediff >= 57 and timediff <= 63 [
                      set base-probability 0.9
                    ] [
                      ifelse timediff >= 64 and timediff <= 70 [
                        set base-probability 0.9
                      ] [
                        ifelse timediff >= 71 and timediff <= 77 [
                          set base-probability 0.9
                        ] [
                          ifelse timediff >= 78 and timediff <= 84 [
                            set base-probability 0.9
                          ] [
                                set base-probability 0.9
                              ]
                            ]
                          ]
                        ]
                      ]
                    ]
                  ]
                ]
              ]
            ]
          ]
        ]
      ]

  if climate = "moderate" [
    ; Moderate climate probabilities
    ifelse timediff >= 1 and timediff <= 7 [
      set base-probability 0
    ] [
      ifelse timediff >= 8 and timediff <= 14 [
        set base-probability 0.1
      ] [
        ifelse timediff >= 15 and timediff <= 21 [
          set base-probability 0.1
        ] [
          ifelse timediff >= 22 and timediff <= 28 [
            set base-probability 0.1
          ] [
            ifelse timediff >= 29 and timediff <= 35 [
              set base-probability 0.1
            ] [
              ifelse timediff >= 36 and timediff <= 42 [
                set base-probability 0.2
              ] [
                ifelse timediff >= 43 and timediff <= 49 [
                  set base-probability 0.3
                ] [
                  ifelse timediff >= 50 and timediff <= 56 [
                    set base-probability 0.6
                  ] [
                    ifelse timediff >= 57 and timediff <= 63 [
                      set base-probability 0.7
                    ] [
                      ifelse timediff >= 64 and timediff <= 70 [
                        set base-probability 0.8
                      ] [
                        ifelse timediff >= 71 and timediff <= 77 [
                          set base-probability 0.9
                        ] [
                          ifelse timediff >= 78 and timediff <= 84 [
                            set base-probability 0.9
                          ] [

                                set base-probability 0.9 ;
                              ]
                            ]
                          ]
                        ]
                      ]
                    ]
                  ]
                ]
              ]
            ]
          ]
        ]
      ]


  if climate = "cold" [
    ; Cold climate probabilities
    ifelse timediff >= 1 and timediff <= 7 [
      set base-probability 0.1
    ] [
      ifelse timediff >= 8 and timediff <= 14 [
        set base-probability 0.1
      ] [
        ifelse timediff >= 15 and timediff <= 21 [
          set base-probability 0.1
        ] [
          ifelse timediff >= 22 and timediff <= 28 [
            set base-probability 0.1
          ] [
            ifelse timediff >= 29 and timediff <= 35 [
              set base-probability 0.1
            ] [
              ifelse timediff >= 36 and timediff <= 42 [
                set base-probability 0.2
              ] [
                ifelse timediff >= 43 and timediff <= 49 [
                  set base-probability 0.3
                ] [
                  ifelse timediff >= 50 and timediff <= 56 [
                    set base-probability 0.6
                  ] [
                    ifelse timediff >= 57 and timediff <= 63 [
                      set base-probability 0.7
                    ] [
                      ifelse timediff >= 64 and timediff <= 70 [
                        set base-probability 0.8
                      ] [
                        ifelse timediff >= 71 and timediff <= 77 [
                          set base-probability 0.9
                        ] [
                          ifelse timediff >= 78 and timediff <= 84 [
                            set base-probability 0.9
                          ] [

                                set base-probability 0.9
                              ]
                            ]
                          ]
                        ]
                      ]
                    ]
                  ]
                ]
              ]
            ]
          ]
        ]
      ]

  ; Dynamic adjustment based on the number of infesting beetles
  let inf_current ninf
  let minimum nmin
  let maximum nmax

  let min-probability (0.2 * base-probability)
  let max-probability base-probability

   ; Calculate the proportion based on minimum and maximum
  let proportion ifelse-value (inf_current < minimum) [
    0
  ] [
    ifelse-value ((inf_current - minimum) / (maximum - minimum) > 1) [
      1
    ] [
      (inf_current - minimum) / (maximum - minimum)
    ]
  ]

  ; Apply the power function with a = 0.3
  let scaled-adjustment (proportion ^ 0.3)

  ; Scale to the desired probability range
  let dynamic-probability (min-probability + (max-probability - min-probability) * scaled-adjustment)

  ; Apply management-quality adjustment
  let adjustment-factor (management-quality / 100)

  report (dynamic-probability * adjustment-factor)
end


; Report procedure to calculate the probability of detection for terrestrial method with climate checks
to-report probability-terrestrial
  let timediff (day + 1 - infestday) ; Calculate the time difference since infestation
  let base-probability 0

  ; Check the climate type and adjust probabilities accordingly
  if climate = "warm" [
    ; Warm climate probabilities
    ifelse timediff >= 1 and timediff <= 7 [
      set base-probability 0.4
    ] [
      ifelse timediff >= 8 and timediff <= 14 [
        set base-probability 0.7
      ] [
        ifelse timediff >= 15 and timediff <= 21 [
          set base-probability 0.7
        ] [
          ifelse timediff >= 22 and timediff <= 28 [
            set base-probability 0.5
          ] [
            ifelse timediff >= 29 and timediff <= 35 [
              set base-probability 0.5
            ] [
              ifelse timediff >= 36 and timediff <= 42 [
                set base-probability 0.6
              ] [
                ifelse timediff >= 43 and timediff <= 49 [
                  set base-probability 0.7
                ] [
                  ifelse timediff >= 50 and timediff <= 56 [
                    set base-probability 0.8
                  ] [
                    ifelse timediff >= 57 and timediff <= 63 [
                      set base-probability 0.8
                    ] [
                      ifelse timediff >= 64 and timediff <= 70 [
                        set base-probability 0.9
                      ] [
                        ifelse timediff >= 71 and timediff <= 77 [
                          set base-probability 0.9
                        ] [
                          ifelse timediff >= 78 and timediff <= 84 [
                            set base-probability 0.9
                          ] [

                                set base-probability 0.9
                              ]
                            ]
                          ]
                        ]
                      ]
                    ]
                  ]
                ]
              ]
            ]
          ]
        ]
      ]

  if climate = "moderate" [
    ; Moderate climate probabilities
    ifelse timediff >= 1 and timediff <= 7 [
      set base-probability 0.4
    ] [
      ifelse timediff >= 8 and timediff <= 14 [
        set base-probability 0.7
      ] [
        ifelse timediff >= 15 and timediff <= 21 [
          set base-probability 0.7
        ] [
          ifelse timediff >= 22 and timediff <= 28 [
            set base-probability 0.5
          ] [
            ifelse timediff >= 29 and timediff <= 35 [
              set base-probability 0.5
            ] [
              ifelse timediff >= 36 and timediff <= 42 [
                set base-probability 0.6
              ] [
                ifelse timediff >= 43 and timediff <= 49 [
                  set base-probability 0.6
                ] [
                  ifelse timediff >= 50 and timediff <= 56 [
                    set base-probability 0.7
                  ] [
                    ifelse timediff >= 57 and timediff <= 63 [
                      set base-probability 0.7
                    ] [
                      ifelse timediff >= 64 and timediff <= 70 [
                        set base-probability 0.8
                      ] [
                        ifelse timediff >= 71 and timediff <= 77 [
                          set base-probability 0.8
                        ] [
                          ifelse timediff >= 78 and timediff <= 84 [
                            set base-probability 0.9
                          ] [

                                set base-probability 0.9
                              ]
                            ]
                          ]
                        ]
                      ]
                    ]
                  ]
                ]
              ]
            ]
          ]
        ]
      ]


  if climate = "cold" [
    ; Cold climate probabilities
    ifelse timediff >= 1 and timediff <= 7 [
      set base-probability 0.4
    ] [
      ifelse timediff >= 8 and timediff <= 14 [
        set base-probability 0.7
      ] [
        ifelse timediff >= 15 and timediff <= 21 [
          set base-probability 0.7
        ] [
          ifelse timediff >= 22 and timediff <= 28 [
            set base-probability 0.5
          ] [
            ifelse timediff >= 29 and timediff <= 35 [
              set base-probability 0.5
            ] [
              ifelse timediff >= 36 and timediff <= 42 [
                set base-probability 0.5
              ] [
                ifelse timediff >= 43 and timediff <= 49 [
                  set base-probability 0.5
                ] [
                  ifelse timediff >= 50 and timediff <= 56 [
                    set base-probability 0.6
                  ] [
                    ifelse timediff >= 57 and timediff <= 63 [
                      set base-probability 0.6
                    ] [
                      ifelse timediff >= 64 and timediff <= 70 [
                        set base-probability 0.7
                      ] [
                        ifelse timediff >= 71 and timediff <= 77 [
                          set base-probability 0.7
                        ] [
                          ifelse timediff >= 78 and timediff <= 84 [
                            set base-probability 0.8
                          ] [

                                set base-probability 0.8
                              ]
                            ]
                          ]
                        ]
                      ]
                    ]
                  ]
                ]
              ]
            ]
          ]
        ]
      ]


  ; Dynamic adjustment based on the number of infesting beetles
  let inf_current ninf
  let minimum nmin
  let maximum nmax

  let min-probability (0.2 * base-probability)
  let max-probability base-probability

  ; Calculate the proportion based on minimum and maximum
  let proportion ifelse-value (inf_current < minimum) [
    0
  ] [
    ifelse-value ((inf_current - minimum) / (maximum - minimum) > 1) [
      1
    ] [
      (inf_current - minimum) / (maximum - minimum)
    ]
  ]

  ; Apply the power function with a = 0.3
  let scaled-adjustment (proportion ^ 0.3)

  ; Scale to the desired probability range
  let dynamic-probability (min-probability + (max-probability - min-probability) * scaled-adjustment)

  ; Apply management-quality adjustment
  let adjustment-factor (management-quality / 100)

  report (dynamic-probability * adjustment-factor)
end

; Report procedure to calculate the probability of detection for dogs method with climate checks
to-report probability-terrestrialdogs
  let timediff (day + 1 - infestday) ; Calculate the time difference since infestation
  let base-probability 0

  ; Check the climate type and adjust probabilities accordingly
  if climate = "warm" [
    ; Warm climate probabilities
    ifelse timediff >= 1 and timediff <= 7 [
      set base-probability 0.5
    ] [
      ifelse timediff >= 8 and timediff <= 14 [
        set base-probability 0.8
      ] [
        ifelse timediff >= 15 and timediff <= 21 [
          set base-probability 0.8
        ] [
          ifelse timediff >= 22 and timediff <= 28 [
            set base-probability 0.8
          ] [
            ifelse timediff >= 29 and timediff <= 35 [
              set base-probability 0.8
            ] [
              ifelse timediff >= 36 and timediff <= 42 [
                set base-probability 0.8
              ] [
                ifelse timediff >= 43 and timediff <= 49 [
                  set base-probability 0.7
                ] [
                  ifelse timediff >= 50 and timediff <= 56 [
                    set base-probability 0.5
                  ] [
                    ifelse timediff >= 57 and timediff <= 63 [
                      set base-probability 0.5
                    ] [
                      ifelse timediff >= 64 and timediff <= 70 [
                        set base-probability 0.4
                      ] [
                        ifelse timediff >= 71 and timediff <= 77 [
                          set base-probability 0.4
                        ] [
                          ifelse timediff >= 78 and timediff <= 84 [
                            set base-probability 0.4
                          ] [
                                set base-probability 0.4
                              ]
                            ]
                          ]
                        ]
                      ]
                    ]
                  ]
                ]
              ]
            ]
          ]
        ]
      ]


  if climate = "moderate" [
    ; Moderate climate probabilities
    ifelse timediff >= 1 and timediff <= 7 [
      set base-probability 0.5
    ] [
      ifelse timediff >= 8 and timediff <= 14 [
        set base-probability 0.8
      ] [
        ifelse timediff >= 15 and timediff <= 21 [
          set base-probability 0.8
        ] [
          ifelse timediff >= 22 and timediff <= 28 [
            set base-probability 0.8
          ] [
            ifelse timediff >= 29 and timediff <= 35 [
              set base-probability 0.8
            ] [
              ifelse timediff >= 36 and timediff <= 42 [
                set base-probability 0.8
              ] [
                ifelse timediff >= 43 and timediff <= 49 [
                  set base-probability 0.7
                ] [
                  ifelse timediff >= 50 and timediff <= 56 [
                    set base-probability 0.5
                  ] [
                    ifelse timediff >= 57 and timediff <= 63 [
                      set base-probability 0.5
                    ] [
                      ifelse timediff >= 64 and timediff <= 70 [
                        set base-probability 0.4
                      ] [
                        ifelse timediff >= 71 and timediff <= 77 [
                          set base-probability 0.4
                        ] [
                          ifelse timediff >= 78 and timediff <= 84 [
                            set base-probability 0.4
                          ] [

                                set base-probability 0.4
                              ]
                            ]
                          ]
                        ]
                      ]
                    ]
                  ]
                ]
              ]
            ]
          ]
        ]
      ]


  if climate = "cold" [
    ; Cold climate probabilities
    ifelse timediff >= 1 and timediff <= 7 [
      set base-probability 0.5
    ] [
      ifelse timediff >= 8 and timediff <= 14 [
        set base-probability 0.8
      ] [
        ifelse timediff >= 15 and timediff <= 21 [
          set base-probability 0.8
        ] [
          ifelse timediff >= 22 and timediff <= 28 [
            set base-probability 0.8
          ] [
            ifelse timediff >= 29 and timediff <= 35 [
              set base-probability 0.8
            ] [
              ifelse timediff >= 36 and timediff <= 42 [
                set base-probability 0.8
              ] [
                ifelse timediff >= 43 and timediff <= 49 [
                  set base-probability 0.7
                ] [
                  ifelse timediff >= 50 and timediff <= 56 [
                    set base-probability 0.5
                  ] [
                    ifelse timediff >= 57 and timediff <= 63 [
                      set base-probability 0.5
                    ] [
                      ifelse timediff >= 64 and timediff <= 70 [
                        set base-probability 0.4
                      ] [
                        ifelse timediff >= 71 and timediff <= 77 [
                          set base-probability 0.4
                        ] [
                          ifelse timediff >= 78 and timediff <= 84 [
                            set base-probability 0.4
                          ] [

                                set base-probability 0.4
                              ]
                            ]
                          ]
                        ]
                      ]
                    ]
                  ]
                ]
              ]
            ]
          ]
        ]
      ]


  ; Dynamic adjustment based on the number of infesting beetles
  let inf_current ninf
  let minimum nmin
  let maximum nmax

  let min-probability (0.2 * base-probability)
  let max-probability base-probability

   ; Calculate the proportion based on minimum and maximum
  let proportion ifelse-value (inf_current < minimum) [
    0
  ] [
    ifelse-value ((inf_current - minimum) / (maximum - minimum) > 1) [
      1
    ] [
      (inf_current - minimum) / (maximum - minimum)
    ]
  ]

  ; Apply the power function with a = 0.3
  let scaled-adjustment (proportion ^ 0.3)

  ; Scale to the desired probability range
  let dynamic-probability (min-probability + (max-probability - min-probability) * scaled-adjustment)

  ; Apply management-quality adjustment
  let adjustment-factor (management-quality / 100)

  report (dynamic-probability * adjustment-factor)
end

to setup-climate
  ; Apply climate-specific parameters based on the resolved climate
  if climate = "warm" [
    set swarming 7 ; Beetles swarm for 7 days
    set generations 3 ; Three beetle generations per season
    set season-end 133 ; End of the beetle activity season
    set sisterbrood-delay 7 ; Delay before sister brood occurs
    set season-start 1 ; Start of the beetle season

    ; Initialize detection_runs based on management frequency
    if management-frequency = 14 [set detection_runs 13] ; Every 14 days → 13 detection runs
    if management-frequency = 28 [set detection_runs 7]  ; Every 28 days → 7 detection runs
    if management-frequency = 42 [set detection_runs 5]  ; Every 42 days → 5 detection runs
    if management-frequency = 56 [set detection_runs 4]  ; Every 56 days → 4 detection runs
    if management-frequency = 84 [set detection_runs 3]  ; Every 84 days → 3 detection runs
  ]

  if climate = "moderate" [
    set swarming 10 ; Beetles swarm for 10 days
    set generations 2 ; Two beetle generations per season
    set season-end 133 ; End of the beetle activity season
    set sisterbrood-delay 10 ; Delay before sister brood occurs
    set season-start 21 ; Start of the beetle season

    ; Initialize detection_runs based on management frequency
    if management-frequency = 14 [set detection_runs 11] ; Every 14 days → 11 detection runs
    if management-frequency = 28 [set detection_runs 6]  ; Every 28 days → 6 detection runs
    if management-frequency = 42 [set detection_runs 4]  ; Every 42 days → 4 detection runs
    if management-frequency = 56 [set detection_runs 3]  ; Every 56 days → 3 detection runs
    if management-frequency = 84 [set detection_runs 2]  ; Every 84 days → 2 detection runs
  ]

  if climate = "cold" [
    set swarming 14 ; Beetles swarm for 14 days
    set generations 1 ; Only one beetle generation per season
    set season-end 133 ; End of the beetle activity season
    set sisterbrood-delay 14 ; Delay before sister brood occurs
    set season-start 42 ; Start of the beetle season

    ; Initialize detection_runs based on management frequency
    if management-frequency = 14 [set detection_runs 10] ; Every 14 days → 10 detection runs
    if management-frequency = 28 [set detection_runs 5]  ; Every 28 days → 5 detection runs
    if management-frequency = 42 [set detection_runs 4]  ; Every 42 days → 4 detection runs
    if management-frequency = 56 [set detection_runs 3]  ; Every 56 days → 3 detection runs
    if management-frequency = 84 [set detection_runs 2]  ; Every 84 days → 2 detection runs
  ]

  ; Set the simulation day to the season start day
  set day season-start
end

to perform-sisterbrood
  set status "dispersing"  ; Reset status to dispersing
  set sisterbrood-status "dispersing"  ; Update status after sister brood
  set sisterbrood-performed true  ; Ensure this beetle does not perform a second sister brood
  set beetle_dispersing (beetle_dispersing + 1) ; Increment dispersing counter
  set beetle_infesting (beetle_infesting - 1) ; Decrement staying counter if beetle was staying

  ; Energy restoration logic
  set energy (max-energy * 0.8)  ; Beetle gets a fraction of its max energy back

  ; Beetle can now fly and try to infest another tree

  ; Global counter for beetles that have completed the sister brood
  set beetle_sisterbrood (beetle_sisterbrood + 1)

  set color blue  ; Change the color to blue when the beetle is performing sisterbrood
end

to attractiveness-expired
  ask infestedtree [
    ; Check if the tree is still considered interesting and if enough time has passed since infestation
    if (already-uninteresting = 0) and (infestday >= decay) [
      set totalattract 0 ; Set the tree's attractiveness to zero
      set attractiveness-expiry attractiveness-expiry + 1 ; Increment the counter for expired attractiveness
      set already-uninteresting 1 ; Mark the tree as no longer interesting to beetles
      set pcolor 44 ; Change the patch color to indicate loss of attractiveness
    ]
  ]
end

;...create environment...............................................................................
;Adapted from Lange (2023, unpublished) with modifications.
to create-environment

  ; Calculate the number of trees based on the canopy cover percentage
  set ntrees count patches * canopycover / 100
  ; Randomly distribute trees among patches
  ask n-of ntrees patches [set tree 1]

  if distpattern = "random" [
    let ndec ntrees * deciduousprop / 100 ; Calculate the number of deciduous trees
    ; Set all trees to be spruces initially
    ask patches with [tree = 1] [set treespecies 1 set height random-normal meanheight-spruce sdheight-spruce]
    ; Randomly distribute deciduous trees among the existing trees
    ask n-of ndec patches with [tree = 1] [set treespecies 2 set height random-normal meanheight-dec sdheight-dec]
    ; Count the number of neighboring patches that are spruces
    ask patches [set spruce-neighbors count neighbors with [treespecies = 1]]
  ]

  if distpattern = "clustered" [ ; Create clusters of deciduous trees in a spruce stand
    let ndec ntrees * deciduousprop / 100 ; Calculate the number of deciduous trees
    ; Set all trees to be spruces initially
    ask patches with [tree = 1] [set treespecies 1 set height random-normal meanheight-spruce sdheight-spruce]
    ; If the proportion of deciduous trees is 100%, set all trees to be deciduous
    if deciduousprop = 100 [ask patches with [tree = 1] [set treespecies 2 set height random-normal meanheight-dec sdheight-dec]]

    ; Calculate spot diameter in patches (1 patch length = 5 m, 0.2 patch length = 1 m)
    set spotdiameter-patches spotdiameter * meanheight-dec * 0.2
    ; Calculate the number of spots based on the number of trees, spot size, and deciduous proportion
    let number-of-spots (ntrees / ((pi / 4) * spotdiameter-patches ^ 2) * (deciduousprop / 100))
    ; Create spot centers for deciduous trees
    ask up-to-n-of number-of-spots patches with [tree = 1] [set treespecies 2 set height random-normal meanheight-dec sdheight-dec]
    ; Count the number of neighboring patches that are spruces
    ask patches [set spruce-neighbors count neighbors with [treespecies = 1]]

    if canopycover < 50 [ ; If canopy cover is less than 50%
      ; Grow spots until the selected deciduous proportion is reached
      while [count patches with [treespecies = 2] < ndec] [
        ask up-to-n-of 200 patches with [treespecies = 2] [
          ; Make the nearest spruce tree a deciduous tree
          ask min-one-of patches with [treespecies = 1] [distance myself] [set treespecies 2 set height random-normal meanheight-dec sdheight-dec]
        ]
      ]
    ]
    if canopycover >= 50 [ ; If canopy cover is 50% or greater
      ; Grow spots until the selected deciduous proportion is reached
      while [count patches with [treespecies = 2] < ndec] [
        ask up-to-n-of 500 patches with [treespecies = 2 and spruce-neighbors >= 1] [
          ; Make one of the spruce neighbors a deciduous tree
          ask up-to-n-of 1 neighbors with [treespecies = 1] [set treespecies 2 set height random-normal meanheight-dec sdheight-dec]
        ]
      ]
    ]
    ; Count the number of neighboring patches that are spruces again
    ask patches [set spruce-neighbors count neighbors with [treespecies = 1]]
  ]

  ; Ensure tree height is at least 1.8 meters
  ask patches with [tree = 1 and height < 1.8] [set height 1.8]
  ; Limit the maximum height for spruces to 32.6 meters
  ask patches with [treespecies = 1 and height > 32.6] [set height 32.6]
  ; Limit the maximum height for deciduous trees to 45 meters
  ask patches with [treespecies = 2 and height > 45] [set height 45]

  ; Assign tree variables (attractiveness, infestation level, patch color)
  ask patches [
    ifelse treespecies = 1 [ ; Check if the patch is a spruce
      set infest-dist [] ; Create an empty list for storing infestation distance values of successfully infesting beetles on the corresponding patch

      ; Calculate primary attractiveness based on Kautz et al. (2014)
      set primattract (0 + random 4)
      if random-float 100 < perc-weak [set primattract (6 + random 4)]

      ; Calculate infestation threshold according to Kautz et al. (2014)
      set nmin ((-21.25 * primattract) + 221.25)
      if nmin = 221.25 [
        set infestlev 3 ; Not susceptible spruce tree (primattract = 0)
      ]
      set secattract 0 ; Set secondary attractiveness to 0
      set totalattract (primattract + secattract) ; Calculate total attractiveness
      set pcolor (75 - (primattract / 3)) ; Set green colors for spruces
      ; Calculate maximum number of beetles that can infest the tree
      set nmax ((8.2507 * height ^ 2) + (9.3941 * height) - 186.6013)
      ; Calculate maximum number of beetles that can start their dispersal flight
      set nstart ((20.3257 * height ^ 2) + (23.1426 * height) - 459.6959)
      ; Calculate diameter at breast height (DBH) for spruces
      set dbh ((0.021877 * height ^ 2) + (0.496729 * height) + 1.954721)
      ; Calculate form height for spruces
      set fh ((-0.0060852 * dbh ^ 2) + (0.5743547 * dbh) - 0.7893606)
      ; Calculate volume of spruces (base area * form height)
      set vol (((pi / 4) * (dbh / 100) ^ 2) * fh)
    ][ ; If the patch is not a spruce or is a deciduous tree
      set primattract 0 ; Set primary attractiveness to 0
      set secattract 0 ; Set secondary attractiveness to 0
      set totalattract 0 ; Set total attractiveness to 0
      set infestlev 3 ; Set infestation level to not susceptible
    ]
  ]
  ; Set the patch color for deciduous trees to light green
  ask patches with [treespecies = 2] [set pcolor 57]

  ; Calculate canopy flow index and wind speed on each patch
  ask patches [
    ; Calculate mean height of neighboring patches for each patch
    set neighbor-height mean [height] of neighbors
    loop [
      if roughness > 0 [stop] ; Prevent negative canopy flow indexes (roughness)
      ifelse spruce-neighbors >= 4 [ ; If half or more than half of neighboring patches are spruces
        set roughness random-normal 2.74 1.29 ; Canopy flow index for spruce according to Cionco (1978)
      ][ ; If less than half of neighboring patches are spruces
        set roughness random-normal 2.68 0.66 ; Canopy flow index for oak according to Cionco (1978)
      ]
    ]
  ]
  ask patches [
    ifelse neighbor-height <= 6.3 [
      ; Full wind speed if flight height of beetles (6.3 m according to Duelli (1986)) exceeds vegetation height
      set local-speed windspeed
    ][
      ; If vegetation height exceeds beetle flight height, apply wind speed reduction due to height and canopy flow index
      ; according to Mursch-Radlgruber & Kovacic (1990)
      set local-speed (windspeed * exp ((-1 * roughness) * (1 - (6.3 / neighbor-height))))
    ]
  ]
end

;...place beetle sources.............................................................................
;Adapted from Lange (2023, unpublished) with modifications.
to distribute-source-trees

  if sourcepos = "center-fixed" [ ; Place source trees in the center of the world (ignore if patches are spruces)
    let spruce-patches patches with [treespecies = 1] ; Find all patches with spruces
    ifelse any? spruce-patches [ ; Check if there are any spruce patches available
      ifelse deciduousprop < 100 [ ; Ensure deciduous trees are less than 100%
        let center-patch patch 100 100 ; Define the center patch
        ask center-patch [
          set treespecies 1
          set source (patch-set source self) ; Select patch 100 100 as center
        ]

        let nearest-patches min-n-of sourcetrees patches with [tree = 1] [distance center-patch] ; Select the n nearest trees to the center
        ask nearest-patches [
          set treespecies 1
          set source (patch-set source self) ; Make the nearest trees source trees
        ]

        ask source [ ; Calculate attributes for the new spruces
          set height random-normal meanheight-spruce sdheight-spruce
          if height < 1.8 [set height 1.8] ; Limit tree height to a minimum of 1.8 m
          if height > 32.6 [set height 32.6] ; Limit tree height for spruces to a maximum of 33 m
          set nmax ((8.2507 * height ^ 2) + (9.3941 * height) - 186.6013) ; Calculate nmax
          set nstart ((20.3257 * height ^ 2) + (23.1426 * height) - 459.6959) ; Calculate nstart
          set dbh ((0.021877 * height ^ 2) + (0.496729 * height) + 1.954721) ; Calculate dbh for spruces
          set fh ((-0.0060852 * dbh ^ 2) + (0.5743547 * dbh) - 0.7893606) ; Calculate form height for spruces
          set vol (((pi / 4) * (dbh / 100) ^ 2) * fh) ; Calculate volume of spruces (base area * form height)
        ]
      ] [
        user-message "Cannot set source trees: 100% of patches are deciduous trees." ; Display error message if all patches are deciduous trees
      ]
    ] [
      user-message "No spruce trees available in the chosen area." ; Display error message if no spruce trees are available
    ]
  ]

  ; Recalculate canopy flow index and wind speed on each patch since new spruces might have been created
  ask patches [
    set spruce-neighbors count neighbors with [treespecies = 1] ; Count neighbors that are spruce
    set neighbor-height mean [height] of neighbors ; Calculate mean height of neighboring patches
    set roughness 0 ; Reset roughness
    loop [
      if roughness > 0 [stop] ; Prevent negative canopy flow indexes (roughness)
      ifelse spruce-neighbors >= 4 [ ; If half or more than half of neighboring patches are spruces
        set roughness random-normal 2.74 1.29 ; Canopy flow index a for spruce according to Cionco (1978)
      ] [ ; If less than half of neighboring patches are spruces
        set roughness random-normal 2.68 0.66 ; Canopy flow index a for oak according to Cionco (1978)
      ]
    ]
  ]
  ask patches [
    ifelse neighbor-height <= 6.3 [
      set local-speed windspeed ; Full wind speed if flight height of beetles (6.3 m according to Duelli (1986)) exceeds vegetation height
    ] [
      set local-speed (windspeed * exp ((-1 * roughness) * (1 - (6.3 / neighbor-height)))) ; Wind speed reduction due to height and canopy flow index according to Mursch-Radlgruber & Kovacic (1988)
    ]
  ]

  carefully [
    if sourcepos = "center" [ ; Place source trees nearest possible center of the world -> only spruces can become sources
      ask patch 100 100 [
        ask min-one-of patches with [treespecies = 1] [distance myself] [
          set source (patch-set source self) ; Select the spruce nearest to the center and make it a source tree
        ]
        ask min-n-of sourcetrees patches with [treespecies = 1] [distance myself] [
          set source (patch-set source self) ; Make n nearest spruces source trees
        ]
      ]
    ]
  ] [
    user-message "No beetle sources available (100 % deciduous trees in chosen area)!" ; Display error message if no possible source trees are available
  ]

  carefully [
    if sourcepos = "random" [ ; Place source trees randomly in the world -> only spruces can become sources
      ask n-of sourcetrees patches with [treespecies = 1] [
        set source (patch-set source self) ; Select n random spruces and make them beetle sources
      ]
    ]
  ] [
    user-message "No beetle sources available (100 % deciduous trees in chosen area)!" ; Display error message if no possible source trees are available
  ]

carefully [
  if sourcepos = "random-clustered" [ ; Place source trees in random clusters
    let buffer 20 ; Buffer distance from the world borders
    let total-sourcetrees sourcetrees ; Get the total number of source trees from the interface
    set cluster-size 5 ; Set cluster size to 5

    let num-clusters floor (total-sourcetrees / cluster-size) ; Calculate the number of clusters needed
    let remaining-trees total-sourcetrees mod cluster-size ; Calculate any remaining trees

    ; Filter patches to exclude those near the borders
    let valid-patches patches with [
      pxcor > min-pxcor + buffer and
      pxcor < max-pxcor - buffer and
      pycor > min-pycor + buffer and
      pycor < max-pycor - buffer and
      treespecies = 1
    ]

    ; Check if there are enough valid patches
    if not any? valid-patches [
      user-message "Not enough valid patches to place clusters away from the borders."
      stop
    ]

    ; Select cluster centers from valid patches
    let chosen-clusters n-of num-clusters valid-patches
    set cluster-centers [] ; To store cluster centers

    ; Create clusters
    ask chosen-clusters [
      set source (patch-set source self) ; Mark the cluster center as a source tree
      set cluster-centers lput self cluster-centers ; Save this cluster center

      let cluster-trees cluster-size - 1 ; Calculate how many more patches are needed for this cluster
      while [cluster-trees > 0] [
        let neighbor-patches neighbors with [treespecies = 1 and not member? self source] ; Find suitable neighboring patches
        ifelse any? neighbor-patches [
          ask one-of neighbor-patches [
            set source (patch-set source self) ; Add the neighboring patch to the source set
          ]
          set cluster-trees cluster-trees - 1 ; Decrease the remaining number of patches needed for the cluster
        ] [
          stop ; Break if there are no more suitable neighbor patches
        ]
      ]
    ]

    ; Handle remaining trees
    if remaining-trees > 0 [
      let additional-patches n-of remaining-trees valid-patches with [not member? self source]
      ask additional-patches [
        set source (patch-set source self)
      ]
    ]

    ; After creating clusters, calculate pairwise distances
    set cluster-centers chosen-clusters ; Store the cluster centers globally

    ; Initialize nearest-cluster-dist for all patches
    ask patches [ set nearest-cluster-dist 1e9 ]

    ; Calculate distances for each cluster center
    ask cluster-centers [
      let min-dist 1e9 ; Start with a very large minimum distance

      ; Compare distances to all other cluster centers
      ask cluster-centers with [self != myself] [
        let dist distance myself ; Calculate the distance between cluster centers
        if dist < min-dist [
          set min-dist dist ; Update the minimum distance
        ]
      ]

      ; Save the nearest cluster distance in this patch
      set nearest-cluster-dist min-dist
    ]

    ; Gather minimum distances into a global list
    set connectivity [nearest-cluster-dist] of cluster-centers
  ]
][
  user-message "No cluster centers available to calculate connectivity!"
]


  ask source [
    set pcolor brown ; Give beetle sources a brown color
    set primattract 0 ; Set primary attractiveness to 0
    set secattract 0 ; Set secondary attractiveness to 0
    set totalattract 0 ; Set total attractiveness to 0
    set infestlev 3 ; Set infestation level to not susceptible
    set delay (season-start + random 21) ; Random delay within the range [season-start, season-start + max 20]
    set tree-generation "P-tree" ; Set generational tag for the tree
  ]

end

;...drawing the plots................................................................................
to draw-plots

  set-current-plot "beetle status"
  set-current-plot-pen "killed"
  plot (beetle_killed + beetle_killed_manag)
  set-current-plot-pen "staying"
  plot beetle_staying
  set-current-plot-pen "infesting"
  plot beetle_infesting
  set-current-plot-pen "dispersing"
  plot beetle_dispersing
  set-current-plot-pen "emerged"
  plot beetle_emerged
  set-current-plot-pen "starved"
  plot beetle_starved
  set-current-plot-pen "locked"
  plot beetle_locked
  set-current-plot-pen "sister brood"
  plot beetle_sisterbrood
  set-current-plot-pen "removed"
  plot beetle_killed_manag

  set-current-plot "beetle success"
  set-current-plot-pen "hnatdie"
  ifelse beetle_emerged = 0 [
    plot beetle_emerged
  ][
    let hnatdie (beetle_infesting / beetle_emerged * 100)
    plot hnatdie
  ]

  set-current-plot "tree height"
  histogram [height] of patches with [tree = 1]

  let infested-count ifelse-value (any? infestedtree) [count infestedtree] [0]
  if infested-count > 0 [
    set-current-plot "damaged trees"
    set-current-plot-pen "ndam"
    plot infested-count
  ]

  set-current-plot "management triggers"
  set-plot-pen-mode 2
  set-plot-pen-interval 1
  plot management-triggered

  set-current-plot "removed trees"
  set-plot-pen-mode 0
  set-plot-pen-interval 1
  plot removed-trees

  let total-checked-patches (successful-detections + not-successful-detections)
  let success-rate 0
  if management-triggered > 0 [
    ifelse total-checked-patches > 0 [
      set success-rate (successful-detections / total-checked-patches) * 100
    ] [
      set success-rate 0
    ]
  ]

  set-current-plot "detection success"
  set-plot-pen-color blue
  set-plot-pen-mode 0
  plot success-rate

end

;Based on Kautz et al. 2014, 2016 & Pietzsch et al. 2021, 2023
to spawn-beetles
  ; Check if the maximum number of flight waves for the given patch is reached
  ifelse (swarming = [wave-count] of self) [
    stop
  ] [
    ; Create beetles depending on tree size and wave amount
    sprout-beetles (nstart / swarming) [
      set color red ; Set beetles to red
      set status "dispersing" ; Set beetle status to dispersing
      set size 0.5 ; Set beetle size to 0.5
      set starttime ticks ; Set beetle starting time to current tick number
      set max-energy (random-normal meanenergy 2) ; Give each beetle a random normally distributed energy with set mean
      set energy max-energy
      set efficiency (random-exponential 20) ; Give each beetle a random negative exponentially distributed energy efficiency
      set t_dispers 0 ; Set beetle dispersal time to 0
      set beetle_emerged (beetle_emerged + 1) ; Increment the beetle emerged counter
      set beetle_dispersing (beetle_dispersing + 1) ; Increment the beetle dispersing counter
      ; Correct beetle energy if it is too low or too high (according to Kautz et al., 2014)
      while [(max-energy < 3) or (max-energy > 30)] [
        set max-energy (random-normal meanenergy 2)
      ]
      ; Correct beetle efficiency if it is too low or too high (according to Kautz et al., 2014)
      while [(efficiency < 1) or (efficiency > 100)] [
        set efficiency (random-exponential 20)
      ]
      set origin patch-here ; Store source location for later calculations
    ]
    ; Assign generation tags to beetles based on the tree they emerged from
    ask beetles with [origin = patch-here] [
      set beetle-generation [tree-generation] of patch-here
    ]
    set wave-count (wave-count + 1) ; Increment the flight wave counter for the given beetle source
  ]
end

;Based on Pietzsch et al. 2021, 2023
;...creation of volatiles...........................................................................
to spawn-volatiles
  ; Volatiles are released by spruces
  ask host [
    if (infestlev = 1) [ ; Only spruces capable of hosting beetles release volatiles
      sprout-volatiles 1 [
        set voattract [totalattract] of patch-here ; Set the level of attractiveness
        set origin patch-here ; Set the source patch as origin
        set size 0.3 ; Set size of volatiles
        set color yellow ; Set color of volatiles
        set shape "dot" ; Set shape of volatiles
      ]
    ]
  ]

  ; Volatiles are also released by devices
  ask device [
    sprout-volatiles 1 [
      set voattract [totalattract] of patch-here ; Set the level of attractiveness
      set origin patch-here ; Set the source patch as origin
      set size 0.3 ; Set size of volatiles
      set color yellow ; Set color of volatiles
      set shape "dot" ; Set shape of volatiles
    ]
  ]
end

;Based on Pietzsch et al. 2021, 2023
;...drift and dispersion of volatiles................................................................
to move-volatiles
  ask volatiles [
    carefully [
      let sp (local-speed * 0.6) ; Calculate speed based on local wind speed
      let dir (winddirection + 180) ; Calculate direction based on wind direction
      ; Update x and y coordinates based on speed and direction
      set xcor (xcor + ((sin dir) * sp))
      set ycor (ycor + ((cos dir) * sp))
      set driftdist (driftdist + sp) ; Update drift distance
    ][
      die ; Remove volatiles if they move out of bounds
    ]

    set heading (random-float 360) ; Set a random heading direction
    fd 0.03 ; Move forward by a small distance
    set flightdist (flightdist + 0.03 * 5) ; Update flight distance
    set traveldist (flightdist + driftdist) ; Update total travel distance

    ; Remove volatiles if they exceed the diffusion rate
    if traveldist >= (diffusionrate / 5) [
      die
    ]
  ]
end

;Based on Kautz et al. 2014, 2016 & Pietzsch et al. 2021, 2023
;...movement of beetles..............................................................................
to move-beetles

  carefully [
    ; Move beetles with the wind
    let sp (local-speed * 0.6) ; Calculate speed based on local wind speed
    let dir (winddirection + 180) ; Calculate direction based on wind direction
    set xcor (xcor + ((sin dir) * sp)) ; Update x-coordinate
    set ycor (ycor + ((cos dir) * sp)) ; Update y-coordinate
    set driftdist (driftdist + sp) ; Update drift distance
  ][
    ; If beetles move out of bounds, they are considered lost
    set beetle_lost (beetle_lost + 1) ; Increment lost counter
    set beetle_dispersing (beetle_dispersing - 1) ; Decrement dispersing counter
    set b_airline fput airline b_airline ; Record airline distance
    set b_traveldist fput traveldist b_traveldist ; Record travel distance
    set b_flightdist fput flightdist b_flightdist ; Record flight distance
    die ; Remove the lost beetle
  ]

  ifelse perceptdist = 0 [ ; No perception distance (= random movement)
    rt random moveangle ; Turn randomly to the right
    lt random moveangle ; Turn randomly to the left
    ifelse can-move? 1 = false [
      ; If beetle can't move, it is considered lost
      set beetle_lost (beetle_lost + 1) ; Increment lost counter
      set beetle_dispersing (beetle_dispersing - 1) ; Decrement dispersing counter
      set b_airline fput airline b_airline ; Record airline distance
      set b_traveldist fput traveldist b_traveldist ; Record travel distance
      set b_flightdist fput flightdist b_flightdist ; Record flight distance
      die ; Remove the lost beetle
    ][
      fd 1 ; Move forward by 1 unit (5 meters)
      set t_dispers (t_dispers + 1) ; Update dispersal time
      set energy (energy - (1 / efficiency)) ; Update energy level
      set flightdist (flightdist + 1) ; Update flight distance
      set traveldist (flightdist + driftdist) ; Update travel distance
      set airline (distance origin) ; Update airline distance
    ]
  ][
    ifelse random-float 1 < 0.1 [
      ; If there are volatiles within perception distance
      ifelse any? volatiles in-radius (perceptdist / 5) [
        let np volatiles in-radius (perceptdist / 5) ; Detect all volatiles inside perception distance
        let bnp max-one-of np [voattract] ; Detect the most attractive volatile inside perception distance
        let ah [totalattract] of patch-here ; Store total attractiveness of the current patch
        let abnp [voattract] of bnp ; Extract total attractiveness of the most attractive volatile
        let flightdistnow distance [origin] of bnp ; Calculate distance to the most attractive volatile
        ifelse abnp - ah > 2 [ ; Decide for directed flight to the most attractive tree if difference > 2 & 10% probability
          move-to [origin] of bnp ; Fly to the origin of the most attractive volatile
          set energy (energy - (flightdistnow / efficiency)) ; Update energy level
          set t_dispers (t_dispers + flightdistnow) ; Update dispersal time
          set flightdist (flightdist + flightdistnow) ; Update flight distance
          set traveldist (flightdist + driftdist) ; Update travel distance
          set airline (distance origin) ; Update airline distance
        ][
          rt random moveangle ; Turn randomly to the right
          lt random moveangle ; Turn randomly to the left
          ifelse can-move? 1 = false [
            ; If beetle can't move, it is considered lost
            set beetle_lost (beetle_lost + 1) ; Increment lost counter
            set beetle_dispersing (beetle_dispersing - 1) ; Decrement dispersing counter
            set b_airline fput airline b_airline ; Record airline distance
            set b_traveldist fput traveldist b_traveldist ; Record travel distance
            set b_flightdist fput flightdist b_flightdist ; Record flight distance
            die ; Remove the lost beetle
          ][
            fd 1 ; Move forward by 1 unit (5 meters)
            set t_dispers (t_dispers + 1) ; Update dispersal time
            set energy (energy - (1 / efficiency)) ; Update energy level
            set flightdist (flightdist + 1) ; Update flight distance
            set traveldist (flightdist + driftdist) ; Update travel distance
            set airline (distance origin) ; Update airline distance
          ]
        ]
      ][
        rt random moveangle ; Turn randomly to the right
        lt random moveangle ; Turn randomly to the left
        ifelse can-move? 1 = false [
          ; If beetle can't move, it is considered lost
          set beetle_lost (beetle_lost + 1) ; Increment lost counter
          set beetle_dispersing (beetle_dispersing - 1) ; Decrement dispersing counter
          set b_airline fput airline b_airline ; Record airline distance
          set b_traveldist fput traveldist b_traveldist ; Record travel distance
          set b_flightdist fput flightdist b_flightdist ; Record flight distance
          die ; Remove the lost beetle
        ][
          fd 1 ; Move forward by 1 unit (5 meters)
          set t_dispers (t_dispers + 1) ; Update dispersal time
          set energy (energy - (1 / efficiency)) ; Update energy level
          set flightdist (flightdist + 1) ; Update flight distance
          set traveldist (flightdist + driftdist) ; Update travel distance
          set airline (distance origin) ; Update airline distance
        ]
      ]
    ][
      rt random moveangle ; Turn randomly to the right
      lt random moveangle ; Turn randomly to the left
      ifelse can-move? 1 = false [
        ; If beetle can't move, it is considered lost
        set beetle_lost (beetle_lost + 1) ; Increment lost counter
        set beetle_dispersing (beetle_dispersing - 1) ; Decrement dispersing counter
        set b_airline fput airline b_airline ; Record airline distance
        set b_traveldist fput traveldist b_traveldist ; Record travel distance
        set b_flightdist fput flightdist b_flightdist ; Record flight distance
        die ; Remove the lost beetle
      ][
        fd 1 ; Move forward by 1 unit (5 meters)
        set t_dispers (t_dispers + 1) ; Update dispersal time
        set energy (energy - (1 / efficiency)) ; Update energy level
        set flightdist (flightdist + 1) ; Update flight distance
        set traveldist (flightdist + driftdist) ; Update travel distance
        set airline (distance origin) ; Update airline distance
      ]
    ]
  ]

  if (energy <= 0) [ ; Check if energy is less than or equal to 0 (starved)
    set beetle_starved (beetle_starved + 1) ; Increment starved counter
    set beetle_dispersing (beetle_dispersing - 1) ; Decrement dispersing counter
    set b_airline fput airline b_airline ; Record airline distance
    set b_traveldist fput traveldist b_traveldist ; Record travel distance
    set b_flightdist fput flightdist b_flightdist ; Record flight distance
    die ; Remove the starved beetle
  ]

end

;Based on Kautz et al. 2014, 2016 & Pietzsch et al. 2021, 2023 with modifications.
;...infestation of beetles...........................................................................
to try-to-infest

  ; End sub-model if capacity of this patch is already reached
  if [ninf] of patch-here >= [nmax] of patch-here [stop]

  ; Check if patch is currently not infested
  if [infestlev] of patch-here = 0 [
    set status "staying" ; Set status to staying
    set beetle_dispersing (beetle_dispersing - 1) ; Decrement dispersing counter
    set beetle_staying (beetle_staying + 1) ; Increment staying counter
    set color orange ; Set color to orange
    set staytime 0 ; Reset staytime to 0
    set waiting-tree (patch-set waiting-tree patch-here) ; Add current patch to agent set waiting-tree
    ask patch-here [
      set nstay (nstay + 1) ; Update counter for staying beetles of current patch
    ]
  ]

  ; Check if current patch is infested and not a detention device
  if [infestlev] of patch-here = 1 [
    let random-chance random-float 1 ; Generate a random number between 0 and 1

    ; Check if beetle has already performed sisterbrood
    ifelse sisterbrood-performed = true [
      ; Beetle has already performed sisterbrood, do a normal infestation
      set status "infesting"
      set beetle_infesting (beetle_infesting + 1)
      set beetle_dispersing (beetle_dispersing - 1)
      let fdist [flightdist] of self
      ask patch-here [
        set ninf (ninf + 1)
        set infest-dist lput fdist infest-dist
      ]
      set b_airline fput airline b_airline
      set b_traveldist fput traveldist b_traveldist
      set b_flightdist fput flightdist b_flightdist
    ] [
      ; 80% chance to perform sister brood for beetles that haven't performed it yet
      ifelse random-chance < 0.8 [
        ; Beetle will perform a sister brood
        set status "infesting"
        set sisterbrood-performed false  ; Beetle has not yet performed sister brood
        set sisterbrood-status "waiting" ; Beetle is waiting for sister brood
        set start-infest-day day ; Store the current day as the infestation start day
        set beetle_infesting (beetle_infesting + 1)
        set beetle_dispersing (beetle_dispersing - 1)
        let fdist [flightdist] of self
        ask patch-here [
          set ninf (ninf + 1)
          set infest-dist lput fdist infest-dist
        ]
        ; Record distances
        set b_airline fput airline b_airline
        set b_traveldist fput traveldist b_traveldist
        set b_flightdist fput flightdist b_flightdist

      ] [
        ; 20% chance to die after infesting
        set status "infesting"
        set sisterbrood-performed false ; This beetle will not perform the sister brood
        set beetle_infesting (beetle_infesting + 1)
        set beetle_dispersing (beetle_dispersing - 1)
        let fdist [flightdist] of self
        ask patch-here [
          set ninf (ninf + 1)
          set infest-dist lput fdist infest-dist
        ]
        set b_airline fput airline b_airline
        set b_traveldist fput traveldist b_traveldist
        set b_flightdist fput flightdist b_flightdist
        die ; Beetle dies after infesting
      ]
    ]
  ]

  ; Check if the current patch is a detention device
  if [infestlev] of patch-here = 4 [
    set beetle_locked (beetle_locked + 1)
    set beetle_dispersing (beetle_dispersing - 1)
    set b_airline fput airline b_airline
    set b_traveldist fput traveldist b_traveldist
    set b_flightdist fput flightdist b_flightdist
    ask patch-here [
      set nlock (nlock + 1)
    ]
    die
  ]

end

;Based on Kautz et al. 2014, 2016 with modifications
;...infestation of trees............................................................................
to tree-defense
  ; Check if patch is susceptible and not infested
  if infestlev = 0 [
    ; Check if minimum threshold for staying beetles is reached
    if nstay >= nmin [
      set infestlev 1 ; Set infestation level to 1 (infested)
      set host (patch-set host self) ; Add patch to agent set host
      set infestedtree (patch-set infestedtree self) ; Add patch to agent set infestedtree
      ask waiting-tree [
        set waiting-tree (waiting-tree with [self != myself]) ; Remove patch from agent set waiting-tree
      ]
      set pcolor red ; Set patch color to red
      set ninf nstay ; Update counter for infesting beetles on this patch
      set nstay 0 ; Reset counter for staying beetles to 0
      set infestday (day + 1 - min-delay) ; Save number of days passed since first flight wave (1 = same day)

      ; Ask one of the staying beetles for its generation
      let beetle-gen ""
      ask one-of turtles-here with [status = "staying"] [
        set beetle-gen beetle-generation
      ]

      ; Determine the correct generation tag for the tree
      if beetle-gen = "P-tree" [set tree-generation "F1-tree"]
      if beetle-gen = "F1-tree" [set tree-generation "F2-tree"]
      if beetle-gen = "F2-tree" [set tree-generation "F3-tree"]

      ; Apply F1-specific logic within the tree context
      if tree-generation = "F1-tree" [
        let diapause-beetles nstart * 0.3
        set nstart nstart - diapause-beetles ; Adjust nstart for diapause
      ]

      ; Process staying beetles
      ask turtles-here with [status = "staying"] [
        set beetle_infesting (beetle_infesting + 1)
        set beetle_staying (beetle_staying - 1)
        let fdist [flightdist] of self
        ask patch-here [
          set infest-dist fput fdist infest-dist
        ]
        set b_airline fput airline b_airline
        set b_traveldist fput traveldist b_traveldist
        set b_flightdist fput flightdist b_flightdist
        die
      ]
    ]
    set secattract ((0.1 * nstay) + ninf) ; Calculate secondary attractiveness according to Kautz et al. (2014)
    set totalattract (primattract + secattract)
    if nstay = 0 [
      ask waiting-tree [
        set waiting-tree (waiting-tree with [self != myself])
      ]
    ]
  ]
end

to calculate-results-seasonend
  ; Calculate percent success
  ifelse beetle_emerged = 0 [
    set beetle_percentsucc 0
  ][
    set beetle_percentsucc ((beetle_infesting / beetle_emerged) * 100)
  ]

  ; Always calculate total volume of spruce trees
  set vol_spruce_se (ifelse-value (any? patches with [treespecies = 1]) [sum [vol] of patches with [treespecies = 1]] [0])

  ; Check if there are any host trees and calculate related metrics
  ifelse any? host [
    set nhost_se count host ; Number of infested host trees
    set vol_damaged_se sum [vol] of host ; Total volume of damaged trees
  ][
    set nhost_se 0
    set vol_damaged_se 0
  ]

  ; Check if there are any infested trees and calculate related metrics
  ifelse any? infestedtree [
    set ninfestedtree_se count infestedtree ; Number of infested trees
    set vol_damaged_inf_se sum [vol] of infestedtree ; Total volume of damaged infested trees
  ][
    set ninfestedtree_se 0
    set vol_damaged_inf_se 0
  ]

  ; Export the infestation pattern if a path to output is specified
  ifelse path-to-output-se = "" [
    ; Do nothing if no output path is specified
  ][
    export-infestation-pattern ; Call the function to export infestation pattern
  ]
end

;...calculations of globals..........................................................................
to calculate-results-simulationend
  print "simulation successfully finished"
 ; Always calculate total volume of spruce trees
  set vol_spruce (ifelse-value (any? patches with [treespecies = 1]) [sum [vol] of patches with [treespecies = 1]] [0])

  ; Check if there are any host trees and calculate related metrics
  ifelse any? host [
    set nhost count host ; Number of infested host trees
    set vol_damaged sum [vol] of host ; Total volume of damaged trees
  ][
    set nhost 0
    set vol_damaged 0
  ]

  ; Check if there are any infested trees and calculate related metrics
  ifelse any? infestedtree [
    set ninfestedtree count infestedtree ; Number of infested trees (more specific)
    set vol_damaged_inf sum [vol] of infestedtree ; Total volume of damaged infested trees
  ][
    set ninfestedtree 0
    set vol_damaged_inf 0
  ]

  ; Export the infestation pattern if a path to output is specified
  ifelse path-to-output = "" [
    ; Do nothing if no output path is specified
  ][
    export-infestation-pattern ; Call the function to export infestation pattern
  ]
end

;Based on Pietzsch et al. 2021, 2023
;...export result as raster..........................................................................
to export-infestation-pattern
  set export-raster gis:patch-dataset infestday ; Create a raster dataset of infestation days

  ; Store the raster dataset as an ASCII file
  gis:store-dataset export-raster (word path-to-output behaviorspace-run-number ".asc")
  gis:store-dataset export-raster (word path-to-output-se behaviorspace-run-number ".asc")
end

;Based on Pietzsch et al. 2021, 2023
;...deploy detention devices.........................................................................
to deploy-detention-devices

  if mouse-down? [ ; Check if left mouse button is clicked
    ask patch mouse-xcor mouse-ycor [ ; Ask the patch where the mouse is clicked
      set infestlev 4 ; Set infestation level to 4 (detention device)
      set pcolor grey ; Set patch color to grey
      set primattract 0 ; Set primary attractiveness to 0
      set secattract 15 ; Set secondary attractiveness to predefined pheromone dispenser attractiveness
      set totalattract (primattract + secattract) ; Calculate total attractiveness
      set nmin 0 ; No tree defense
      set nmax 1000000000 ; No capacity
      set nstart 0 ; No beetle source
      set device (patch-set self device) ; Add patch to agent set "device"
      set tree 0 ; Patch is not a tree anymore
      set treespecies 0 ; Patch has no tree species anymore
      set dbh 0 ; Set diameter at breast height to 0
      set fh 0 ; Set form height to 0
      set vol 0 ; Set volume to 0
      set height 1.7 ; Height of detention device is 1.7 meters
    ]
  ]
  display ; Refresh the display

  ; Recalculate canopy flow index and wind speed on each patch
  ask patches [
    set spruce-neighbors count neighbors with [treespecies = 1] ; Count neighbors which are spruce
    set neighbor-height mean [height] of neighbors ; Calculate mean height of neighboring patches
    set roughness 0 ; Reset roughness
    loop [
      if roughness > 0 [stop] ; Prevent negative canopy flow indexes (roughness)
      ifelse spruce-neighbors >= 4 [ ; If half or more than half of neighboring patches are spruces
        set roughness random-normal 2.74 1.29 ; Canopy flow index for spruce according to Cionco (1978)
      ][ ; If less than half of neighboring patches are spruces
        set roughness random-normal 2.68 0.66 ; Canopy flow index for oak according to Cionco (1978)
      ]
    ]
  ]
  ask patches [
    ifelse neighbor-height <= 6.3 [
      ; Full wind speed if flight height of beetles (6.3 meters according to Duelli (1986)) exceeds vegetation height
      set local-speed windspeed
    ][
      ; If vegetation height exceeds beetle flight height, apply wind speed reduction due to height and canopy flow index
      ; according to Mursch-Radlgruber & Kovacic (1988)
      set local-speed (windspeed * exp ((-1 * roughness) * (1 - (6.3 / neighbor-height))))
    ]
  ]

end

;Based on Lange (2023, unpublished).
;...deploy beetle sources manually...................................................................
to deploy-beetle-source

  if mouse-down? [ ; Check if left mouse button is clicked
    ask patch mouse-xcor mouse-ycor [ ; Ask the patch where the mouse is clicked
      set tree 1 ; Make patch a tree
      set treespecies 1 ; Make patch a spruce
      set height random-normal meanheight-spruce sdheight-spruce ; Set tree height
      if height < 1.8 [set height 1.8] ; Limit tree height to minimum 1.8 meters
      if height > 32.6 [set height 32.6] ; Limit tree height for spruces to maximum 32.6 meters
      set primattract 0 ; Set primary attractiveness to 0
      set secattract 0 ; Set secondary attractiveness to 0
      set totalattract 0 ; Set total attractiveness to 0
      set source (patch-set source self) ; Add patch to agent set source
      set pcolor brown ; Give beetle sources a brown color
      set infestlev 3 ; Set infestation level to not susceptible
      set max-delay 1 + random 20
      set delay random (max-delay + 1) ; Set day for first beetle flight wave randomly between 0 and max-delay
      set nmax ((8.2507 * height ^ 2) + (9.3941 * height) - 186.6013) ; Calculate nmax
      set nstart ((20.3257 * height ^ 2) + (23.1426 * height) - 459.6959) ; Calculate nstart
      set dbh ((0.021877 * height ^ 2) + (0.496729 * height) + 1.954721) ; Calculate diameter at breast height (dbh) for spruces
      set fh ((-0.0060852 * dbh ^ 2) + (0.5743547 * dbh) - 0.7893606) ; Calculate form height for spruces
      set vol (((pi / 4) * (dbh / 100) ^ 2) * fh) ; Calculate volume of spruces (base area * form height)
    ]
  ]
  display ; Refresh the display

  ; Recalculate canopy flow index and wind speed on each patch
  ask patches [
    set spruce-neighbors count neighbors with [treespecies = 1] ; Count neighbors which are spruce
    set neighbor-height mean [height] of neighbors ; Calculate mean height of neighboring patches
    set roughness 0 ; Reset roughness
    loop [
      if roughness > 0 [stop] ; Prevent negative canopy flow indexes (roughness)
      ifelse spruce-neighbors >= 4 [ ; If half or more than half of neighboring patches are spruces
        set roughness random-normal 2.74 1.29 ; Canopy flow index for spruce according to Cionco (1978)
      ][ ; If less than half of neighboring patches are spruces
        set roughness random-normal 2.68 0.66 ; Canopy flow index for oak according to Cionco (1978)
      ]
    ]
  ]
  ask patches [
    ifelse neighbor-height <= 6.3 [
      ; Full wind speed if flight height of beetles (6.3 meters according to Duelli (1986)) exceeds vegetation height
      set local-speed windspeed
    ][
      ; If vegetation height exceeds beetle flight height, apply wind speed reduction due to height and canopy flow index
      ; according to Mursch-Radlgruber & Kovacic (1988)
      set local-speed (windspeed * exp ((-1 * roughness) * (1 - (6.3 / neighbor-height))))
    ]
  ]

end

;Based on Lange (2023, unpublished).
;...create open areas manually...................................................................
to create-open-area

  if mouse-down? [ ; Check if left mouse button is clicked
    ask patch mouse-xcor mouse-ycor [ ; Ask the patch where the mouse is clicked
      ask patches in-radius 4 [ ; Ask surrounding patches within a radius of 4
        set tree 0 ; Make patch not a tree
        set treespecies 0 ; Make patch have no tree species
        set height 0 ; Set height to 0
        set primattract 0 ; Set primary attractiveness to 0
        set secattract 0 ; Set secondary attractiveness to 0
        set totalattract 0 ; Set total attractiveness to 0
        set host (host with [self != myself]) ; Remove patch from agent set host
        set source (source with [self != myself]) ; Remove patch from agent set source
        set waiting-tree (waiting-tree with [self != myself]) ; Remove patch from agent set waiting-tree
        set device (device with [self != myself]) ; Remove patch from agent set device
        set pcolor black ; Set patch color to black
        set infestlev 3 ; Set infestation level to not susceptible
        set delay 0 ; Set delay to 0
        set nmax 0 ; Set nmax to 0
        set nmin 0 ; Set nmin to 0
        set nstart 0 ; Set nstart to 0
        set dbh 0 ; Set diameter at breast height (dbh) to 0
        set fh 0 ; Set form height to 0
        set vol 0 ; Set volume to 0
      ]
    ]
  ]
  display ; Refresh the display

  ; Recalculate canopy flow index and wind speed on each patch
  ask patches [
    set spruce-neighbors count neighbors with [treespecies = 1] ; Recalculate number of neighboring spruce patches
    set neighbor-height mean [height] of neighbors ; Recalculate mean height of neighboring patches
    set roughness 0 ; Reset roughness
    loop [
      if roughness > 0 [stop] ; Prevent negative canopy flow indexes (roughness)
      ifelse spruce-neighbors >= 4 [ ; If half or more than half of neighboring patches are spruces
        set roughness random-normal 2.74 1.29 ; Canopy flow index for spruce according to Cionco (1978)
      ][ ; If less than half of neighboring patches are spruces
        set roughness random-normal 2.68 0.66 ; Canopy flow index for oak according to Cionco (1978)
      ]
    ]
  ]
  ask patches [
    ifelse neighbor-height <= 6.3 [
      ; Full wind speed if flight height of beetles (6.3 meters according to Duelli (1986)) exceeds vegetation height
      set local-speed windspeed
    ][
      ; If vegetation height exceeds beetle flight height, apply wind speed reduction due to height and canopy flow index
      ; according to Mursch-Radlgruber & Kovacic (1988)
      set local-speed (windspeed * exp ((-1 * roughness) * (1 - (6.3 / neighbor-height))))
    ]
  ]

end
@#$#@#$#@
GRAPHICS-WINDOW
509
10
1271
773
-1
-1
3.77
1
10
1
1
1
0
0
0
1
0
199
0
199
1
1
1
ticks
30.0

BUTTON
17
10
130
43
NIL
setup
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

CHOOSER
18
373
247
418
distpattern
distpattern
"random" "clustered"
1

SLIDER
18
497
247
530
spotdiameter
spotdiameter
0.5
3
1.0
0.5
1
tree height
HORIZONTAL

SLIDER
16
74
245
107
canopycover
canopycover
10
100
100.0
10
1
%
HORIZONTAL

MONITOR
1530
154
1649
199
% spruce
(count patches with [ treespecies = 1 ]) / ntrees * 100
0
1
11

MONITOR
1408
154
1526
199
# trees
count patches with [ tree = 1 ]
0
1
11

TEXTBOX
16
48
218
70
forest stand:
17
0.0
1

TEXTBOX
265
48
462
71
beetles:
17
0.0
1

CHOOSER
264
74
493
119
sourcepos
sourcepos
"random" "random-clustered" "center" "center-fixed" "none"
1

BUTTON
264
10
378
43
NIL
go
T
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

SLIDER
264
138
493
171
sourcetrees
sourcetrees
5
100
20.0
1
1
n
HORIZONTAL

BUTTON
264
189
493
222
NIL
deploy-beetle-source
T
1
T
OBSERVER
NIL
Y
NIL
NIL
1

TEXTBOX
18
774
168
796
wind:
17
0.0
1

TEXTBOX
267
508
475
532
management:
17
0.0
1

TEXTBOX
18
110
242
132
% of the forest covered by tree crowns
9
5.0
1

TEXTBOX
265
121
491
139
position of the intital beetle source trees
9
5.0
1

TEXTBOX
265
173
489
191
amount of initial beetle source trees
9
5.0
1

TEXTBOX
266
226
496
249
AFTER SETUP: add beetle source trees by left clicking inside world while this procedure is activated
9
5.0
1

BUTTON
386
10
493
43
go once
go
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

TEXTBOX
18
287
241
305
mean and sd of height of deciduous trees
9
5.0
1

TEXTBOX
19
418
244
445
distribution pattern of spruce and deciduous trees
9
5.0
1

TEXTBOX
19
482
244
500
% of deciduous trees in the forest stand
9
5.0
1

TEXTBOX
19
535
244
568
ONLY FOR CLUSTERED: diameter of deciduous tree spots in relation to mean deciduous tree height
9
5.0
1

SLIDER
18
799
247
832
winddirection
winddirection
0
360
270.0
1
1
°
HORIZONTAL

SLIDER
18
860
247
893
windspeed
windspeed
0
5.5
0.0
0.1
1
m/s
HORIZONTAL

TEXTBOX
20
834
244
856
direction from which the wind is blowing during the whole simulation
9
5.0
1

TEXTBOX
20
899
242
921
speed with which the wind is blowing during the whole simulation
9
5.0
1

BUTTON
18
625
247
658
NIL
deploy-detention-devices
T
1
T
OBSERVER
NIL
A
NIL
NIL
1

TEXTBOX
18
662
246
702
AFTER SETUP: place detention device by left clicking inside world while this procedure is activated
9
5.0
1

MONITOR
1285
13
1363
58
# killed
beetle_killed
0
1
11

MONITOR
1518
13
1596
58
# starved
beetle_starved
0
1
11

MONITOR
1600
13
1678
58
# lost
beetle_lost
0
1
11

MONITOR
1682
13
1760
58
# locked
beetle_locked
0
1
11

MONITOR
1765
13
1843
58
# source
count source
0
1
11

MONITOR
1849
13
1927
58
NIL
day
0
1
11

MONITOR
1285
58
1404
103
# dispersing
beetle_dispersing
0
1
11

MONITOR
1408
58
1526
103
# infesting
beetle_infesting
0
1
11

MONITOR
1530
105
1649
150
# staying
beetle_staying
0
1
11

MONITOR
1654
105
1772
150
# emerged
beetle_emerged
0
1
11

MONITOR
1285
106
1404
151
# host sum
nhost
0
1
11

PLOT
1285
250
1771
589
beetle status
time [d]
beetles [n]
0.0
10.0
0.0
10.0
true
true
"" ""
PENS
"killed" 1.0 0 -16777216 true "" ""
"staying" 1.0 0 -7500403 true "" ""
"infesting" 1.0 0 -955883 true "" ""
"dispersing" 1.0 0 -13840069 true "" ""
"starved" 1.0 0 -13791810 true "" ""
"emerged" 1.0 0 -5825686 true "" ""
"locked" 1.0 0 -6459832 true "" ""
"sister brood" 1.0 0 -2064490 true "" ""
"removed" 1.0 0 -4079321 true "" ""

PLOT
1285
593
1445
750
beetle success
time [d]
survival [%]
0.0
10.0
0.0
20.0
true
false
"" ""
PENS
"hnatdie" 1.0 0 -7500403 true "" ""

INPUTBOX
455
900
684
960
seed
0.0
1
0
Number

TEXTBOX
460
960
683
984
\"0\" for random environment; \"any number\" for identical environment for each run
9
5.0
1

MONITOR
1285
154
1404
199
NIL
ngeneration
0
1
11

MONITOR
1653
154
1771
199
vol spruce [m^3]
sum [vol] of patches with [treespecies = 1]
2
1
11

MONITOR
1285
203
1405
248
vol damaged [m^3]
sum [vol] of infestedtree
2
1
11

BUTTON
138
10
245
43
standard values
set canopycover 100\nset meanheight-dec 20\nset sd-dec 10\nset meanheight-spruce 20\nset sd-spruce 10\nset perc-weak 0\n\nset deciduousprop 20\nset spotdiameter 1\nset seed 0\n\nset sourcetrees 20\n\nset moveangle 45\nset perceptdist 3\n\nset winddirection 270\nset windspeed 0\nset diffusionrate 12\n\nset climate \"warm\"\nset management-enabled true\nset management-method \"terrestrial\"\nset management-frequency 28\nset tree-cutting-delay 7\nset delay-of-management-measurements 14
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

MONITOR
1532
203
1652
248
% vol damaged
(sum [vol] of infestedtree / \n(sum [vol] of patches with [treespecies = 1])) * 100
2
1
11

BUTTON
17
562
246
595
NIL
create-open-area
T
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

TEXTBOX
20
599
243
632
AFTER SETUP: create open areas by left clicking inside world while this procedure is activated
9
5.0
1

INPUTBOX
697
815
926
875
path-to-output
NIL
1
0
String

SLIDER
16
219
245
252
meanheight-dec
meanheight-dec
15
40
20.0
1
1
m
HORIZONTAL

SLIDER
16
129
245
162
meanheight-spruce
meanheight-spruce
15
30
20.0
1
1
m
HORIZONTAL

SLIDER
16
251
245
284
sd-dec
sd-dec
0
50
20.0
1
1
%
HORIZONTAL

SLIDER
16
161
245
194
sd-spruce
sd-spruce
0
50
20.0
1
1
%
HORIZONTAL

TEXTBOX
18
197
240
219
mean and sd of height of spruces
9
5.0
1

TEXTBOX
699
878
919
900
storage path for export of asc raster file
9
5.0
1

MONITOR
1409
203
1529
248
% n damaged
(count infestedtree / \n(count patches with [ treespecies = 1 ])) * 100
2
1
11

PLOT
1611
592
1771
749
damaged trees
time [d]
trees [n]
0.0
10.0
0.0
20.0
true
false
"" ""
PENS
"ndam" 1.0 0 -2674135 true "" ""

PLOT
1448
593
1608
750
tree height
height
trees [n]
1.8
45.0
0.0
100.0
true
false
"" ""
PENS
"default" 1.0 1 -16777216 true "" ""

SLIDER
18
447
247
480
deciduousprop
deciduousprop
0
100
50.0
10
1
%
HORIZONTAL

CHOOSER
267
589
427
634
management-method
management-method
"terrestrial" "terrestrial with dogs" "remote sensing"
0

MONITOR
1654
203
1772
248
attractivn. expired
attractiveness-expiry
17
1
11

PLOT
1775
272
1935
432
management triggers
time [d]
surveys [n]
0.0
10.0
0.0
5.0
true
false
"" ""
PENS
"default" 1.0 2 -16777216 true "" ""

PLOT
1775
592
1937
750
removed trees
time [d]
trees [n]
0.0
10.0
0.0
10.0
true
false
"" ""
PENS
"default" 1.0 0 -8732573 true "" ""

PLOT
1775
434
1935
589
detection success
time [d]
rate [%]
0.0
10.0
0.0
100.0
true
false
"" ""
PENS
"default" 1.0 0 -16777216 true "" ""

CHOOSER
267
729
427
774
tree-cutting-delay
tree-cutting-delay
1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30
6

CHOOSER
268
797
430
842
delay-of-management-measurements
delay-of-management-measurements
0 15 30 45 60 35 56 14
7

TEXTBOX
272
639
460
662
select the management method
9
5.0
1

CHOOSER
267
654
425
699
management-frequency
management-frequency
1 7 14 21 28 35 42 49 56 63 70 77 84 91 98 105 112 119 126
4

TEXTBOX
274
704
462
727
frequency of the management measurements in days
9
5.0
1

TEXTBOX
272
779
460
802
delay of tree removal in days
9
5.0
1

TEXTBOX
274
844
436
893
delay of the start of the management measurements in days after the beginning of the season/simulation
9
5.0
1

CHOOSER
268
417
423
462
climate
climate
"warm" "moderate" "cold"
0

TEXTBOX
268
389
457
414
climate:
17
0.0
1

TEXTBOX
270
469
459
507
Sets season-start, season-end, swarming time frames, sister brood delay and the number of beetle generations
9
5.0
1

SWITCH
268
529
441
562
management-enabled
management-enabled
0
1
-1000

TEXTBOX
269
564
457
587
enable management measurements for this simulation
9
5.0
1

TEXTBOX
455
875
631
917
simulation:
17
0.0
1

MONITOR
1368
13
1515
58
# killed by management
beetle_killed_manag
17
1
11

SLIDER
17
308
246
341
perc-weak
perc-weak
0
100
0.0
1
1
NIL
HORIZONTAL

MONITOR
1530
59
1650
104
sister brood total
beetle_sisterbrood
17
1
11

SLIDER
268
258
441
291
meanenergy
meanenergy
6
20
8.0
0.1
1
NIL
HORIZONTAL

MONITOR
1653
59
1773
104
sister brood infesting
sisterbrood_infesting_count
17
1
11

MONITOR
1775
59
1928
104
NIL
total-prevented-beetles
17
1
11

SWITCH
457
803
620
836
winter-management
winter-management
0
1
-1000

CHOOSER
270
899
430
944
management-quality
management-quality
100 80
0

INPUTBOX
697
897
925
957
path-to-output-se
NIL
1
0
String

MONITOR
1409
105
1526
150
# infested trees
ninfestedtree
17
1
11

CHOOSER
19
705
244
750
decay
decay
30 50 70
1

CHOOSER
269
313
422
358
var_stay
var_stay
400 600 800
1

TEXTBOX
270
298
458
321
Beetle mean energy, default 8
9
5.0
1

TEXTBOX
19
346
204
369
percentage of weakened or vulnerable trees
9
5.0
1

TEXTBOX
704
960
854
990
storage path for export of asc raster file after beetle season end
9
5.0
1

TEXTBOX
272
363
460
386
Infestation attempt time in ticks (200 ticks = 1 day)
9
5.0
1

TEXTBOX
273
950
436
984
Sets the effort made while inspecting forests. Lower values than 100 lead to less detection probability.
9
5.0
1

TEXTBOX
19
753
207
776
Threshold in days when not fully occupied trees become unattractive
9
5.0
1

TEXTBOX
459
844
633
867
enables winter management, which gets executed directly before the simulation begins
9
5.0
1

@#$#@#$#@
## THE MODEL

Infestation Patterns Simulation - eXtended
(work in progress)


## RELATED MODELS

•	IPS (Kautz et al., 2014, 2016)
•	IPS-SPREADS (Pietzsch et al., 2021, 2023)


## REFERENCES

Kautz, M., Schopf, R., and Imron, M. A. (2014). Individual traits as drivers of spatial dispersal and infestation patterns in a host-bark beetle system. Ecol. Model. 273, 264–276. doi: 10.1016/j.ecolmodel.2013.11.022

Pietzsch, Bruno Walter; Peter, Felix Johannes; Berger, Uta (2021): The Effect of Sanitation Felling on the Spread of the European Spruce Bark Beetle—An Individual-Based Modeling Approach 4. In: Frontiers in Forests and Global Change 4, S. 1–15. DOI: 10.3389/ffgc.2021.704930.

@#$#@#$#@
default
true
0
Polygon -7500403 true true 150 5 40 250 150 205 260 250

airplane
true
0
Polygon -7500403 true true 150 0 135 15 120 60 120 105 15 165 15 195 120 180 135 240 105 270 120 285 150 270 180 285 210 270 165 240 180 180 285 195 285 165 180 105 180 60 165 15

arrow
true
0
Polygon -7500403 true true 150 0 0 150 105 150 105 293 195 293 195 150 300 150

box
false
0
Polygon -7500403 true true 150 285 285 225 285 75 150 135
Polygon -7500403 true true 150 135 15 75 150 15 285 75
Polygon -7500403 true true 15 75 15 225 150 285 150 135
Line -16777216 false 150 285 150 135
Line -16777216 false 150 135 15 75
Line -16777216 false 150 135 285 75

bug
true
0
Circle -7500403 true true 96 182 108
Circle -7500403 true true 110 127 80
Circle -7500403 true true 110 75 80
Line -7500403 true 150 100 80 30
Line -7500403 true 150 100 220 30

butterfly
true
0
Polygon -7500403 true true 150 165 209 199 225 225 225 255 195 270 165 255 150 240
Polygon -7500403 true true 150 165 89 198 75 225 75 255 105 270 135 255 150 240
Polygon -7500403 true true 139 148 100 105 55 90 25 90 10 105 10 135 25 180 40 195 85 194 139 163
Polygon -7500403 true true 162 150 200 105 245 90 275 90 290 105 290 135 275 180 260 195 215 195 162 165
Polygon -16777216 true false 150 255 135 225 120 150 135 120 150 105 165 120 180 150 165 225
Circle -16777216 true false 135 90 30
Line -16777216 false 150 105 195 60
Line -16777216 false 150 105 105 60

car
false
0
Polygon -7500403 true true 300 180 279 164 261 144 240 135 226 132 213 106 203 84 185 63 159 50 135 50 75 60 0 150 0 165 0 225 300 225 300 180
Circle -16777216 true false 180 180 90
Circle -16777216 true false 30 180 90
Polygon -16777216 true false 162 80 132 78 134 135 209 135 194 105 189 96 180 89
Circle -7500403 true true 47 195 58
Circle -7500403 true true 195 195 58

circle
false
0
Circle -7500403 true true 0 0 300

circle 2
false
0
Circle -7500403 true true 0 0 300
Circle -16777216 true false 30 30 240

cow
false
0
Polygon -7500403 true true 200 193 197 249 179 249 177 196 166 187 140 189 93 191 78 179 72 211 49 209 48 181 37 149 25 120 25 89 45 72 103 84 179 75 198 76 252 64 272 81 293 103 285 121 255 121 242 118 224 167
Polygon -7500403 true true 73 210 86 251 62 249 48 208
Polygon -7500403 true true 25 114 16 195 9 204 23 213 25 200 39 123

cylinder
false
0
Circle -7500403 true true 0 0 300

dot
false
0
Circle -7500403 true true 90 90 120

face happy
false
0
Circle -7500403 true true 8 8 285
Circle -16777216 true false 60 75 60
Circle -16777216 true false 180 75 60
Polygon -16777216 true false 150 255 90 239 62 213 47 191 67 179 90 203 109 218 150 225 192 218 210 203 227 181 251 194 236 217 212 240

face neutral
false
0
Circle -7500403 true true 8 7 285
Circle -16777216 true false 60 75 60
Circle -16777216 true false 180 75 60
Rectangle -16777216 true false 60 195 240 225

face sad
false
0
Circle -7500403 true true 8 8 285
Circle -16777216 true false 60 75 60
Circle -16777216 true false 180 75 60
Polygon -16777216 true false 150 168 90 184 62 210 47 232 67 244 90 220 109 205 150 198 192 205 210 220 227 242 251 229 236 206 212 183

fish
false
0
Polygon -1 true false 44 131 21 87 15 86 0 120 15 150 0 180 13 214 20 212 45 166
Polygon -1 true false 135 195 119 235 95 218 76 210 46 204 60 165
Polygon -1 true false 75 45 83 77 71 103 86 114 166 78 135 60
Polygon -7500403 true true 30 136 151 77 226 81 280 119 292 146 292 160 287 170 270 195 195 210 151 212 30 166
Circle -16777216 true false 215 106 30

flag
false
0
Rectangle -7500403 true true 60 15 75 300
Polygon -7500403 true true 90 150 270 90 90 30
Line -7500403 true 75 135 90 135
Line -7500403 true 75 45 90 45

flower
false
0
Polygon -10899396 true false 135 120 165 165 180 210 180 240 150 300 165 300 195 240 195 195 165 135
Circle -7500403 true true 85 132 38
Circle -7500403 true true 130 147 38
Circle -7500403 true true 192 85 38
Circle -7500403 true true 85 40 38
Circle -7500403 true true 177 40 38
Circle -7500403 true true 177 132 38
Circle -7500403 true true 70 85 38
Circle -7500403 true true 130 25 38
Circle -7500403 true true 96 51 108
Circle -16777216 true false 113 68 74
Polygon -10899396 true false 189 233 219 188 249 173 279 188 234 218
Polygon -10899396 true false 180 255 150 210 105 210 75 240 135 240

house
false
0
Rectangle -7500403 true true 45 120 255 285
Rectangle -16777216 true false 120 210 180 285
Polygon -7500403 true true 15 120 150 15 285 120
Line -16777216 false 30 120 270 120

leaf
false
0
Polygon -7500403 true true 150 210 135 195 120 210 60 210 30 195 60 180 60 165 15 135 30 120 15 105 40 104 45 90 60 90 90 105 105 120 120 120 105 60 120 60 135 30 150 15 165 30 180 60 195 60 180 120 195 120 210 105 240 90 255 90 263 104 285 105 270 120 285 135 240 165 240 180 270 195 240 210 180 210 165 195
Polygon -7500403 true true 135 195 135 240 120 255 105 255 105 285 135 285 165 240 165 195

line
true
0
Line -7500403 true 150 0 150 300

line half
true
0
Line -7500403 true 150 0 150 150

pentagon
false
0
Polygon -7500403 true true 150 15 15 120 60 285 240 285 285 120

person
false
0
Circle -7500403 true true 110 5 80
Polygon -7500403 true true 105 90 120 195 90 285 105 300 135 300 150 225 165 300 195 300 210 285 180 195 195 90
Rectangle -7500403 true true 127 79 172 94
Polygon -7500403 true true 195 90 240 150 225 180 165 105
Polygon -7500403 true true 105 90 60 150 75 180 135 105

plant
false
0
Rectangle -7500403 true true 135 90 165 300
Polygon -7500403 true true 135 255 90 210 45 195 75 255 135 285
Polygon -7500403 true true 165 255 210 210 255 195 225 255 165 285
Polygon -7500403 true true 135 180 90 135 45 120 75 180 135 210
Polygon -7500403 true true 165 180 165 210 225 180 255 120 210 135
Polygon -7500403 true true 135 105 90 60 45 45 75 105 135 135
Polygon -7500403 true true 165 105 165 135 225 105 255 45 210 60
Polygon -7500403 true true 135 90 120 45 150 15 180 45 165 90

sheep
false
15
Circle -1 true true 203 65 88
Circle -1 true true 70 65 162
Circle -1 true true 150 105 120
Polygon -7500403 true false 218 120 240 165 255 165 278 120
Circle -7500403 true false 214 72 67
Rectangle -1 true true 164 223 179 298
Polygon -1 true true 45 285 30 285 30 240 15 195 45 210
Circle -1 true true 3 83 150
Rectangle -1 true true 65 221 80 296
Polygon -1 true true 195 285 210 285 210 240 240 210 195 210
Polygon -7500403 true false 276 85 285 105 302 99 294 83
Polygon -7500403 true false 219 85 210 105 193 99 201 83

square
false
0
Rectangle -7500403 true true 30 30 270 270

square 2
false
0
Rectangle -7500403 true true 30 30 270 270
Rectangle -16777216 true false 60 60 240 240

star
false
0
Polygon -7500403 true true 151 1 185 108 298 108 207 175 242 282 151 216 59 282 94 175 3 108 116 108

target
false
0
Circle -7500403 true true 0 0 300
Circle -16777216 true false 30 30 240
Circle -7500403 true true 60 60 180
Circle -16777216 true false 90 90 120
Circle -7500403 true true 120 120 60

tree
false
0
Circle -7500403 true true 118 3 94
Rectangle -6459832 true false 120 195 180 300
Circle -7500403 true true 65 21 108
Circle -7500403 true true 116 41 127
Circle -7500403 true true 45 90 120
Circle -7500403 true true 104 74 152

triangle
false
0
Polygon -7500403 true true 150 30 15 255 285 255

triangle 2
false
0
Polygon -7500403 true true 150 30 15 255 285 255
Polygon -16777216 true false 151 99 225 223 75 224

truck
false
0
Rectangle -7500403 true true 4 45 195 187
Polygon -7500403 true true 296 193 296 150 259 134 244 104 208 104 207 194
Rectangle -1 true false 195 60 195 105
Polygon -16777216 true false 238 112 252 141 219 141 218 112
Circle -16777216 true false 234 174 42
Rectangle -7500403 true true 181 185 214 194
Circle -16777216 true false 144 174 42
Circle -16777216 true false 24 174 42
Circle -7500403 false true 24 174 42
Circle -7500403 false true 144 174 42
Circle -7500403 false true 234 174 42

turtle
true
0
Polygon -10899396 true false 215 204 240 233 246 254 228 266 215 252 193 210
Polygon -10899396 true false 195 90 225 75 245 75 260 89 269 108 261 124 240 105 225 105 210 105
Polygon -10899396 true false 105 90 75 75 55 75 40 89 31 108 39 124 60 105 75 105 90 105
Polygon -10899396 true false 132 85 134 64 107 51 108 17 150 2 192 18 192 52 169 65 172 87
Polygon -10899396 true false 85 204 60 233 54 254 72 266 85 252 107 210
Polygon -7500403 true true 119 75 179 75 209 101 224 135 220 225 175 261 128 261 81 224 74 135 88 99

wheel
false
0
Circle -7500403 true true 3 3 294
Circle -16777216 true false 30 30 240
Line -7500403 true 150 285 150 15
Line -7500403 true 15 150 285 150
Circle -7500403 true true 120 120 60
Line -7500403 true 216 40 79 269
Line -7500403 true 40 84 269 221
Line -7500403 true 40 216 269 79
Line -7500403 true 84 40 221 269

wolf
false
0
Polygon -16777216 true false 253 133 245 131 245 133
Polygon -7500403 true true 2 194 13 197 30 191 38 193 38 205 20 226 20 257 27 265 38 266 40 260 31 253 31 230 60 206 68 198 75 209 66 228 65 243 82 261 84 268 100 267 103 261 77 239 79 231 100 207 98 196 119 201 143 202 160 195 166 210 172 213 173 238 167 251 160 248 154 265 169 264 178 247 186 240 198 260 200 271 217 271 219 262 207 258 195 230 192 198 210 184 227 164 242 144 259 145 284 151 277 141 293 140 299 134 297 127 273 119 270 105
Polygon -7500403 true true -1 195 14 180 36 166 40 153 53 140 82 131 134 133 159 126 188 115 227 108 236 102 238 98 268 86 269 92 281 87 269 103 269 113

x
false
0
Polygon -7500403 true true 270 75 225 30 30 225 75 270
Polygon -7500403 true true 30 75 75 30 270 225 225 270
@#$#@#$#@
NetLogo 6.4.0
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
<experiments>
  <experiment name="APP_moderate" repetitions="10" sequentialRunOrder="false" runMetricsEveryStep="false">
    <setup>setup</setup>
    <go>go</go>
    <metric>base-day</metric>
    <metric>day</metric>
    <metric>beetle_killed</metric>
    <metric>beetle_killed_manag</metric>
    <metric>beetle_starved</metric>
    <metric>beetle_lost</metric>
    <metric>beetle_staying</metric>
    <metric>beetle_dispersing</metric>
    <metric>beetle_emerged</metric>
    <metric>beetle_infesting</metric>
    <metric>beetle_percentsucc</metric>
    <metric>beetle_sisterbrood</metric>
    <metric>sisterbrood_infesting_count</metric>
    <metric>ninfestedtree</metric>
    <metric>ninfestedtree_se</metric>
    <metric>vol_spruce</metric>
    <metric>vol_damaged_inf</metric>
    <metric>vol_damaged_inf_se</metric>
    <metric>removed-trees</metric>
    <metric>total-removed-volume</metric>
    <metric>total-prevented-beetles</metric>
    <metric>management-triggered</metric>
    <metric>successful-detections</metric>
    <metric>not-successful-detections</metric>
    <metric>tree-removal-exec</metric>
    <metric>attractiveness-expiry</metric>
    <metric>connectivity</metric>
    <enumeratedValueSet variable="management-enabled">
      <value value="true"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="delay-of-management-measurements">
      <value value="56"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="climate">
      <value value="&quot;moderate&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="management-frequency">
      <value value="14"/>
      <value value="28"/>
      <value value="42"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="management-method">
      <value value="&quot;remote sensing&quot;"/>
      <value value="&quot;terrestrial&quot;"/>
      <value value="&quot;terrestrial with dogs&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="management-quality">
      <value value="80"/>
      <value value="100"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="deciduousprop">
      <value value="0"/>
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sourcetrees">
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="tree-cutting-delay">
      <value value="7"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="decay">
      <value value="50"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="var_stay">
      <value value="600"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="distpattern">
      <value value="&quot;clustered&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sourcepos">
      <value value="&quot;random-clustered&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="perc-weak">
      <value value="0"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="canopycover">
      <value value="100"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="meanenergy">
      <value value="8"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="meanheight-spruce">
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sd-spruce">
      <value value="10"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="windspeed">
      <value value="0"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="winddirection">
      <value value="270"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="seed">
      <value value="0"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="meanheight-dec">
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sd-dec">
      <value value="10"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="spotdiameter">
      <value value="1"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="winter-management">
      <value value="false"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="APP_moderate_12" repetitions="5" sequentialRunOrder="false" runMetricsEveryStep="false">
    <setup>setup</setup>
    <go>go</go>
    <metric>base-day</metric>
    <metric>day</metric>
    <metric>beetle_killed</metric>
    <metric>beetle_killed_manag</metric>
    <metric>beetle_starved</metric>
    <metric>beetle_lost</metric>
    <metric>beetle_staying</metric>
    <metric>beetle_dispersing</metric>
    <metric>beetle_emerged</metric>
    <metric>beetle_infesting</metric>
    <metric>beetle_percentsucc</metric>
    <metric>beetle_sisterbrood</metric>
    <metric>sisterbrood_infesting_count</metric>
    <metric>ninfestedtree</metric>
    <metric>ninfestedtree_se</metric>
    <metric>vol_spruce</metric>
    <metric>vol_damaged_inf</metric>
    <metric>vol_damaged_inf_se</metric>
    <metric>removed-trees</metric>
    <metric>total-removed-volume</metric>
    <metric>total-prevented-beetles</metric>
    <metric>management-triggered</metric>
    <metric>successful-detections</metric>
    <metric>not-successful-detections</metric>
    <metric>tree-removal-exec</metric>
    <metric>attractiveness-expiry</metric>
    <metric>connectivity</metric>
    <enumeratedValueSet variable="management-enabled">
      <value value="true"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="delay-of-management-measurements">
      <value value="56"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="climate">
      <value value="&quot;moderate&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="management-frequency">
      <value value="84"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="management-method">
      <value value="&quot;remote sensing&quot;"/>
      <value value="&quot;terrestrial&quot;"/>
      <value value="&quot;terrestrial with dogs&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="management-quality">
      <value value="80"/>
      <value value="100"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="deciduousprop">
      <value value="0"/>
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sourcetrees">
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="tree-cutting-delay">
      <value value="7"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="decay">
      <value value="50"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="var_stay">
      <value value="600"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="distpattern">
      <value value="&quot;clustered&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sourcepos">
      <value value="&quot;random-clustered&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="perc-weak">
      <value value="0"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="canopycover">
      <value value="100"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="meanenergy">
      <value value="8"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="meanheight-spruce">
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sd-spruce">
      <value value="10"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="windspeed">
      <value value="0"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="winddirection">
      <value value="270"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="seed">
      <value value="0"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="meanheight-dec">
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sd-dec">
      <value value="10"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="spotdiameter">
      <value value="1"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="winter-management">
      <value value="false"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="APP_moderate_8" repetitions="5" sequentialRunOrder="false" runMetricsEveryStep="false">
    <setup>setup</setup>
    <go>go</go>
    <metric>base-day</metric>
    <metric>day</metric>
    <metric>beetle_killed</metric>
    <metric>beetle_killed_manag</metric>
    <metric>beetle_starved</metric>
    <metric>beetle_lost</metric>
    <metric>beetle_staying</metric>
    <metric>beetle_dispersing</metric>
    <metric>beetle_emerged</metric>
    <metric>beetle_infesting</metric>
    <metric>beetle_percentsucc</metric>
    <metric>beetle_sisterbrood</metric>
    <metric>sisterbrood_infesting_count</metric>
    <metric>ninfestedtree</metric>
    <metric>ninfestedtree_se</metric>
    <metric>vol_spruce</metric>
    <metric>vol_damaged_inf</metric>
    <metric>vol_damaged_inf_se</metric>
    <metric>removed-trees</metric>
    <metric>total-removed-volume</metric>
    <metric>total-prevented-beetles</metric>
    <metric>management-triggered</metric>
    <metric>successful-detections</metric>
    <metric>not-successful-detections</metric>
    <metric>tree-removal-exec</metric>
    <metric>attractiveness-expiry</metric>
    <metric>connectivity</metric>
    <enumeratedValueSet variable="management-enabled">
      <value value="true"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="delay-of-management-measurements">
      <value value="56"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="climate">
      <value value="&quot;moderate&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="management-frequency">
      <value value="56"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="management-method">
      <value value="&quot;remote sensing&quot;"/>
      <value value="&quot;terrestrial&quot;"/>
      <value value="&quot;terrestrial with dogs&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="management-quality">
      <value value="80"/>
      <value value="100"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="deciduousprop">
      <value value="0"/>
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sourcetrees">
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="tree-cutting-delay">
      <value value="7"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="decay">
      <value value="50"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="var_stay">
      <value value="600"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="distpattern">
      <value value="&quot;clustered&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sourcepos">
      <value value="&quot;random-clustered&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="perc-weak">
      <value value="0"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="canopycover">
      <value value="100"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="meanenergy">
      <value value="8"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="meanheight-spruce">
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sd-spruce">
      <value value="10"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="windspeed">
      <value value="0"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="winddirection">
      <value value="270"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="seed">
      <value value="0"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="meanheight-dec">
      <value value="20"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="sd-dec">
      <value value="10"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="spotdiameter">
      <value value="1"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="winter-management">
      <value value="false"/>
    </enumeratedValueSet>
  </experiment>
</experiments>
@#$#@#$#@
@#$#@#$#@
default
0.0
-0.2 0 0.0 1.0
0.0 1 1.0 0.0
0.2 0 0.0 1.0
link direction
true
0
Line -7500403 true 150 150 90 180
Line -7500403 true 150 150 210 180
@#$#@#$#@
0
@#$#@#$#@
