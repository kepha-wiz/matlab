function R=analyzeEMI(measured,Fs,threshold)
% Sensor anomaly indicator. A flag is not proof of EMI as the physical cause.
baseline=movmean(measured(:),Fs); residual=measured(:)-baseline;
[f,A]=calculateFFT(residual,Fs); [amp,i]=max(A);
R=struct('residual',residual,'rms',calculateRMS(residual,Fs/2), ...
 'flag',calculateRMS(residual,Fs/2)>threshold,'dominantFrequency',f(i),'peakAmplitude',amp);
end
