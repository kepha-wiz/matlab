# Technical Documentation

## Scope
HydroGuard is a MATLAB-only synthetic monitoring/research prototype. It is not a validated structural health monitor, electromagnetic compatibility instrument, or industrial safety system.

## Water-level signal
`h(t)=h0+A1 sin(2πf1t)+A2 sin(2πf2t)`. Measured signal is `y(t)=h(t)+n(t)+e(t)`, where `n` is synthetic measurement noise and `e` is an injected test disturbance.

## EMI-like indicator
A moving baseline is removed from the sensor signal. Residual moving RMS is compared with a configurable threshold. This flags unusual measurement energy but cannot prove EMI caused it. The demonstration disturbance is a constructed waveform, not a physical electromagnetic field solver.

## Vibration
A real simplified single-degree-of-freedom oscillator obeys `m x'' + c x' + kx = F(t)`. `simulateStructure` implements semi-implicit Euler integration. The demo scenarios also use directly generated synthetic vibration traces to create repeatable cases.

## RMS and FFT
Moving RMS is `sqrt(mean(x²))`. FFT frequency bins are `f_k=k Fs/N`; bin spacing is `Fs/N`. The FFT helper removes the mean and produces a single-sided amplitude spectrum. Spectral leakage can occur for non-coherent records.

## Anomaly score
Feature z-scores are `(feature-mean)/standardDeviation`. The maximum absolute z-score is compared with a threshold. It is not a probability and does not implement Isolation Forest.

## Correlation
Pearson correlation is descriptive only; correlation does not establish causation.

## Calibration
All thresholds and model values are illustrative. Real deployment requires calibrated instruments, site-specific data, synchronized measurements, uncertainty analysis, validation, qualified engineering review and independent safety assessment.
