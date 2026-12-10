function R=detectAnomalies(features,normalFeatures,threshold)
% Base-MATLAB feature z-score anomaly detector; not a probability estimate.
if nargin<3, threshold=3.5; end
mu=mean(normalFeatures,1); sd=std(normalFeatures,0,1); sd(sd<eps)=1;
z=(features-mu)./sd; score=max(abs(z),[],2);
R=struct('zScore',z,'score',score,'flag',score>threshold,'threshold',threshold);
end
