  == Problem Statement 
  _Marine heat waves (MHWs)_ are discrete periods of prolonged anomalously warm ocean temperatures that pose significant threats to marine ecosystems, fisheries, and coastal economies. Accurate prediction of these extreme events is critical for enabling proactive management strategies and mitigating their ecological and economic impacts across the globe (see @heat_wave_map). Furthermore, human induced climate change has caused a 50 per cent increase in MHWs between 2011 and 2021 - with current predictions approximating that by the end of the century, MHWs could be 20 to 50 times more frequent, and 10 times more intense @Geographical2025. 

  #figure(
    image("../images/heat_wave_map.png", width: 90%),
    caption: [
      Map showing the distribution of MHWs across the world in a period of 30 days in 2023
    ]
  ) <heat_wave_map>

  In the past, predictions of Sea Surface Temperatures (SSTs) - and as an extension detecting future MHWs - has been done with large, physics based simulations that run fluid simulations of the atmosphere on large super-computers. These simulations take long times to run and are very expensive (both in memory and cost) - with this latency in extreme events being of life-threatening importance. As per ScienceInsider: _"running them can take weeks or longer... consuming megawatts of electric power"_ @Science2024

  Machine Learning models have been a direct solution to this issue, creating predictions that can be quickly trained and run on far less compute. The speed of these models is a major development, however the accuracy has been a field that has been continually developing over recent years. One technique - which we will explore in this thesis - aims to resolve this accuracy through using the physical equations directly in the model's loss function.  This allows the complex nature of the real life systems and processes (see @processes) to directly impact the results of the model and align them closer to the dynamics equations that truly govern the data. Current implementations of this process show an increase in prediction skill for weather related predictions @Verma2024, however applying this to MWHs is yet to be explored.

  #figure(
    image("../images/processes.png", width: 90%),
    caption: [
      Multiple oceanic and atmospheric processes that collectively determine SST variability and contribute to the formation of marine heat waves.
    ]
  ) <processes>


  This thesis proposes `SeaSeer`, a model for predicting MWHs using a physics-informed machine-learning model. Through this thesis, benchmarking against the current top of the line models will reveal the effectiveness of the model in areas such as speed, accuracy, and reliability. It will aim to reveal how using the physics of the system within the training stages can produce more accurate results, and thus better predictions that can be used to reduce the risk of MHWs for those they might influence.

  == Motivation 
  As aforementioned, MHWs can have devastating impacts on marine ecosystems and coastal communities. These extreme events trigger harmful algal blooms that produce toxins dangerous to both marine life and humans, displace critical ocean habitats forcing species migrations, alter distributions and populations of commercially important fish stocks, increase human-wildlife conflict as animals seek new territories, and cause fishery disasters that threaten food security and livelihoods. Beyond ecological damage, MHWs contribute to coral bleaching events that destroy reef systems supporting billions of dollars in tourism and coastal protection, and can intensify tropical cyclones by providing additional ocean heat energy. The economic costs are substantial: the MHW in 2011 in Western Australia's Shark Bay killed 34% of seagrass, releasing between 2 and 9 million tonnes of CO2 into the atmosphere - estimating a cost of \$4.4 Billion AUD @Hobday2021.

  Reliable forecasts of these climate extremes using `SeaSeer` would empower marine stakeholders to take anticipatory action rather than reactive measures. Fishery managers could implement temporary closures or adjust quotas before stocks collapse, aquaculture operators could relocate equipment or adjust feeding schedules, conservation organizations could deploy emergency cooling systems for vulnerable coral reefs, and coastal communities could prepare for associated risks like harmful algal blooms or intensified storms. This shift from reactive crisis management to proactive risk mitigation improves resilience, reduces economic losses, and ultimately saves lives by enabling evidence-based decision making with sufficient lead time to act. 

  For the industry partner - Accenture - this thesis provides an opportunity to explore cutting-edge technology that could apply to many of its clients across the globe. Accenture serves clients in diverse sectors including climate risk management, maritime operations, insurance, fisheries, and coastal infrastructure, all of whom face increasing exposure to ocean-related climate extremes. Accenture is investing heavily in AI and machine learning capabilities, positioning itself as a leader in responsible AI deployment. This thesis allows them to explore novel model architectures that balance data-driven performance with physical constraints, addressing a key challenge in scientific machine learning. The methodologies developed here are transferable beyond ocean forecasting to other domains where physical laws govern system behavior, such as energy grid optimization, supply chain logistics under environmental constraints, and climate adaptation planning. 



== Objectives 
Having a clear scope for the project is imperative for the completion of a feasible thesis within the six months of time. Objectives _within_ the scope of the thesis will be:
- Develop a physics-informed diffusion model architecture that incorporates ocean heat budget equations as constraints during the training process, ensuring predictions respect fundamental conservation laws
- Curate and preprocess a comprehensive dataset of historical SST observations, atmospheric forcing variables (heat fluxes, wind stress), and oceanographic data (mixed layer depth, currents) for a selected regional domain with high MHW activity
- Train the SeaSeer model on historical data spanning multiple decades to capture seasonal variability, interannual patterns, and extreme events
- Generate probabilistic forecasts of SST and MHW occurrence at multiple lead times (1, 3, 6, and 12 months) to assess predictability horizons
- Benchmark model performance against current state-of-the-art approaches including large multimodel ensembles of global climate forecasts @Jacox2022, pure data-driven deep learning models, and persistence/climatology baselines
- Evaluate predictions using standard MHW detection metrics (frequency, duration, intensity, cumulative intensity) and probabilistic forecast skill scores
- Analyze the learned model representations to understand how physics-informed constraints influence predictions and identify which physical processes the model captures most effectively
- Quantify the computational efficiency gains compared to traditional numerical ocean models in terms of training time, inference speed, and hardware requirements
- Provide a thorough analysis of model strengths, limitations, failure modes, and recommendations for future improvements and operational considerations

Objectives not in the scope are:
- Development of new ocean circulation models or modifications to existing numerical ocean models
- Real-time operational deployment of the forecasting system or integration with existing operational centers
- Global-scale forecasting - the focus will be on a specific regional domain with sufficient observational data and known MHW activity
- Economic impact assessment, cost-benefit analysis, or detailed policy recommendations for stakeholders
- Extension to other types of extreme ocean events beyond temperature anomalies (e.g., marine cold spells, ocean acidification events, marine heatwaves in subsurface layers)

