function S=simulateScenario(c,scenario)
% Generate reproducible synthetic water-sensor and vibration data.
rng(7); Fs=c.Fs; t=(0:1/Fs:c.Duration-1/Fs)'; n=numel(t);
ref=c.WaterMean+.25*sin(2*pi*.025*t)+.04*sin(2*pi*.12*t);
water=ref+c.WaterNoise*randn(n,1); emi=zeros(n,1);
v=.025*sin(2*pi*4*t)+.012*sin(2*pi*9*t)+.008*randn(n,1);
switch scenario
 case 'Normal operation'
 case {'EMI disturbance','Multiple anomalies'}
  windows=[12 16;34 38;49 51];
  for k=1:size(windows,1)
   ix=t>=windows(k,1)&t<=windows(k,2); tau=t(ix)-windows(k,1);
   emi(ix)=.22*sin(2*pi*28*tau)+.10*sin(2*pi*43*tau);
  end
 case 'Vibration abnormality'
 case 'Gradual structural change'
  ramp=max(0,min(1,(t-15)/30));
  v=v+(.012+.055*ramp).*sin(2*pi*(4+1.8*ramp).*t);
end
if any(strcmp(scenario,{'Vibration abnormality','Multiple anomalies'}))
 ix=t>=27&t<=43; v(ix)=v(ix)+.095*sin(2*pi*7.5*t(ix))+.035*sin(2*pi*13*t(ix));
end
water=water+emi;
em=calculateRMS(water-movmean(water,Fs),round(Fs/2));
vr=calculateRMS(v,Fs);
ef=em>c.EMIThreshold; vf=vr>c.VibrationThreshold;
events=table('Size',[0 4],'VariableTypes',{'double','string','string','string'}, ...
 'VariableNames',{'Time_s','Category','Severity','Message'});
events=addEvents(events,t,ef,"EMI",em,c.EMIThreshold);
events=addEvents(events,t,vf,"VIBRATION",vr,c.VibrationThreshold);
S=struct('t',t,'waterRef',ref,'water',water,'emiMetric',em,'emiFlag',ef, ...
 'vibration',v,'vibrationRMS',vr,'vibrationFlag',vf,'events',events,'scenario',scenario);
end
function E=addEvents(E,t,flag,cat,m,thr)
d=diff([false;flag(:);false]); starts=find(d==1);
for q=1:numel(starts)
 i=starts(q); sev="MODERATE"; if m(i)>2*thr, sev="HIGH"; end
 E=[E;{t(i),cat,sev,cat+" indicator exceeded configured threshold."}]; %#ok<AGROW>
end
end
