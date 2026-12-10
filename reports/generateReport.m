function generateReport(S,folder)
% Write a compact HTML monitoring report.
if nargin<2, folder=pwd; end
fid=fopen(fullfile(folder,'CKS_HydroGuard_Report.html'),'w');
if fid<0, error('Cannot create report in selected folder.'); end
cl=onCleanup(@()fclose(fid));
fprintf(fid,'<html><body style="font-family:Arial"><h1>CKS Technologies | HydroGuard</h1>');
fprintf(fid,'<h2>Simulation Monitoring Report</h2><p>Generated: %s</p>',datestr(now));
fprintf(fid,'<p>Scenario: %s | Duration: %.1f seconds</p>',S.scenario,S.t(end));
fprintf(fid,'<p>EMI warning samples: %d</p><p>Vibration warning samples: %d</p>', ...
 sum(S.emiFlag),sum(S.vibrationFlag));
fprintf(fid,'<p>Educational synthetic simulation only. Not a certified safety system.</p></body></html>');
end
