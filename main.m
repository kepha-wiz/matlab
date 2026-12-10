function main
% CKS HydroGuard: MATLAB-only synthetic monitoring prototype.
% Run: main. Monitoring/research only; never connect to plant controls.
cfg=defaultConfig(); S=[];
f=uifigure('Name','CKS HydroGuard | CKS Technologies','Position',[80 70 1300 820], ...
    'Color',[.075 .09 .12]);
g=uigridlayout(f,[3 4]); g.RowHeight={65,'1x',170}; g.ColumnWidth={'1x','1x','1x','1x'};
g.Padding=[14 14 14 14]; g.RowSpacing=10; g.ColumnSpacing=10;
h=uipanel(g,'BackgroundColor',[.12 .15 .19],'BorderType','none');
h.Layout.Row=1; h.Layout.Column=[1 4];
hg=uigridlayout(h,[1 2]); hg.ColumnWidth={'1x','1x'};
uilabel(hg,'Text','CKS HYDROGUARD  |  INTELLIGENT MONITORING THROUGH ENGINEERING', ...
 'FontSize',19,'FontWeight','bold','FontColor',[.35 .82 .91]);
status=uilabel(hg,'Text','● READY','FontSize',16,'FontWeight','bold', ...
 'FontColor',[.35 .85 .55],'HorizontalAlignment','right');
a=uiaxes(g); a.Layout.Row=2; a.Layout.Column=[1 2]; style(a,'Water-Level Sensor','Time (s)','Level (m)');
b=uiaxes(g); b.Layout.Row=2; b.Layout.Column=[3 4]; style(b,'Structural Vibration','Time (s)','Displacement (a.u.)');
p=uipanel(g,'BackgroundColor',[.12 .15 .19]); p.Layout.Row=3; p.Layout.Column=[1 4];
pg=uigridlayout(p,[2 5]); pg.RowHeight={30,'1x'}; pg.ColumnWidth={'1x','1x','1x','1x','2x'};
scenario=uidropdown(pg,'Items',{'Normal operation','EMI disturbance','Vibration abnormality','Multiple anomalies','Gradual structural change'});
scenario.Layout.Row=1; scenario.Layout.Column=1;
start= uibutton(pg,'Text','Run Scenario','ButtonPushedFcn',@run); start.Layout.Row=1; start.Layout.Column=2;
export= uibutton(pg,'Text','Export CSV / MAT','ButtonPushedFcn',@saveData); export.Layout.Row=1; export.Layout.Column=3;
report= uibutton(pg,'Text','Generate Report','ButtonPushedFcn',@makeReport); report.Layout.Row=1; report.Layout.Column=4;
tbl=uitable(pg,'Data',cell(0,4),'ColumnName',{'Time (s)','Category','Severity','Message'});
tbl.Layout.Row=[1 2]; tbl.Layout.Column=5;
metrics=uilabel(pg,'Text','EMI: --     Vibration: --     Correlation: --', ...
 'FontColor',[.88 .91 .94],'FontSize',13);
metrics.Layout.Row=2; metrics.Layout.Column=[1 4];

    function run(~,~)
        try
            S=simulateScenario(cfg,scenario.Value);
            plot(a,S.t,S.waterRef,'Color',[.3 .75 .9]); hold(a,'on');
            plot(a,S.t,S.water,'Color',[.95 .65 .25]); hold(a,'off');
            legend(a,{'Reference','Measured'},'Location','best');
            plot(b,S.t,S.vibration,'Color',[.35 .82 .62]);
            if any(S.emiFlag) && any(S.vibrationFlag)
                status.Text='● MULTIPLE ANOMALIES'; status.FontColor=[1 .35 .25];
            elseif any(S.emiFlag) || any(S.vibrationFlag)
                status.Text='● WARNING'; status.FontColor=[1 .7 .25];
            else
                status.Text='● NORMAL'; status.FontColor=[.35 .85 .55];
            end
            metrics.Text=sprintf('EMI flagged samples: %d     Vibration flagged samples: %d     Correlation: %.3f', ...
                sum(S.emiFlag),sum(S.vibrationFlag),correlateSensors(S.emiMetric,S.vibrationRMS));
            if ~isempty(S.events), tbl.Data=table2cell(S.events(:,1:4)); else, tbl.Data=cell(0,4); end
        catch err
            uialert(f,err.message,'Simulation error');
        end
    end
    function saveData(~,~)
        if isempty(S), uialert(f,'Run a scenario first.','No data'); return; end
        [file,path]=uiputfile('CKS_HydroGuard.csv'); if isequal(file,0), return; end
        exportSimulationData(S,fullfile(path,file));
    end
    function makeReport(~,~)
        if isempty(S), uialert(f,'Run a scenario first.','No data'); return; end
        generateReport(S,pwd);
        uialert(f,'HTML report created in the current folder.','Report complete');
    end
end
function style(ax,t,x,y)
ax.Color=[.09 .11 .14]; ax.XColor=[.8 .84 .9]; ax.YColor=[.8 .84 .9];
ax.GridColor=[.4 .45 .5]; ax.GridAlpha=.3; grid(ax,'on');
title(ax,t,'Color',[.9 .94 .97]); xlabel(ax,x); ylabel(ax,y);
end
