function R=analyzeVibration(x,Fs)
% Frequency and time-domain vibration features.
[f,A]=calculateFFT(x,Fs); [amp,i]=max(A);
R=struct('rms',sqrt(mean(x(:).^2)),'peak',max(abs(x(:))), ...
 'dominantFrequency',f(i),'dominantAmplitude',amp,'frequency',f,'spectrum',A);
end
