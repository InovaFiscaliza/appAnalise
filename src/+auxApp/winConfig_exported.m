classdef winConfig_exported < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                     matlab.ui.Figure
        GridLayout                   matlab.ui.container.GridLayout
        DockModule                   matlab.ui.container.GridLayout
        DockCloseButton              matlab.ui.control.Image
        DockUndockButton             matlab.ui.control.Image
        SubTabGroup                  matlab.ui.container.TabGroup
        SubTab1                      matlab.ui.container.Tab
        SubGrid1                     matlab.ui.container.GridLayout
        openAuxiliarApp2Debug        matlab.ui.control.CheckBox
        openAuxiliarAppAsDocked      matlab.ui.control.CheckBox
        versionInfo                  matlab.ui.control.Label
        tool_RFDataHubButton         matlab.ui.control.Image
        tool_versionInfoRefresh      matlab.ui.control.Image
        versionInfoLabel             matlab.ui.control.Label
        SubTab2                      matlab.ui.container.Tab
        SubGrid2                     matlab.ui.container.GridLayout
        analysis_ElevationPanel      matlab.ui.container.Panel
        analysis_ElevationGrid       matlab.ui.container.GridLayout
        elevationForceSearch         matlab.ui.control.CheckBox
        elevationNPoints             matlab.ui.control.DropDown
        elevationNPointsLabel        matlab.ui.control.Label
        elevationAPIServer           matlab.ui.control.DropDown
        elevationAPIServerLabel      matlab.ui.control.Label
        configAnalysisLabel3         matlab.ui.control.Label
        analysis_GraphicsPanel       matlab.ui.container.Panel
        analysis_GraphicsGrid        matlab.ui.container.GridLayout
        InitialBW_kHz                matlab.ui.control.Spinner
        InitialBW_kHzLabel           matlab.ui.control.Label
        yOccupancyScale              matlab.ui.control.DropDown
        yOccupancyScaleLabel         matlab.ui.control.Label
        configAnalysisLabel2         matlab.ui.control.Label
        analysis_FilePanel           matlab.ui.container.Panel
        analysis_FileGrid            matlab.ui.container.GridLayout
        emissionClassification       matlab.ui.control.CheckBox
        channelManualMode            matlab.ui.control.CheckBox
        mergeDistance                matlab.ui.control.Spinner
        mergeLabel2                  matlab.ui.control.Label
        mergeAntenna                 matlab.ui.control.CheckBox
        mergeDataType                matlab.ui.control.CheckBox
        mergeLabel1                  matlab.ui.control.Label
        SortMethod                   matlab.ui.control.DropDown
        SortMethodLabel              matlab.ui.control.Label
        InputType                    matlab.ui.control.DropDown
        InputTypeLabel               matlab.ui.control.Label
        configAnalysisRefresh        matlab.ui.control.Image
        configAnalysisLabel1         matlab.ui.control.Label
        SubTab3                      matlab.ui.container.Tab
        SubGrid3                     matlab.ui.container.GridLayout
        reportPanel                  matlab.ui.container.Panel
        reportGrid_2                 matlab.ui.container.GridLayout
        prjFileCompressionMode       matlab.ui.control.DropDown
        prjFileCompressionModeLabel  matlab.ui.control.Label
        reportBinningPanel           matlab.ui.container.Panel
        reportBinningGrid            matlab.ui.container.GridLayout
        reportBinningFcn             matlab.ui.control.DropDown
        reportBinningFcnLabel        matlab.ui.control.Label
        reportBinningLength          matlab.ui.control.Spinner
        reportBinningLengthLabel     matlab.ui.control.Label
        reportBinningLabel           matlab.ui.control.Label
        reportImgDpi                 matlab.ui.control.DropDown
        reportImgFormat              matlab.ui.control.DropDown
        reportImageLabel             matlab.ui.control.Label
        reportBasemap                matlab.ui.control.DropDown
        reportBasemapLabel           matlab.ui.control.Label
        reportLabel                  matlab.ui.control.Label
        eFiscalizaPanel              matlab.ui.container.Panel
        eFiscalizaGrid               matlab.ui.container.GridLayout
        MacrothemesList              matlab.ui.control.EditField
        MacrothemesButton            matlab.ui.control.Image
        MacrothemesLabel             matlab.ui.control.Label
        reportUnit                   matlab.ui.control.DropDown
        reportUnitLabel              matlab.ui.control.Label
        reportSystem                 matlab.ui.control.DropDown
        reportSystemLabel            matlab.ui.control.Label
        eFiscalizaRefresh            matlab.ui.control.Image
        eFiscalizaLabel              matlab.ui.control.Label
        SubTab4                      matlab.ui.container.Tab
        SubGrid4                     matlab.ui.container.GridLayout
        userPathButton               matlab.ui.control.Image
        userPath                     matlab.ui.control.EditField
        userPathLabel                matlab.ui.control.Label
        DataHubPOSTButton            matlab.ui.control.Image
        DataHubPOST                  matlab.ui.control.EditField
        DATAHUBPOSTLabel             matlab.ui.control.Label
        Toolbar                      matlab.ui.container.GridLayout
        tool_openDevTools            matlab.ui.control.Image
        tool_simulationMode          matlab.ui.control.Image
    end

    
    properties (Access = private)
        %-----------------------------------------------------------------%
        Role = 'secondaryApp'
        Context = 'CONFIG'
    end


    properties (Access = public)
        %-----------------------------------------------------------------%
        Container
        isDocked = false
        mainApp
        jsBackDoor
        progressDialog
    end


    properties (Access = private)
        %-----------------------------------------------------------------%
        defaultValues
        stableVersion
    end


    methods (Access = public)
        %-----------------------------------------------------------------%
        function ipcSecondaryJSEventsHandler(app, event)
            try
                switch event.HTMLEventName
                    case 'renderer'
                        appEngine.activate(app, app.Role)                        

                    otherwise
                        ipcMainJSEventsHandler(app.mainApp, event)
                end

            catch ME
                ui.Dialog(app.UIFigure, 'error', ME.message);
            end
        end

        %-----------------------------------------------------------------%
        function applyJSCustomizations(app, tabIndex)
            arguments
                app 
                tabIndex = 1
            end

            if app.SubTabGroup.UserData.isTabInitialized(tabIndex)
                return
            end
            app.SubTabGroup.UserData.isTabInitialized(tabIndex) = true;
            appName = class(app);

            switch tabIndex
                case 1
                    elToModify = {
                        app.versionInfo;
                        app.tool_versionInfoRefresh;
                        app.tool_RFDataHubButton;
                        app.tool_simulationMode;
                        app.tool_openDevTools;
                        app.DockUndockButton;
                        app.DockCloseButton
                    };
                    ui.CustomizationBase.getElementsDataTag(elToModify);
                    
                    try
                        ui.TextView.startup(app.jsBackDoor, app.versionInfo, class(app));
                    catch
                    end

                    try
                        sendEventToHTMLSource(app.jsBackDoor, 'initializeComponents', { ...
                            struct('appName', appName, 'dataTag', app.tool_versionInfoRefresh.UserData.id, 'tooltip', struct('defaultPosition', 'top', 'textContent', 'Verifica atualizações')), ...
                            struct('appName', appName, 'dataTag', app.tool_RFDataHubButton.UserData.id, 'tooltip', struct('defaultPosition', 'top', 'textContent', 'Atualiza RF.DataHub')), ...
                            struct('appName', appName, 'dataTag', app.tool_simulationMode.UserData.id, 'tooltip', struct('defaultPosition', 'top', 'textContent', 'Leitura arquivos de simulação')), ...
                            struct('appName', appName, 'dataTag', app.tool_openDevTools.UserData.id, 'tooltip', struct('defaultPosition', 'top', 'textContent', 'Abre DevTools')), ...
                            ...
                            struct('appName', appName, 'dataTag', app.DockUndockButton.UserData.id, 'tooltip', struct('defaultPosition', 'top', 'textContent', 'Reabre módulo em outra janela')), ...
                            struct('appName', appName, 'dataTag', app.DockCloseButton.UserData.id, 'tooltip', struct('defaultPosition', 'top', 'textContent', 'Fecha módulo')) ...
                        });
                    catch
                    end

                case 2
                    ui.CustomizationBase.getElementsDataTag({app.configAnalysisRefresh});

                    try
                        sendEventToHTMLSource(app.jsBackDoor, 'initializeComponents', { ...
                            struct('appName', appName, 'dataTag', app.configAnalysisRefresh.UserData.id, 'tooltip', struct('defaultPosition', 'top', 'textContent', 'Retorna às configurações iniciais')) ...
                        });
                    catch
                    end

                    if ~strcmp(app.mainApp.executionMode, 'webApp')
                        app.InputType.Enable = "on";
                    end

                    updatePanel_Analysis(app)

                case 3
                    ui.CustomizationBase.getElementsDataTag({app.eFiscalizaRefresh, app.MacrothemesButton});

                    try
                        sendEventToHTMLSource(app.jsBackDoor, 'initializeComponents', { ...
                            struct('appName', appName, 'dataTag', app.eFiscalizaRefresh.UserData.id, 'tooltip', struct('defaultPosition', 'top', 'textContent', 'Retorna às configurações iniciais')), ...
                            struct('appName', appName, 'dataTag', app.MacrothemesButton.UserData.id, 'tooltip', struct('defaultPosition', 'top', 'textContent', 'Habilita ou desabilita a edição da lista de macrotemas<br>Ex: "PM-RNI", "UTE", ""')) ...
                        });
                    catch
                    end

                    updatePanel_Report(app)

                case 4
                    if ~strcmp(app.mainApp.executionMode, 'webApp')
                        set([app.DataHubPOSTButton, app.userPathButton], 'Enable', 1)
                    end
                    updatePanel_Folder(app)
            end
        end

        %-----------------------------------------------------------------%
        function initializeAppProperties(app)
            % Lê a versão de "GeneralSettings.json" que vem junto ao
            % projeto (e não a versão armazenada em "ProgramData").
            projectFolder   = appEngine.util.Path(class.Constants.appName, app.mainApp.rootFolder);
            projectFilePath = fullfile(projectFolder, 'GeneralSettings.json');
            projectGeneral  = jsondecode(fileread(projectFilePath));

            app.defaultValues = struct('elevation', projectGeneral.elevation, ...
                                       'FILE',      projectGeneral.context.FILE, ...
                                       'Channel',   projectGeneral.context.PLAYBACK.channel, ...
                                       'Detection', projectGeneral.context.PLAYBACK.detection, ...
                                       'Plot',      projectGeneral.plot, ...
                                       'reportLib', projectGeneral.reportLib);
        end

        %-----------------------------------------------------------------%
        function initializeUIComponents(app)
            if ~strcmp(app.mainApp.executionMode, 'webApp')
                app.DockUndockButton.Enable       = 1;
                app.tool_openDevTools.Enable       = 1;                
                app.tool_versionInfoRefresh.Enable = 1;
                app.openAuxiliarAppAsDocked.Enable = 1;
            end

            if ~isdeployed
                app.openAuxiliarApp2Debug.Enable = 1;
            end
        end

        %-----------------------------------------------------------------%
        function applyInitialLayout(app)
            % Versão:
            appInfo = util.HtmlTextGenerator.getAppInfo( ...
                app.mainApp.General, ...
                app.mainApp.rootFolder, ...
                app.mainApp.executionMode, ...
                app.mainApp.renderCount, ...
                app.mainApp.eFiscalizaObj, ...
                "textview" ...
            );
            ui.TextView.update(app.versionInfo, appInfo);

            % Modo de operação:
            app.openAuxiliarAppAsDocked.Value = app.mainApp.General.operationMode.Dock;
            app.openAuxiliarApp2Debug.Value   = app.mainApp.General.operationMode.Debug;
        end
    end


    methods (Access = private)
        %-----------------------------------------------------------------%
        function updatePanel_Analysis(app)
            % FILE
            app.InputType.Value   = app.mainApp.General.context.FILE.input;
            app.SortMethod.Value  = app.mainApp.General.context.FILE.sortMethod;

            % Mesclagem de fluxos espectrais
            switch app.mainApp.General.context.FILE.spectrumConsolidationPolicy.dataTypePolicy
                case 'keep';   app.mergeDataType.Value = 0;
                case 'remove'; app.mergeDataType.Value = 1;
            end

            switch app.mainApp.General.context.FILE.spectrumConsolidationPolicy.antennaPolicy
                case 'keep';   app.mergeAntenna.Value = 0;
                case 'remove'; app.mergeAntenna.Value = 1;
            end

            app.mergeDistance.Value        = app.mainApp.General.context.FILE.spectrumConsolidationPolicy.maxCoLocationDistanceMeters;

            % PLAYBACK AXES
            app.yOccupancyScale.Value      = app.mainApp.General.plot.cartesianAxes.yOccupancyScale;
            
            % DETECTION
            app.channelManualMode.Value    = app.mainApp.General.context.PLAYBACK.channel.manualMode;
            app.emissionClassification.Value = app.mainApp.General.context.PLAYBACK.detection.enableEmissionClassification;
            app.InitialBW_kHz.Value        = app.mainApp.General.context.PLAYBACK.detection.datatipBandWidthkHz;

            % ELEVATION
            app.elevationNPoints.Value     = num2str(app.mainApp.General.elevation.pointCount);
            app.elevationForceSearch.Value = app.mainApp.General.elevation.forceRefresh;
            app.elevationAPIServer.Value   = app.mainApp.General.elevation.provider;

            app.configAnalysisRefresh.Visible = checkEdition(app, 'ANALYSIS');
        end

        %-----------------------------------------------------------------%
        function updatePanel_Report(app)
            app.reportSystem.Value = app.mainApp.General.reportLib.system;
            set(app.reportUnit, 'Items', app.mainApp.General.eFiscaliza.defaultValues.unit, 'Value', app.mainApp.General.reportLib.unit)
            
            app.MacrothemesButton.UserData.status = false;
            app.MacrothemesButton.ImageSource = 'Edit_32.png';
            set(app.MacrothemesList, 'Editable', 'off', 'FontColor', [0.65,0.65,0.65], 'Value', textFormatGUI.cellstr2ListWithQuotes(app.mainApp.General.reportLib.allowedMacrothemes, 'none'))
            
            app.reportBasemap.Value       = app.mainApp.General.reportLib.basemap;
            app.reportImgFormat.Value     = app.mainApp.General.reportLib.image.format;
            app.reportImgDpi.Value        = num2str(app.mainApp.General.reportLib.image.resolutionDpi);
            app.reportBinningLength.Value = app.mainApp.General.context.DRIVETEST.dataBinning.binLengthMeters;
            app.reportBinningFcn.Value    = app.mainApp.General.context.DRIVETEST.dataBinning.aggregationFunction;

            if ismember(app.mainApp.General.reportLib.outputCompressionMode, app.prjFileCompressionMode.Items)
                app.prjFileCompressionMode.Value = app.mainApp.General.reportLib.outputCompressionMode;
            end

            app.eFiscalizaRefresh.Visible = checkEdition(app, 'REPORT');
        end

        %-----------------------------------------------------------------%
        function updatePanel_Folder(app)
            DataHub_POST = app.mainApp.General.fileFolder.DataHub_POST;    
            if isfolder(DataHub_POST)
                app.DataHubPOST.Value = DataHub_POST;
            end

            app.userPath.Value = app.mainApp.General.fileFolder.userPath;                
        end

        %-----------------------------------------------------------------%
        function editionFlag = checkEdition(app, tabName)
            editionFlag   = false;
            currentValues = struct('elevation', app.mainApp.General.elevation, ...
                                   'FILE',      app.mainApp.General.context.FILE, ...
                                   'Channel',   app.mainApp.General.context.PLAYBACK.channel, ...
                                   'Detection', app.mainApp.General.context.PLAYBACK.detection, ...
                                   'Plot',      app.mainApp.General.plot, ...
                                   'reportLib', app.mainApp.General.reportLib);

            switch tabName
                case 'ANALYSIS'
                    if ~isequal(rmfield(currentValues, 'reportLib'), rmfield(app.defaultValues, 'reportLib'))
                        editionFlag = true;
                    end
                case 'REPORT'
                    if ~isequal(currentValues.reportLib, app.defaultValues.reportLib)
                        editionFlag = true;
                    end
            end
        end

        %-----------------------------------------------------------------%
        function saveGeneralSettings(app)
            appEngine.util.generalSettingsSave(class.Constants.appName, app.mainApp.rootFolder, app.mainApp.General_I, app.mainApp.executionMode)
        end
    end
    

    % Callbacks that handle component events
    methods (Access = private)

        % Code that executes after component creation
        function startupFcn(app, mainApp)
            
            try
                appEngine.boot(app, app.Role, mainApp)
            catch ME
                ui.Dialog(app.UIFigure, 'error', getReport(ME), 'CloseFcn', @(~,~)closeFcn(app));
            end
            
        end

        % Close request function: UIFigure
        function closeFcn(app, event)
            
            ipcMainMatlabCallsHandler(app.mainApp, app, 'closeFcn', app.Context)
            delete(app)
            
        end

        % Image clicked function: DockCloseButton, DockUndockButton
        function onDockModuleGroupButtonClicked(app, event)
            
            [idx, auxAppTag, relatedButton] = getAppInfoFromHandle(app.mainApp.tabGroupController, app);

            switch event.Source
                case app.DockUndockButton
                    appGeneral = app.mainApp.General;
                    appGeneral.operationMode.Dock = false;

                    inputArguments = ipcMainMatlabCallsHandler(app.mainApp, app, 'dockButtonPushed', auxAppTag);
                    app.mainApp.tabGroupController.Components.appHandle{idx} = [];
                    
                    openModule(app.mainApp.tabGroupController, relatedButton, false, appGeneral, inputArguments{:})
                    closeModule(app.mainApp.tabGroupController, auxAppTag, app.mainApp.General, 'undock')
                    
                    delete(app)

                case app.DockCloseButton
                    closeModule(app.mainApp.tabGroupController, auxAppTag, app.mainApp.General)
            end

        end

        % Selection change function: SubTabGroup
        function onTabSelectionChanged(app, event)
            
            [~, tabIndex] = ismember(app.SubTabGroup.SelectedTab, app.SubTabGroup.Children);
            applyJSCustomizations(app, tabIndex)

        end

        % Image clicked function: tool_versionInfoRefresh
        function onAppEnvRefreshButtonClicked(app, event)
            
            app.progressDialog.Visible = 'visible';

            [htmlContent, app.stableVersion, updatedModule] = util.HtmlTextGenerator.checkAvailableUpdate(app.mainApp.General, app.mainApp.rootFolder);
            ui.Dialog(app.UIFigure, "info", htmlContent);
            app.tool_RFDataHubButton.Enable = ~ismember('RFDataHub', updatedModule);

            app.progressDialog.Visible = 'hidden';

        end

        % Image clicked function: tool_simulationMode
        function onSimulationModeButtonClicked(app, event)
            
            msgQuestion   = 'Deseja abrir arquivos de <b>simulação</b>?';
            userSelection = ui.Dialog(app.UIFigure, 'uiconfirm', msgQuestion, {'Sim', 'Não'}, 2, 2);
            
            if strcmp(userSelection, 'Não')
                return
            end

            ipcMainMatlabCallsHandler(app.mainApp, app, 'onSimulationMode')
            
        end

        % Image clicked function: tool_openDevTools
        function onOpenDevToolsButtonClicked(app, event)
            
            ipcMainMatlabCallsHandler(app.mainApp, app, 'openDevTools')

        end

        % Image clicked function: tool_RFDataHubButton
        function onRFDataHubButtonClicked(app, event)
            
            if isequal(rmfield(app.mainApp.General.AppVersion.database, 'name'),  app.stableVersion.rfDataHub)
                app.tool_RFDataHubButton.Enable = 0;
                ui.Dialog(app.UIFigure, 'warning', 'Módulo RFDataHub já atualizado!');
                return
            end

            d = ui.Dialog(app.UIFigure, "progressdlg", 'Em andamento... esse processo pode demorar alguns minutos!');

            try
                appName = class.Constants.appName;
                rfDataHubLink = util.publicLink(appName, app.mainApp.rootFolder, 'RFDataHub');
                model.RFDataHub.update(appName, app.mainApp.rootFolder, app.mainApp.General.fileFolder.tempPath, rfDataHubLink)

                % Atualiza versão.
                global RFDataHub_info

                app.mainApp.General.AppVersion.database      = RFDataHub_info;
                app.mainApp.General.AppVersion.database.name = 'RFDataHub';
                app.stableVersion.rfDataHub = RFDataHub_info;
                app.tool_RFDataHubButton.Enable = 0;

                ipcMainMatlabCallsHandler(app.mainApp, app, 'onRFDataHubUpdate')
                
            catch ME
                ui.Dialog(app.UIFigure, 'error', ME.message);
            end

            applyInitialLayout(app)
            delete(d)

        end

        % Value changed function: openAuxiliarApp2Debug, 
        % ...and 1 other component
        function onGeneralParameterValueChanged(app, event)
            
            switch event.Source
                case app.openAuxiliarAppAsDocked
                    app.mainApp.General.operationMode.Dock  = app.openAuxiliarAppAsDocked.Value;

                case app.openAuxiliarApp2Debug
                    app.mainApp.General.operationMode.Debug = app.openAuxiliarApp2Debug.Value;
            end

            app.mainApp.General_I.operationMode = app.mainApp.General.operationMode;
            saveGeneralSettings(app)

        end

        % Image clicked function: configAnalysisRefresh
        function onAnalysisRefreshImageClicked(app, event)
            
            if ~checkEdition(app, 'ANALYSIS')
                app.configAnalysisRefresh.Visible = 0;
                return

            else
                app.mainApp.General.context.FILE = app.defaultValues.FILE;
                app.mainApp.General.context.PLAYBACK.channel = app.defaultValues.Channel;
                app.mainApp.General.context.PLAYBACK.detection = app.defaultValues.Detection;
                app.mainApp.General.elevation = app.defaultValues.elevation;
                app.mainApp.General.plot = app.defaultValues.Plot;

                updatePanel_Analysis(app)
                saveGeneralSettings(app)
            end

        end

        % Value changed function: InitialBW_kHz, InputType, SortMethod, 
        % ...and 9 other components
        function onAnalysisParameterValueChanged(app, event)
            
            switch event.Source
                case app.InputType
                    app.mainApp.General.context.FILE.input = app.InputType.Value;

                case app.SortMethod
                    app.mainApp.General.context.FILE.sortMethod = app.SortMethod.Value;
                    ipcMainMatlabCallsHandler(app.mainApp, app, 'onFileSortMethodChanged')

                case {app.mergeDataType, app.mergeAntenna, app.mergeDistance}                    
                    switch app.mergeDataType.Value
                        case 0; DataTypeStatus = 'keep';
                        case 1; DataTypeStatus = 'remove';
                    end
                    
                    switch app.mergeAntenna.Value
                        case 0; AntennaStatus  = 'keep';
                        case 1; AntennaStatus  = 'remove';
                    end
                                
                    app.mainApp.General.context.FILE.spectrumConsolidationPolicy.dataTypePolicy = DataTypeStatus;
                    app.mainApp.General.context.FILE.spectrumConsolidationPolicy.antennaPolicy = AntennaStatus;
                    app.mainApp.General.context.FILE.spectrumConsolidationPolicy.maxCoLocationDistanceMeters = app.mergeDistance.Value;

                case app.channelManualMode
                    app.mainApp.General.context.PLAYBACK.channel.manualMode = app.channelManualMode.Value;

                case app.emissionClassification
                    app.mainApp.General.context.PLAYBACK.detection.enableEmissionClassification = app.emissionClassification.Value;

                case app.yOccupancyScale
                    app.mainApp.General.plot.cartesianAxes.yOccupancyScale = app.yOccupancyScale.Value;
                    ipcMainMatlabCallsHandler(app.mainApp, app, 'onYAxesScaleChange')

                case app.InitialBW_kHz
                    app.mainApp.General.context.PLAYBACK.detection.datatipBandWidthkHz  = app.InitialBW_kHz.Value;

                case app.elevationNPoints
                    app.mainApp.General.elevation.pointCount = str2double(app.elevationNPoints.Value);

                case app.elevationForceSearch
                    app.mainApp.General.elevation.forceRefresh = app.elevationForceSearch.Value;

                case app.elevationAPIServer
                    app.mainApp.General.elevation.provider = app.elevationAPIServer.Value;
            end

            app.mainApp.General_I.context.FILE = app.mainApp.General.context.FILE;
            app.mainApp.General_I.context.PLAYBACK.channel = app.mainApp.General.context.PLAYBACK.channel;
            app.mainApp.General_I.context.PLAYBACK.detection = app.mainApp.General.context.PLAYBACK.detection;
            app.mainApp.General_I.elevation = app.mainApp.General.elevation;
            app.mainApp.General_I.plot = app.mainApp.General.plot;

            saveGeneralSettings(app)
            updatePanel_Analysis(app)  

        end

        % Image clicked function: eFiscalizaRefresh
        function onProjectRefreshImageClicked(app, event)
            
            if ~checkEdition(app, 'REPORT')
                app.eFiscalizaRefresh.Visible = 0;
                return
            
            else
                app.mainApp.General.reportLib   = app.defaultValues.reportLib;
                app.mainApp.General_I.reportLib = app.mainApp.General.reportLib;
                
                updatePanel_Report(app)
                saveGeneralSettings(app)
            end

        end

        % Value changed function: prjFileCompressionMode, reportBasemap, 
        % ...and 6 other components
        function onProjectParameterValueChanged(app, event)
            
            switch event.Source
                case app.reportSystem
                    app.mainApp.General.reportLib.system = event.Value;

                case app.reportUnit
                    app.mainApp.General.reportLib.unit = event.Value;

                case app.reportBasemap
                    app.mainApp.General.reportLib.basemap = event.Value;

                case app.reportImgFormat
                    app.mainApp.General.reportLib.image.format = event.Value;

                case app.reportImgDpi
                    app.mainApp.General.reportLib.image.resolutionDpi = str2double(event.Value);

                case app.reportBinningLength
                    app.mainApp.General.context.DRIVETEST.dataBinning.binLengthMeters = event.Value;

                case app.reportBinningFcn
                    app.mainApp.General.context.DRIVETEST.dataBinning.aggregationFunction = event.Value;

                case app.prjFileCompressionMode
                    app.mainApp.General.reportLib.outputCompressionMode = event.Value;
            end

            app.mainApp.General_I.reportLib = app.mainApp.General.reportLib;

            updatePanel_Report(app)
            saveGeneralSettings(app)

        end

        % Image clicked function: DataHubPOSTButton, userPathButton
        function onFolderButtonClicked(app, event)
            
            try
                relatedFolder = eval(sprintf('app.%s.Value', event.Source.Tag));                    
            catch
                relatedFolder = app.mainApp.General.fileFolder.(event.Source.Tag);
            end
            
            if isfolder(relatedFolder)
                initialFolder = relatedFolder;
            elseif isfile(relatedFolder)
                initialFolder = fileparts(relatedFolder);
            else
                initialFolder = app.userPath.Value;
            end
            
            selectedFolder = uigetdir(initialFolder);
            if ~strcmp(app.mainApp.executionMode, 'webApp')
                figure(app.UIFigure)
            end

            if selectedFolder
                switch event.Source
                    case app.DataHubPOSTButton
                        if strcmp(app.mainApp.General.fileFolder.DataHub_POST, selectedFolder) 
                            return
                        else
                            selectedFolderFiles = dir(selectedFolder);
                            if ~ismember('.appanalise_post', {selectedFolderFiles.name})
                                ui.Dialog(app.UIFigure, 'error', 'Não se trata da pasta "DataHub - POST", do appAnalise.');
                                return
                            end

                            app.DataHubPOST.Value = selectedFolder;
                            app.mainApp.General.fileFolder.DataHub_POST = selectedFolder;
    
                            ipcMainMatlabCallsHandler(app.mainApp, app, 'checkDataHubLampStatus')
                        end

                    case app.userPathButton
                        app.userPath.Value = selectedFolder;
                        app.mainApp.General.fileFolder.userPath = selectedFolder;
                end

                app.mainApp.General_I.fileFolder = app.mainApp.General.fileFolder;
                saveGeneralSettings(app)
                updatePanel_Folder(app)
            end

        end

        % Callback function: MacrothemesButton, MacrothemesList
        function Config_MacrothemesEdition(app, event)
            
            switch event.Source
                case app.MacrothemesButton
                    app.MacrothemesButton.UserData.status = ~app.MacrothemesButton.UserData.status;
                    if app.MacrothemesButton.UserData.status
                        app.MacrothemesButton.ImageSource = 'Edit_32Filled.png';
                        set(app.MacrothemesList, 'Editable', 'on', 'FontColor', [0,0,0])
                    else
                        app.MacrothemesButton.ImageSource = 'Edit_32.png';
                        set(app.MacrothemesList, 'Editable', 'off', 'FontColor', [0.65,0.65,0.65])
                    end

                case app.MacrothemesList
                    parts = strsplit(event.Value, ',');
                    try
                        requiredMacrothemes = unique(strtrim(extractBetween(parts, '"', '"')));
                    catch
                        app.MacrothemesList.Value = event.PreviousValue;
                        return
                    end

                    currentMacrothemes = sort(app.mainApp.General.reportLib.allowedMacrothemes);

                    if numel(requiredMacrothemes) ~= numel(parts) || isequal(currentMacrothemes, requiredMacrothemes)
                        app.MacrothemesList.Value = event.PreviousValue;
                        return
                    end

                    msgQuestion = sprintf([ ...
                        'LISTA ATUAL:\n%s\n\nLISTA PROPOSTA:\n%s\n\n' ...
                        'Confirma a troca da lista de macrotemas?' ...
                    ], textFormatGUI.cellstr2ListWithQuotes(currentMacrothemes, 'none'), textFormatGUI.cellstr2ListWithQuotes(requiredMacrothemes, 'none'));

                    userSelection = ui.Dialog(app.UIFigure, 'uiconfirm', msgQuestion, {'Sim', 'Não'}, 1, 2);
                    if userSelection == "Não"
                        app.MacrothemesList.Value = event.PreviousValue;
                        return
                    end

                    app.mainApp.General.reportLib.allowedMacrothemes = requiredMacrothemes;
                    app.mainApp.General_I.reportLib = app.mainApp.General.reportLib;

                    updatePanel_Report(app)
                    saveGeneralSettings(app)
            end

        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app, Container)

            % Get the file path for locating images
            pathToMLAPP = fileparts(mfilename('fullpath'));

            % Create UIFigure and hide until all components are created
            if isempty(Container)
                app.UIFigure = uifigure('Visible', 'off');
                app.UIFigure.AutoResizeChildren = 'off';
                app.UIFigure.Position = [100 100 1244 660];
                app.UIFigure.Name = 'appAnalise';
                app.UIFigure.Icon = 'icon_48.png';
                app.UIFigure.CloseRequestFcn = createCallbackFcn(app, @closeFcn, true);

                app.Container = app.UIFigure;

            else
                children = Container.Children;
                if isa(Container, 'matlab.ui.Figure') && isprop(Container, 'RunningAppInstance') && isprop(Container.RunningAppInstance, 'jsBackDoor')
                    children(children == Container.RunningAppInstance.jsBackDoor) = [];
                end
                delete(children)

                app.UIFigure  = ancestor(Container, 'figure');
                app.Container = Container;
                if ~isprop(Container, 'RunningAppInstance')
                    addprop(app.Container, 'RunningAppInstance');
                end
                app.Container.RunningAppInstance = app;
                app.isDocked  = true;
            end

            % Create GridLayout
            app.GridLayout = uigridlayout(app.Container);
            app.GridLayout.ColumnWidth = {20, '1x', 38, 10, 8, 2};
            app.GridLayout.RowHeight = {2, 8, 10, 14, '1x', 20, 34};
            app.GridLayout.ColumnSpacing = 0;
            app.GridLayout.RowSpacing = 0;
            app.GridLayout.Padding = [0 0 0 0];
            app.GridLayout.BackgroundColor = [1 1 1];

            % Create Toolbar
            app.Toolbar = uigridlayout(app.GridLayout);
            app.Toolbar.ColumnWidth = {22, '1x', 22};
            app.Toolbar.RowHeight = {3, 17, 2};
            app.Toolbar.ColumnSpacing = 5;
            app.Toolbar.RowSpacing = 0;
            app.Toolbar.Padding = [10 5 10 5];
            app.Toolbar.Layout.Row = 7;
            app.Toolbar.Layout.Column = [1 6];
            app.Toolbar.BackgroundColor = [0.9412 0.9412 0.9412];

            % Create tool_simulationMode
            app.tool_simulationMode = uiimage(app.Toolbar);
            app.tool_simulationMode.ScaleMethod = 'none';
            app.tool_simulationMode.ImageClickedFcn = createCallbackFcn(app, @onSimulationModeButtonClicked, true);
            app.tool_simulationMode.Layout.Row = [1 3];
            app.tool_simulationMode.Layout.Column = 1;
            app.tool_simulationMode.ImageSource = 'Import_16.png';

            % Create tool_openDevTools
            app.tool_openDevTools = uiimage(app.Toolbar);
            app.tool_openDevTools.ScaleMethod = 'none';
            app.tool_openDevTools.ImageClickedFcn = createCallbackFcn(app, @onOpenDevToolsButtonClicked, true);
            app.tool_openDevTools.Enable = 'off';
            app.tool_openDevTools.Layout.Row = [1 3];
            app.tool_openDevTools.Layout.Column = 3;
            app.tool_openDevTools.ImageSource = 'Debug_18.png';

            % Create SubTabGroup
            app.SubTabGroup = uitabgroup(app.GridLayout);
            app.SubTabGroup.AutoResizeChildren = 'off';
            app.SubTabGroup.SelectionChangedFcn = createCallbackFcn(app, @onTabSelectionChanged, true);
            app.SubTabGroup.Layout.Row = [4 5];
            app.SubTabGroup.Layout.Column = [2 3];

            % Create SubTab1
            app.SubTab1 = uitab(app.SubTabGroup);
            app.SubTab1.AutoResizeChildren = 'off';
            app.SubTab1.Title = 'ASPECTOS GERAIS';
            app.SubTab1.BackgroundColor = 'none';

            % Create SubGrid1
            app.SubGrid1 = uigridlayout(app.SubTab1);
            app.SubGrid1.ColumnWidth = {'1x', 22, 22};
            app.SubGrid1.RowHeight = {17, '1x', 1, 22, 15};
            app.SubGrid1.ColumnSpacing = 5;
            app.SubGrid1.RowSpacing = 5;
            app.SubGrid1.BackgroundColor = [1 1 1];

            % Create versionInfoLabel
            app.versionInfoLabel = uilabel(app.SubGrid1);
            app.versionInfoLabel.VerticalAlignment = 'bottom';
            app.versionInfoLabel.FontSize = 10;
            app.versionInfoLabel.Layout.Row = 1;
            app.versionInfoLabel.Layout.Column = 1;
            app.versionInfoLabel.Text = 'AMBIENTE:';

            % Create tool_versionInfoRefresh
            app.tool_versionInfoRefresh = uiimage(app.SubGrid1);
            app.tool_versionInfoRefresh.ScaleMethod = 'none';
            app.tool_versionInfoRefresh.ImageClickedFcn = createCallbackFcn(app, @onAppEnvRefreshButtonClicked, true);
            app.tool_versionInfoRefresh.Enable = 'off';
            app.tool_versionInfoRefresh.Layout.Row = 1;
            app.tool_versionInfoRefresh.Layout.Column = 2;
            app.tool_versionInfoRefresh.ImageSource = 'Refresh_18.png';

            % Create tool_RFDataHubButton
            app.tool_RFDataHubButton = uiimage(app.SubGrid1);
            app.tool_RFDataHubButton.ImageClickedFcn = createCallbackFcn(app, @onRFDataHubButtonClicked, true);
            app.tool_RFDataHubButton.Enable = 'off';
            app.tool_RFDataHubButton.Layout.Row = 1;
            app.tool_RFDataHubButton.Layout.Column = 3;
            app.tool_RFDataHubButton.ImageSource = 'mosaic_32.png';

            % Create versionInfo
            app.versionInfo = uilabel(app.SubGrid1);
            app.versionInfo.BackgroundColor = [1 1 1];
            app.versionInfo.VerticalAlignment = 'top';
            app.versionInfo.WordWrap = 'on';
            app.versionInfo.FontSize = 11;
            app.versionInfo.Layout.Row = 2;
            app.versionInfo.Layout.Column = [1 3];
            app.versionInfo.Interpreter = 'html';
            app.versionInfo.Text = '';

            % Create openAuxiliarAppAsDocked
            app.openAuxiliarAppAsDocked = uicheckbox(app.SubGrid1);
            app.openAuxiliarAppAsDocked.ValueChangedFcn = createCallbackFcn(app, @onGeneralParameterValueChanged, true);
            app.openAuxiliarAppAsDocked.Enable = 'off';
            app.openAuxiliarAppAsDocked.Text = 'Modo DOCK: módulos auxiliares abertos na janela principal do app';
            app.openAuxiliarAppAsDocked.FontSize = 11;
            app.openAuxiliarAppAsDocked.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.openAuxiliarAppAsDocked.Layout.Row = 4;
            app.openAuxiliarAppAsDocked.Layout.Column = 1;

            % Create openAuxiliarApp2Debug
            app.openAuxiliarApp2Debug = uicheckbox(app.SubGrid1);
            app.openAuxiliarApp2Debug.ValueChangedFcn = createCallbackFcn(app, @onGeneralParameterValueChanged, true);
            app.openAuxiliarApp2Debug.Enable = 'off';
            app.openAuxiliarApp2Debug.Text = 'Modo DEBUG';
            app.openAuxiliarApp2Debug.FontSize = 11;
            app.openAuxiliarApp2Debug.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.openAuxiliarApp2Debug.Layout.Row = 5;
            app.openAuxiliarApp2Debug.Layout.Column = 1;

            % Create SubTab2
            app.SubTab2 = uitab(app.SubTabGroup);
            app.SubTab2.AutoResizeChildren = 'off';
            app.SubTab2.Title = 'ANÁLISE';
            app.SubTab2.BackgroundColor = 'none';

            % Create SubGrid2
            app.SubGrid2 = uigridlayout(app.SubTab2);
            app.SubGrid2.ColumnWidth = {'1x', 22};
            app.SubGrid2.RowHeight = {17, 238, 22, 74, 22, '1x'};
            app.SubGrid2.RowSpacing = 5;
            app.SubGrid2.BackgroundColor = [1 1 1];

            % Create configAnalysisLabel1
            app.configAnalysisLabel1 = uilabel(app.SubGrid2);
            app.configAnalysisLabel1.VerticalAlignment = 'bottom';
            app.configAnalysisLabel1.FontSize = 10;
            app.configAnalysisLabel1.Layout.Row = 1;
            app.configAnalysisLabel1.Layout.Column = 1;
            app.configAnalysisLabel1.Text = 'PROCESSO DE LEITURA DOS ARQUIVOS + IDENTIFICAÇÃO AUTOMÁTICA DE CANAIS E EMISSÕES';

            % Create configAnalysisRefresh
            app.configAnalysisRefresh = uiimage(app.SubGrid2);
            app.configAnalysisRefresh.ScaleMethod = 'none';
            app.configAnalysisRefresh.ImageClickedFcn = createCallbackFcn(app, @onAnalysisRefreshImageClicked, true);
            app.configAnalysisRefresh.Visible = 'off';
            app.configAnalysisRefresh.Layout.Row = 1;
            app.configAnalysisRefresh.Layout.Column = 2;
            app.configAnalysisRefresh.ImageSource = 'Refresh_18.png';

            % Create analysis_FilePanel
            app.analysis_FilePanel = uipanel(app.SubGrid2);
            app.analysis_FilePanel.AutoResizeChildren = 'off';
            app.analysis_FilePanel.ForegroundColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.analysis_FilePanel.BackgroundColor = [0.96078431372549 0.96078431372549 0.96078431372549];
            app.analysis_FilePanel.Layout.Row = 2;
            app.analysis_FilePanel.Layout.Column = [1 2];

            % Create analysis_FileGrid
            app.analysis_FileGrid = uigridlayout(app.analysis_FilePanel);
            app.analysis_FileGrid.ColumnWidth = {10, 100, 10, 110, 10, 110, 10, '1x'};
            app.analysis_FileGrid.RowHeight = {17, 22, 22, 17, 17, 22, 22, 1, 17, 17};
            app.analysis_FileGrid.ColumnSpacing = 0;
            app.analysis_FileGrid.RowSpacing = 5;
            app.analysis_FileGrid.Padding = [10 10 10 8];
            app.analysis_FileGrid.BackgroundColor = [1 1 1];

            % Create InputTypeLabel
            app.InputTypeLabel = uilabel(app.analysis_FileGrid);
            app.InputTypeLabel.VerticalAlignment = 'bottom';
            app.InputTypeLabel.FontSize = 11;
            app.InputTypeLabel.Layout.Row = 1;
            app.InputTypeLabel.Layout.Column = [1 2];
            app.InputTypeLabel.Text = 'Entrada:';

            % Create InputType
            app.InputType = uidropdown(app.analysis_FileGrid);
            app.InputType.Items = {'file', 'folder'};
            app.InputType.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.InputType.Enable = 'off';
            app.InputType.FontSize = 11;
            app.InputType.BackgroundColor = [1 1 1];
            app.InputType.Layout.Row = 2;
            app.InputType.Layout.Column = [1 2];
            app.InputType.Value = 'file';

            % Create SortMethodLabel
            app.SortMethodLabel = uilabel(app.analysis_FileGrid);
            app.SortMethodLabel.VerticalAlignment = 'bottom';
            app.SortMethodLabel.FontSize = 11;
            app.SortMethodLabel.Layout.Row = 1;
            app.SortMethodLabel.Layout.Column = 4;
            app.SortMethodLabel.Text = 'Visualização árvore:';

            % Create SortMethod
            app.SortMethod = uidropdown(app.analysis_FileGrid);
            app.SortMethod.Items = {'ARQUIVO', 'SENSOR', 'FLUXO ESPECTRAL'};
            app.SortMethod.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.SortMethod.FontSize = 11;
            app.SortMethod.BackgroundColor = [1 1 1];
            app.SortMethod.Layout.Row = 2;
            app.SortMethod.Layout.Column = [4 6];
            app.SortMethod.Value = 'ARQUIVO';

            % Create mergeLabel1
            app.mergeLabel1 = uilabel(app.analysis_FileGrid);
            app.mergeLabel1.VerticalAlignment = 'bottom';
            app.mergeLabel1.WordWrap = 'on';
            app.mergeLabel1.FontSize = 11;
            app.mergeLabel1.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.mergeLabel1.Layout.Row = 3;
            app.mergeLabel1.Layout.Column = [1 8];
            app.mergeLabel1.Text = 'Metadados a serem ignorados na mesclagem de fluxos espectrais:';

            % Create mergeDataType
            app.mergeDataType = uicheckbox(app.analysis_FileGrid);
            app.mergeDataType.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.mergeDataType.Text = 'DataType';
            app.mergeDataType.FontSize = 11;
            app.mergeDataType.FontColor = [0.149 0.149 0.149];
            app.mergeDataType.Layout.Row = 4;
            app.mergeDataType.Layout.Column = 2;
            app.mergeDataType.Value = true;

            % Create mergeAntenna
            app.mergeAntenna = uicheckbox(app.analysis_FileGrid);
            app.mergeAntenna.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.mergeAntenna.Text = 'Antenna';
            app.mergeAntenna.FontSize = 11;
            app.mergeAntenna.FontColor = [0.149 0.149 0.149];
            app.mergeAntenna.Layout.Row = 5;
            app.mergeAntenna.Layout.Column = 2;

            % Create mergeLabel2
            app.mergeLabel2 = uilabel(app.analysis_FileGrid);
            app.mergeLabel2.VerticalAlignment = 'bottom';
            app.mergeLabel2.WordWrap = 'on';
            app.mergeLabel2.FontSize = 11;
            app.mergeLabel2.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.mergeLabel2.Layout.Row = 6;
            app.mergeLabel2.Layout.Column = [1 8];
            app.mergeLabel2.Text = 'Distância máxima permitida entre pontos de monitoração em arquivos diferentes para mesclar fluxos espectrais (em metros):';

            % Create mergeDistance
            app.mergeDistance = uispinner(app.analysis_FileGrid);
            app.mergeDistance.Step = 50;
            app.mergeDistance.Limits = [50 Inf];
            app.mergeDistance.RoundFractionalValues = 'on';
            app.mergeDistance.ValueDisplayFormat = '%.0f';
            app.mergeDistance.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.mergeDistance.FontSize = 11;
            app.mergeDistance.FontColor = [0.149 0.149 0.149];
            app.mergeDistance.Layout.Row = 7;
            app.mergeDistance.Layout.Column = [1 2];
            app.mergeDistance.Value = 100;

            % Create channelManualMode
            app.channelManualMode = uicheckbox(app.analysis_FileGrid);
            app.channelManualMode.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.channelManualMode.Text = 'Não identificar automaticamente canais relacionados aos fluxos espectrais na leitura de arquivos.';
            app.channelManualMode.FontSize = 11;
            app.channelManualMode.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.channelManualMode.Layout.Row = 9;
            app.channelManualMode.Layout.Column = [1 8];

            % Create emissionClassification
            app.emissionClassification = uicheckbox(app.analysis_FileGrid);
            app.emissionClassification.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.emissionClassification.Text = 'Tornar obrigatória a identificação das emissões inicialmente classificadas como "Pendente identificação".';
            app.emissionClassification.FontSize = 11;
            app.emissionClassification.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.emissionClassification.Layout.Row = 10;
            app.emissionClassification.Layout.Column = [1 8];
            app.emissionClassification.Value = true;

            % Create configAnalysisLabel2
            app.configAnalysisLabel2 = uilabel(app.SubGrid2);
            app.configAnalysisLabel2.VerticalAlignment = 'bottom';
            app.configAnalysisLabel2.FontSize = 10;
            app.configAnalysisLabel2.Layout.Row = 3;
            app.configAnalysisLabel2.Layout.Column = 1;
            app.configAnalysisLabel2.Text = 'ESCALA PLOT + LARGURA PADRÃO DE EMISSÃO';

            % Create analysis_GraphicsPanel
            app.analysis_GraphicsPanel = uipanel(app.SubGrid2);
            app.analysis_GraphicsPanel.AutoResizeChildren = 'off';
            app.analysis_GraphicsPanel.ForegroundColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.analysis_GraphicsPanel.BackgroundColor = [0.96078431372549 0.96078431372549 0.96078431372549];
            app.analysis_GraphicsPanel.Layout.Row = 4;
            app.analysis_GraphicsPanel.Layout.Column = [1 2];

            % Create analysis_GraphicsGrid
            app.analysis_GraphicsGrid = uigridlayout(app.analysis_GraphicsPanel);
            app.analysis_GraphicsGrid.ColumnWidth = {110, 110, 110};
            app.analysis_GraphicsGrid.RowHeight = {26, 22};
            app.analysis_GraphicsGrid.RowSpacing = 5;
            app.analysis_GraphicsGrid.Padding = [10 10 10 8];
            app.analysis_GraphicsGrid.BackgroundColor = [1 1 1];

            % Create yOccupancyScaleLabel
            app.yOccupancyScaleLabel = uilabel(app.analysis_GraphicsGrid);
            app.yOccupancyScaleLabel.VerticalAlignment = 'bottom';
            app.yOccupancyScaleLabel.WordWrap = 'on';
            app.yOccupancyScaleLabel.FontSize = 11;
            app.yOccupancyScaleLabel.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.yOccupancyScaleLabel.Layout.Row = 1;
            app.yOccupancyScaleLabel.Layout.Column = 1;
            app.yOccupancyScaleLabel.Text = 'Escala de ocupação do plot:';

            % Create yOccupancyScale
            app.yOccupancyScale = uidropdown(app.analysis_GraphicsGrid);
            app.yOccupancyScale.Items = {'linear', 'log'};
            app.yOccupancyScale.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.yOccupancyScale.FontSize = 11;
            app.yOccupancyScale.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.yOccupancyScale.BackgroundColor = [1 1 1];
            app.yOccupancyScale.Layout.Row = 2;
            app.yOccupancyScale.Layout.Column = 1;
            app.yOccupancyScale.Value = 'log';

            % Create InitialBW_kHzLabel
            app.InitialBW_kHzLabel = uilabel(app.analysis_GraphicsGrid);
            app.InitialBW_kHzLabel.VerticalAlignment = 'bottom';
            app.InitialBW_kHzLabel.WordWrap = 'on';
            app.InitialBW_kHzLabel.FontSize = 11;
            app.InitialBW_kHzLabel.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.InitialBW_kHzLabel.Layout.Row = 1;
            app.InitialBW_kHzLabel.Layout.Column = [2 3];
            app.InitialBW_kHzLabel.Text = {'Largura de emissão em kHz '; 'quando criada por "DataTip":'};

            % Create InitialBW_kHz
            app.InitialBW_kHz = uispinner(app.analysis_GraphicsGrid);
            app.InitialBW_kHz.Step = 50;
            app.InitialBW_kHz.Limits = [0 1000];
            app.InitialBW_kHz.RoundFractionalValues = 'on';
            app.InitialBW_kHz.ValueDisplayFormat = '%.0f';
            app.InitialBW_kHz.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.InitialBW_kHz.FontSize = 11;
            app.InitialBW_kHz.FontColor = [0.149 0.149 0.149];
            app.InitialBW_kHz.Layout.Row = 2;
            app.InitialBW_kHz.Layout.Column = 2;

            % Create configAnalysisLabel3
            app.configAnalysisLabel3 = uilabel(app.SubGrid2);
            app.configAnalysisLabel3.VerticalAlignment = 'bottom';
            app.configAnalysisLabel3.FontSize = 10;
            app.configAnalysisLabel3.Layout.Row = 5;
            app.configAnalysisLabel3.Layout.Column = 1;
            app.configAnalysisLabel3.Text = 'ELEVAÇÃO';

            % Create analysis_ElevationPanel
            app.analysis_ElevationPanel = uipanel(app.SubGrid2);
            app.analysis_ElevationPanel.AutoResizeChildren = 'off';
            app.analysis_ElevationPanel.ForegroundColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.analysis_ElevationPanel.BackgroundColor = [0.96078431372549 0.96078431372549 0.96078431372549];
            app.analysis_ElevationPanel.Layout.Row = 6;
            app.analysis_ElevationPanel.Layout.Column = [1 2];

            % Create analysis_ElevationGrid
            app.analysis_ElevationGrid = uigridlayout(app.analysis_ElevationPanel);
            app.analysis_ElevationGrid.ColumnWidth = {230, 110, '1x'};
            app.analysis_ElevationGrid.RowHeight = {17, 22, 1, 22};
            app.analysis_ElevationGrid.RowSpacing = 5;
            app.analysis_ElevationGrid.Padding = [10 10 10 8];
            app.analysis_ElevationGrid.BackgroundColor = [1 1 1];

            % Create elevationAPIServerLabel
            app.elevationAPIServerLabel = uilabel(app.analysis_ElevationGrid);
            app.elevationAPIServerLabel.VerticalAlignment = 'bottom';
            app.elevationAPIServerLabel.FontSize = 11;
            app.elevationAPIServerLabel.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.elevationAPIServerLabel.Layout.Row = 1;
            app.elevationAPIServerLabel.Layout.Column = 1;
            app.elevationAPIServerLabel.Text = 'Fonte:';

            % Create elevationAPIServer
            app.elevationAPIServer = uidropdown(app.analysis_ElevationGrid);
            app.elevationAPIServer.Items = {'Open-Elevation', 'MathWorks WMS Server'};
            app.elevationAPIServer.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.elevationAPIServer.FontSize = 11;
            app.elevationAPIServer.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.elevationAPIServer.BackgroundColor = [1 1 1];
            app.elevationAPIServer.Layout.Row = 2;
            app.elevationAPIServer.Layout.Column = 1;
            app.elevationAPIServer.Value = 'Open-Elevation';

            % Create elevationNPointsLabel
            app.elevationNPointsLabel = uilabel(app.analysis_ElevationGrid);
            app.elevationNPointsLabel.VerticalAlignment = 'bottom';
            app.elevationNPointsLabel.FontSize = 11;
            app.elevationNPointsLabel.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.elevationNPointsLabel.Layout.Row = 1;
            app.elevationNPointsLabel.Layout.Column = 2;
            app.elevationNPointsLabel.Text = 'Pontos enlace:';

            % Create elevationNPoints
            app.elevationNPoints = uidropdown(app.analysis_ElevationGrid);
            app.elevationNPoints.Items = {'64', '128', '256', '512', '1024'};
            app.elevationNPoints.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.elevationNPoints.FontSize = 11;
            app.elevationNPoints.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.elevationNPoints.BackgroundColor = [1 1 1];
            app.elevationNPoints.Layout.Row = 2;
            app.elevationNPoints.Layout.Column = 2;
            app.elevationNPoints.Value = '256';

            % Create elevationForceSearch
            app.elevationForceSearch = uicheckbox(app.analysis_ElevationGrid);
            app.elevationForceSearch.ValueChangedFcn = createCallbackFcn(app, @onAnalysisParameterValueChanged, true);
            app.elevationForceSearch.Text = 'Força consulta ao servidor (ignorando eventual informação em cache).';
            app.elevationForceSearch.WordWrap = 'on';
            app.elevationForceSearch.FontSize = 11;
            app.elevationForceSearch.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.elevationForceSearch.Layout.Row = 4;
            app.elevationForceSearch.Layout.Column = [1 3];

            % Create SubTab3
            app.SubTab3 = uitab(app.SubTabGroup);
            app.SubTab3.AutoResizeChildren = 'off';
            app.SubTab3.Title = 'PROJETO';

            % Create SubGrid3
            app.SubGrid3 = uigridlayout(app.SubTab3);
            app.SubGrid3.ColumnWidth = {'1x', 22};
            app.SubGrid3.RowHeight = {17, 78, 22, '1x'};
            app.SubGrid3.RowSpacing = 5;
            app.SubGrid3.BackgroundColor = [1 1 1];

            % Create eFiscalizaLabel
            app.eFiscalizaLabel = uilabel(app.SubGrid3);
            app.eFiscalizaLabel.VerticalAlignment = 'bottom';
            app.eFiscalizaLabel.FontSize = 10;
            app.eFiscalizaLabel.Layout.Row = 1;
            app.eFiscalizaLabel.Layout.Column = 1;
            app.eFiscalizaLabel.Text = 'eFISCALIZA';

            % Create eFiscalizaRefresh
            app.eFiscalizaRefresh = uiimage(app.SubGrid3);
            app.eFiscalizaRefresh.ScaleMethod = 'none';
            app.eFiscalizaRefresh.ImageClickedFcn = createCallbackFcn(app, @onProjectRefreshImageClicked, true);
            app.eFiscalizaRefresh.Visible = 'off';
            app.eFiscalizaRefresh.Layout.Row = 1;
            app.eFiscalizaRefresh.Layout.Column = 2;
            app.eFiscalizaRefresh.ImageSource = 'Refresh_18.png';

            % Create eFiscalizaPanel
            app.eFiscalizaPanel = uipanel(app.SubGrid3);
            app.eFiscalizaPanel.AutoResizeChildren = 'off';
            app.eFiscalizaPanel.Layout.Row = 2;
            app.eFiscalizaPanel.Layout.Column = [1 2];

            % Create eFiscalizaGrid
            app.eFiscalizaGrid = uigridlayout(app.eFiscalizaPanel);
            app.eFiscalizaGrid.ColumnWidth = {230, 110, '1x', 18};
            app.eFiscalizaGrid.RowHeight = {27, 22};
            app.eFiscalizaGrid.RowSpacing = 5;
            app.eFiscalizaGrid.BackgroundColor = [1 1 1];

            % Create reportSystemLabel
            app.reportSystemLabel = uilabel(app.eFiscalizaGrid);
            app.reportSystemLabel.FontSize = 11;
            app.reportSystemLabel.Layout.Row = 1;
            app.reportSystemLabel.Layout.Column = 1;
            app.reportSystemLabel.Text = {'Ambiente do sistema de gestão à '; 'fiscalização:'};

            % Create reportSystem
            app.reportSystem = uidropdown(app.eFiscalizaGrid);
            app.reportSystem.Items = {'eFiscaliza', 'eFiscaliza TS', 'eFiscaliza HM', 'eFiscaliza DS'};
            app.reportSystem.ValueChangedFcn = createCallbackFcn(app, @onProjectParameterValueChanged, true);
            app.reportSystem.FontSize = 11;
            app.reportSystem.BackgroundColor = [1 1 1];
            app.reportSystem.Layout.Row = 2;
            app.reportSystem.Layout.Column = 1;
            app.reportSystem.Value = 'eFiscaliza';

            % Create reportUnitLabel
            app.reportUnitLabel = uilabel(app.eFiscalizaGrid);
            app.reportUnitLabel.FontSize = 11;
            app.reportUnitLabel.Layout.Row = 1;
            app.reportUnitLabel.Layout.Column = 2;
            app.reportUnitLabel.Text = {'Unidade responsável '; 'pela fiscalização:'};

            % Create reportUnit
            app.reportUnit = uidropdown(app.eFiscalizaGrid);
            app.reportUnit.Items = {};
            app.reportUnit.ValueChangedFcn = createCallbackFcn(app, @onProjectParameterValueChanged, true);
            app.reportUnit.FontSize = 11;
            app.reportUnit.BackgroundColor = [1 1 1];
            app.reportUnit.Layout.Row = 2;
            app.reportUnit.Layout.Column = 2;
            app.reportUnit.Value = {};

            % Create MacrothemesLabel
            app.MacrothemesLabel = uilabel(app.eFiscalizaGrid);
            app.MacrothemesLabel.FontSize = 11;
            app.MacrothemesLabel.Layout.Row = 1;
            app.MacrothemesLabel.Layout.Column = 3;
            app.MacrothemesLabel.Text = {'Macrotemas aceitos para fins de'; 'elaboração do relato:'};

            % Create MacrothemesButton
            app.MacrothemesButton = uiimage(app.eFiscalizaGrid);
            app.MacrothemesButton.ImageClickedFcn = createCallbackFcn(app, @Config_MacrothemesEdition, true);
            app.MacrothemesButton.Layout.Row = 1;
            app.MacrothemesButton.Layout.Column = 4;
            app.MacrothemesButton.VerticalAlignment = 'bottom';
            app.MacrothemesButton.ImageSource = 'Edit_32.png';

            % Create MacrothemesList
            app.MacrothemesList = uieditfield(app.eFiscalizaGrid, 'text');
            app.MacrothemesList.ValueChangedFcn = createCallbackFcn(app, @Config_MacrothemesEdition, true);
            app.MacrothemesList.Editable = 'off';
            app.MacrothemesList.FontSize = 11;
            app.MacrothemesList.FontColor = [0.651 0.651 0.651];
            app.MacrothemesList.Layout.Row = 2;
            app.MacrothemesList.Layout.Column = [3 4];

            % Create reportLabel
            app.reportLabel = uilabel(app.SubGrid3);
            app.reportLabel.VerticalAlignment = 'bottom';
            app.reportLabel.FontSize = 10;
            app.reportLabel.Layout.Row = 3;
            app.reportLabel.Layout.Column = 1;
            app.reportLabel.Text = 'RELATÓRIO + BASEMAP + IMAGEM + DATABINNING';

            % Create reportPanel
            app.reportPanel = uipanel(app.SubGrid3);
            app.reportPanel.AutoResizeChildren = 'off';
            app.reportPanel.BackgroundColor = [1 1 1];
            app.reportPanel.Layout.Row = 4;
            app.reportPanel.Layout.Column = [1 2];

            % Create reportGrid_2
            app.reportGrid_2 = uigridlayout(app.reportPanel);
            app.reportGrid_2.ColumnWidth = {110, 110, 110, 110};
            app.reportGrid_2.RowHeight = {17, 22, 32, 22, 48, 22, 22, '1x'};
            app.reportGrid_2.RowSpacing = 5;
            app.reportGrid_2.BackgroundColor = [1 1 1];

            % Create reportBasemapLabel
            app.reportBasemapLabel = uilabel(app.reportGrid_2);
            app.reportBasemapLabel.VerticalAlignment = 'bottom';
            app.reportBasemapLabel.FontSize = 11;
            app.reportBasemapLabel.Layout.Row = 1;
            app.reportBasemapLabel.Layout.Column = [1 2];
            app.reportBasemapLabel.Text = 'Basemap do eixo geográfico dos plots:';

            % Create reportBasemap
            app.reportBasemap = uidropdown(app.reportGrid_2);
            app.reportBasemap.Items = {'darkwater', 'none', 'satellite', 'streets-dark', 'streets-light', 'topographic'};
            app.reportBasemap.ValueChangedFcn = createCallbackFcn(app, @onProjectParameterValueChanged, true);
            app.reportBasemap.FontSize = 11;
            app.reportBasemap.BackgroundColor = [1 1 1];
            app.reportBasemap.Layout.Row = 2;
            app.reportBasemap.Layout.Column = [1 2];
            app.reportBasemap.Value = 'darkwater';

            % Create reportImageLabel
            app.reportImageLabel = uilabel(app.reportGrid_2);
            app.reportImageLabel.VerticalAlignment = 'bottom';
            app.reportImageLabel.FontSize = 11;
            app.reportImageLabel.Layout.Row = 1;
            app.reportImageLabel.Layout.Column = [3 4];
            app.reportImageLabel.Text = 'Formato e resolução (dpi) das imagens:';

            % Create reportImgFormat
            app.reportImgFormat = uidropdown(app.reportGrid_2);
            app.reportImgFormat.Items = {'jpeg', 'png'};
            app.reportImgFormat.ValueChangedFcn = createCallbackFcn(app, @onProjectParameterValueChanged, true);
            app.reportImgFormat.FontSize = 11;
            app.reportImgFormat.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.reportImgFormat.BackgroundColor = [1 1 1];
            app.reportImgFormat.Layout.Row = 2;
            app.reportImgFormat.Layout.Column = 3;
            app.reportImgFormat.Value = 'jpeg';

            % Create reportImgDpi
            app.reportImgDpi = uidropdown(app.reportGrid_2);
            app.reportImgDpi.Items = {'100', '120', '150', '200'};
            app.reportImgDpi.ValueChangedFcn = createCallbackFcn(app, @onProjectParameterValueChanged, true);
            app.reportImgDpi.FontSize = 11;
            app.reportImgDpi.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.reportImgDpi.BackgroundColor = [1 1 1];
            app.reportImgDpi.Layout.Row = 2;
            app.reportImgDpi.Layout.Column = 4;
            app.reportImgDpi.Value = '100';

            % Create reportBinningLabel
            app.reportBinningLabel = uilabel(app.reportGrid_2);
            app.reportBinningLabel.VerticalAlignment = 'bottom';
            app.reportBinningLabel.FontSize = 11;
            app.reportBinningLabel.Layout.Row = 3;
            app.reportBinningLabel.Layout.Column = [1 4];
            app.reportBinningLabel.Text = {'Sumarização de pontos com níveis superiores ao limiar:'; '(Data-Binning)'};

            % Create reportBinningPanel
            app.reportBinningPanel = uipanel(app.reportGrid_2);
            app.reportBinningPanel.AutoResizeChildren = 'off';
            app.reportBinningPanel.ForegroundColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.reportBinningPanel.BackgroundColor = [0.96078431372549 0.96078431372549 0.96078431372549];
            app.reportBinningPanel.Layout.Row = [4 5];
            app.reportBinningPanel.Layout.Column = [1 2];

            % Create reportBinningGrid
            app.reportBinningGrid = uigridlayout(app.reportBinningPanel);
            app.reportBinningGrid.ColumnWidth = {100, 88};
            app.reportBinningGrid.RowHeight = {'1x', 22};
            app.reportBinningGrid.RowSpacing = 5;
            app.reportBinningGrid.Padding = [10 10 10 5];
            app.reportBinningGrid.BackgroundColor = [1 1 1];

            % Create reportBinningLengthLabel
            app.reportBinningLengthLabel = uilabel(app.reportBinningGrid);
            app.reportBinningLengthLabel.VerticalAlignment = 'bottom';
            app.reportBinningLengthLabel.WordWrap = 'on';
            app.reportBinningLengthLabel.FontSize = 11;
            app.reportBinningLengthLabel.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.reportBinningLengthLabel.Layout.Row = 1;
            app.reportBinningLengthLabel.Layout.Column = [1 2];
            app.reportBinningLengthLabel.Text = {'Comprimento '; 'quadrícula (metros):'};

            % Create reportBinningLength
            app.reportBinningLength = uispinner(app.reportBinningGrid);
            app.reportBinningLength.Step = 50;
            app.reportBinningLength.Limits = [50 1500];
            app.reportBinningLength.RoundFractionalValues = 'on';
            app.reportBinningLength.ValueDisplayFormat = '%.0f';
            app.reportBinningLength.ValueChangedFcn = createCallbackFcn(app, @onProjectParameterValueChanged, true);
            app.reportBinningLength.FontSize = 11;
            app.reportBinningLength.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.reportBinningLength.Layout.Row = 2;
            app.reportBinningLength.Layout.Column = 1;
            app.reportBinningLength.Value = 100;

            % Create reportBinningFcnLabel
            app.reportBinningFcnLabel = uilabel(app.reportBinningGrid);
            app.reportBinningFcnLabel.VerticalAlignment = 'bottom';
            app.reportBinningFcnLabel.WordWrap = 'on';
            app.reportBinningFcnLabel.FontSize = 11;
            app.reportBinningFcnLabel.Layout.Row = 1;
            app.reportBinningFcnLabel.Layout.Column = 2;
            app.reportBinningFcnLabel.Text = {'Função'; 'estatística:'};

            % Create reportBinningFcn
            app.reportBinningFcn = uidropdown(app.reportBinningGrid);
            app.reportBinningFcn.Items = {'min', 'mean', 'median', 'rms', 'max'};
            app.reportBinningFcn.ValueChangedFcn = createCallbackFcn(app, @onProjectParameterValueChanged, true);
            app.reportBinningFcn.FontSize = 11;
            app.reportBinningFcn.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.reportBinningFcn.BackgroundColor = [1 1 1];
            app.reportBinningFcn.Layout.Row = 2;
            app.reportBinningFcn.Layout.Column = 2;
            app.reportBinningFcn.Value = 'rms';

            % Create prjFileCompressionModeLabel
            app.prjFileCompressionModeLabel = uilabel(app.reportGrid_2);
            app.prjFileCompressionModeLabel.VerticalAlignment = 'bottom';
            app.prjFileCompressionModeLabel.WordWrap = 'on';
            app.prjFileCompressionModeLabel.FontSize = 11;
            app.prjFileCompressionModeLabel.Layout.Row = 6;
            app.prjFileCompressionModeLabel.Layout.Column = [1 4];
            app.prjFileCompressionModeLabel.Text = 'Compressão aplicada ao arquivo de saída do projeto?';

            % Create prjFileCompressionMode
            app.prjFileCompressionMode = uidropdown(app.reportGrid_2);
            app.prjFileCompressionMode.Items = {'Não', 'Sim'};
            app.prjFileCompressionMode.ValueChangedFcn = createCallbackFcn(app, @onProjectParameterValueChanged, true);
            app.prjFileCompressionMode.FontSize = 11;
            app.prjFileCompressionMode.BackgroundColor = [1 1 1];
            app.prjFileCompressionMode.Layout.Row = 7;
            app.prjFileCompressionMode.Layout.Column = 1;
            app.prjFileCompressionMode.Value = 'Não';

            % Create SubTab4
            app.SubTab4 = uitab(app.SubTabGroup);
            app.SubTab4.AutoResizeChildren = 'off';
            app.SubTab4.Title = 'MAPEAMENTO DE PASTAS';
            app.SubTab4.BackgroundColor = 'none';

            % Create SubGrid4
            app.SubGrid4 = uigridlayout(app.SubTab4);
            app.SubGrid4.ColumnWidth = {'1x', 20};
            app.SubGrid4.RowHeight = {17, 22, 22, 22, '1x'};
            app.SubGrid4.ColumnSpacing = 5;
            app.SubGrid4.RowSpacing = 5;
            app.SubGrid4.BackgroundColor = [1 1 1];

            % Create DATAHUBPOSTLabel
            app.DATAHUBPOSTLabel = uilabel(app.SubGrid4);
            app.DATAHUBPOSTLabel.VerticalAlignment = 'bottom';
            app.DATAHUBPOSTLabel.FontSize = 10;
            app.DATAHUBPOSTLabel.Layout.Row = 1;
            app.DATAHUBPOSTLabel.Layout.Column = 1;
            app.DATAHUBPOSTLabel.Text = 'DATAHUB - POST:';

            % Create DataHubPOST
            app.DataHubPOST = uieditfield(app.SubGrid4, 'text');
            app.DataHubPOST.Editable = 'off';
            app.DataHubPOST.FontSize = 11;
            app.DataHubPOST.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.DataHubPOST.Layout.Row = 2;
            app.DataHubPOST.Layout.Column = 1;

            % Create DataHubPOSTButton
            app.DataHubPOSTButton = uiimage(app.SubGrid4);
            app.DataHubPOSTButton.ScaleMethod = 'none';
            app.DataHubPOSTButton.ImageClickedFcn = createCallbackFcn(app, @onFolderButtonClicked, true);
            app.DataHubPOSTButton.Tag = 'DataHub_POST';
            app.DataHubPOSTButton.Enable = 'off';
            app.DataHubPOSTButton.Layout.Row = 2;
            app.DataHubPOSTButton.Layout.Column = 2;
            app.DataHubPOSTButton.ImageSource = 'folder-opened-16px.svg';

            % Create userPathLabel
            app.userPathLabel = uilabel(app.SubGrid4);
            app.userPathLabel.VerticalAlignment = 'bottom';
            app.userPathLabel.FontSize = 10;
            app.userPathLabel.Layout.Row = 3;
            app.userPathLabel.Layout.Column = 1;
            app.userPathLabel.Text = 'PASTA DO USUÁRIO:';

            % Create userPath
            app.userPath = uieditfield(app.SubGrid4, 'text');
            app.userPath.Editable = 'off';
            app.userPath.FontSize = 11;
            app.userPath.FontColor = [0.129411764705882 0.129411764705882 0.129411764705882];
            app.userPath.Layout.Row = 4;
            app.userPath.Layout.Column = 1;

            % Create userPathButton
            app.userPathButton = uiimage(app.SubGrid4);
            app.userPathButton.ScaleMethod = 'none';
            app.userPathButton.ImageClickedFcn = createCallbackFcn(app, @onFolderButtonClicked, true);
            app.userPathButton.Tag = 'userPath';
            app.userPathButton.Enable = 'off';
            app.userPathButton.Layout.Row = 4;
            app.userPathButton.Layout.Column = 2;
            app.userPathButton.ImageSource = 'folder-opened-16px.svg';

            % Create DockModule
            app.DockModule = uigridlayout(app.GridLayout);
            app.DockModule.RowHeight = {'1x'};
            app.DockModule.ColumnSpacing = 2;
            app.DockModule.Padding = [5 2 5 2];
            app.DockModule.Visible = 'off';
            app.DockModule.Layout.Row = [2 4];
            app.DockModule.Layout.Column = [3 5];
            app.DockModule.BackgroundColor = [0.1294 0.2 0.2392];

            % Create DockUndockButton
            app.DockUndockButton = uiimage(app.DockModule);
            app.DockUndockButton.ScaleMethod = 'none';
            app.DockUndockButton.ImageClickedFcn = createCallbackFcn(app, @onDockModuleGroupButtonClicked, true);
            app.DockUndockButton.Enable = 'off';
            app.DockUndockButton.Layout.Row = 1;
            app.DockUndockButton.Layout.Column = 1;
            app.DockUndockButton.ImageSource = 'Undock_18White.png';

            % Create DockCloseButton
            app.DockCloseButton = uiimage(app.DockModule);
            app.DockCloseButton.ScaleMethod = 'none';
            app.DockCloseButton.ImageClickedFcn = createCallbackFcn(app, @onDockModuleGroupButtonClicked, true);
            app.DockCloseButton.Layout.Row = 1;
            app.DockCloseButton.Layout.Column = 2;
            app.DockCloseButton.ImageSource = 'Delete_12SVG_white.svg';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = winConfig_exported(Container, varargin)

            % Create UIFigure and components
            createComponents(app, Container)

            % Execute the startup function
            runStartupFcn(app, @(app)startupFcn(app, varargin{:}))

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            if app.isDocked
                children = app.Container.Children;
                if isa(app.Container, 'matlab.ui.Figure') && isprop(app.Container, 'RunningAppInstance') && isprop(app.Container.RunningAppInstance, 'jsBackDoor')
                    children(children == app.Container.RunningAppInstance.jsBackDoor) = [];
                end
                delete(children)
            else
                delete(app.UIFigure)
            end
        end
    end
end
