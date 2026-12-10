function c=defaultConfig
% Illustrative parameters; not representative of any real facility.
c.Fs=200; c.Duration=60; c.WaterMean=8; c.WaterNoise=.015;
c.EMIThreshold=.045; c.VibrationThreshold=.055;
c.Structure.mass=1200; c.Structure.damping=180; c.Structure.stiffness=2.5e5;
end
