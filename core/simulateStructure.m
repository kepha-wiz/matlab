function S=simulateStructure(c,t,F)
% Single-degree-of-freedom model m*x''+c*x'+k*x=F using semi-implicit Euler.
p=c.Structure; dt=1/c.Fs; n=numel(t); x=zeros(n,1); v=x; a=x;
for i=1:n-1
 a(i)=(F(i)-p.damping*v(i)-p.stiffness*x(i))/p.mass;
 v(i+1)=v(i)+a(i)*dt; x(i+1)=x(i)+v(i+1)*dt;
end
a(n)=(F(n)-p.damping*v(n)-p.stiffness*x(n))/p.mass;
S=struct('displacement',x,'velocity',v,'acceleration',a,'force',F);
end
