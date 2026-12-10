# CKS HydroGuard
**CKS Technologies — Intelligent Monitoring Through Engineering**

MATLAB-only simulation prototype for synthetic electromagnetic-interference-like sensor disturbance and structural vibration monitoring.

## Run
Open MATLAB in this folder and execute:
```matlab
main
```
Run tests:
```matlab
addpath(genpath(pwd));
results = runAllTests();
```

## Features
- Native MATLAB dashboard.
- Five predefined synthetic scenarios.
- Water-level reference and disturbed measurement.
- EMI-like residual RMS indicator.
- Structural vibration monitoring and RMS.
- FFT, z-score anomaly helper, correlation helper.
- Simplified mass-spring-damper integration helper.
- Event table, CSV/MAT export and HTML report.

## Requirements
MATLAB R2022b or newer recommended. No Simulink or optional toolboxes intentionally required.

## Safety
This is a synthetic educational prototype. It must not control spillway gates, turbines, PLCs or safety systems. The thresholds and structural parameters are illustrative and are not validated for any real hydroelectric facility.
