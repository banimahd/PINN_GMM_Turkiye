function excelProcessorGUI( Params_ASB14, Params_KAAH15)
% Create the main figure window
fig = figure('Name', 'PINN GMM Processor', ...
    'Position', [300, 100, 600, 400], ...
    'NumberTitle', 'off', ...
    'MenuBar', 'none', ...
    'ToolBar', 'none', ...
    'Resize', 'off');

% Title
uicontrol('Style', 'text', ...
    'String', 'PINN GMM Processor', ...
    'Position', [70, 350, 500, 30], ...
    'FontSize', 18, ...
    'ForegroundColor','blue',...
    'FontWeight', 'bold');
% Title
uicontrol('Style', 'text', ...
    'String', 'Made by Amir Banimahd', ...
    'Position', [10, 5, 200, 20], ...
    'FontSize', 10, 'ForegroundColor','black','FontWeight', 'bold');


% Input file selection
uicontrol('Style', 'text', ...
    'String', 'Input Excel File:', ...
    'Position', [20, 290, 180, 40], ...
    'HorizontalAlignment', 'left', ...
    'FontSize', 16, ...
    'FontWeight', 'bold');

inputPathEdit = uicontrol('Style', 'edit', ...
    'Position', [220, 300, 250, 25], ...
    'HorizontalAlignment', 'left', ...
    'BackgroundColor', 'white');

browseButton = uicontrol('Style', 'pushbutton', ...
    'String', 'Browse', ...
    'Position', [490, 300, 80, 25], ...
    'FontSize', 12, ...,
    'Callback', @browseFile); %#ok<*NASGU>

% Process button
processButton = uicontrol('Style', 'pushbutton', ...
    'String', 'Process Excel File', ...
    'Position', [220, 250, 180, 40], ...
    'ForegroundColor','r',...
    'FontSize', 14, ...,
    'FontWeight', 'bold',...
    'Callback', @processData);

% Output file selection
uicontrol('Style', 'text', ...
    'String', 'Output Excel File:', ...
    'Position', [20, 195, 190, 30], ...
    'HorizontalAlignment', 'left', ...
    'FontSize', 16, ...,
    'FontWeight', 'bold');

outputPathEdit = uicontrol('Style', 'edit', ...
    'Position', [220, 200, 250, 25], ...
    'HorizontalAlignment', 'left', ...
    'BackgroundColor', 'white');

%     % Status message area
statusText = uicontrol('Style', 'text', ...
    'String', 'Select an Excel file to process', ...
    'Position', [140, 150, 500, 30], ...
    'HorizontalAlignment', 'left', ...
    'FontSize', 14, ...,
    'ForegroundColor', [0.2, 0.2, 0.8]);

% Results preview (if needed)
uicontrol('Style', 'text', ...
    'String', 'Processing Log:', ...
    'Position', [50, 130, 160, 20], ...
    'HorizontalAlignment', 'left', ...
    'FontSize', 12, ...
    'FontWeight', 'bold');

resultText = uicontrol('Style', 'edit', ...
    'Max', 10, ...
    'Min', 0, ...
    'Position', [50, 35, 530, 80], ...
    'HorizontalAlignment', 'left', ...
    'BackgroundColor', [0.95, 0.95, 0.95], ...
    'Style', 'listbox');

% Store handles in a structure
handles.inputPathEdit = inputPathEdit;
handles.outputPathEdit = outputPathEdit;
handles.statusText = statusText;
handles.resultText = resultText;
handles.fig = fig;

% Store handles in the figure
guidata(fig, handles);

% File browser callback function
    function browseFile(~, ~)
        [filename, pathname] = uigetfile({'*.xlsx;*.xls', 'Excel Files (*.xlsx, *.xls)'}, ...
            'Select Excel File');
        if isequal(filename, 0)
            return; % User canceled
        end

        fullPath = fullfile(pathname, filename);
        handles = guidata(gcbo);
        set(handles.inputPathEdit, 'String', fullPath);

        % Auto-generate output filename
        [path, name, ~] = fileparts(fullPath);
        outputPath = fullfile(path, [name '_processed.xlsx']);
        set(handles.outputPathEdit, 'String', outputPath);

        set(handles.statusText, 'String', 'File selected. Click "Process Excel File" to continue.');
        set(handles.statusText, 'ForegroundColor', [0, 0.6, 0]);
    end

% Output file selection callback
%     function selectOutputFile(~, ~)
%         handles = guidata(gcbo);
%         inputPath = get(handles.inputPathEdit, 'String');
% 
%         if isempty(inputPath)
%             errordlg('Please select an input file first.', 'Error');
%             return;
%         end
% 
%         [filename, pathname] = uiputfile({'*.xlsx', 'Excel File (*.xlsx)'; ...
%             '*.csv', 'CSV File (*.csv)'; ...
%             '*.mat', 'MAT File (*.mat)'}, ...
%             'Save Output As', ...
%             get(handles.outputPathEdit, 'String'));
%         if isequal(filename, 0)
%             return; % User canceled
%         end
% 
%         fullPath = fullfile(pathname, filename);
%         set(handles.outputPathEdit, 'String', fullPath);
%     end

% Process data callback function
    function processData(~, ~)
        handles = guidata(gcbo);
        inputPath = get(handles.inputPathEdit, 'String');
        outputPath = get(handles.outputPathEdit, 'String');

        % Validate inputs
        if isempty(inputPath)
            errordlg('Please select an input Excel file.', 'Error');
            return;
        end

        if ~exist(inputPath, 'file')
            errordlg('Input file does not exist.', 'Error');
            return;
        end

        if isempty(outputPath)
            errordlg('Please specify an output file.', 'Error');
            return;
        end

        set(handles.statusText, 'String', 'Processing...');
        set(handles.statusText, 'ForegroundColor', [0.8, 0.5, 0]);
        drawnow;

        try
            % Read the Excel file
            logMessage(handles, 'Reading Excel file...');
            [numData, txtData, rawData] = xlsread(inputPath); %#ok<*XLSRD>

            logMessage(handles, sprintf('File contains %d rows and %d columns', size(rawData, 1), size(rawData, 2)));

            % Process the data (this is a sample processing step)
            logMessage(handles, 'Processing data...');

            if ~isempty(numData)

                % Check the validity of input matrix
                validate_Inputs(numData)



                for i=1:size(numData,1)
                    Mw   = numData(i,1);
                    VS30 = numData(i,2);
                    RJB  = numData(i,3);
                    FM   = numData(i,4);
                    Input(i,:) = [Mw, VS30, RJB, FM]; %#ok<*AGROW>
                    [Output_ASB14, Output_KAAH15]     = Call_Back_Excel(Mw, VS30, RJB, FM, Params_ASB14, Params_KAAH15);
                    results_ASB14(i,:)  = Output_ASB14';
                    results_KAAH15(i,:) = Output_KAAH15';
                end

                logMessage(handles, 'Calculated IMs for defined input data');
            end

            % Example: Count text entries
            if ~isempty(txtData)
                textStats = cellfun(@(x) sum(cellfun(@(y) ischar(y) && ~isempty(y), x)), ...
                    {txtData}, 'UniformOutput', false);
                logMessage(handles, sprintf('Processed %d text entries', textStats{1}));
            end

            logMessage(handles, sprintf('Results saved to Excel file: %s', outputPath));

            filename = 'Resutls.xlsx';

            % write for ASB14
            sheet = 'Resutls_ASB14';
            xlRange = 'F2';
            xlswrite(filename,results_ASB14,sheet,xlRange); %#ok<*XLSWT>
            xlRange = 'A2';
            xlswrite(filename,Input,sheet,xlRange);

            xlRange = 'A1';
            xlswrite(filename,{'Mw';'VS30';'RJB';'FM'}',sheet,xlRange);

            xlRange = 'F1';
            Output_Param_Names = {'PGA';'PGV';
                'PSa_0.030';'PSa_0.050';'PSa_0.075';'PSa_0.100';'PSa_0.150';'PSa_0.200';
                'PSa_0.250';'PSa_0.300';'PSa_0.400';'PSa_0.500';'PSa_0.750';'PSa_1.000';
                'PSa_1.500';'PSa_2.000';'PSa_2.500';'PSa_3.000';'PSa_3.500';'PSa_4.000';}';
            xlswrite(filename,Output_Param_Names,sheet,xlRange);

            % write for KAAH15
            sheet = 'Resutls_KAAH15';
            xlRange = 'F2';
            xlswrite(filename,results_KAAH15,sheet,xlRange); %#ok<*XLSWT>
            xlRange = 'A2';
            xlswrite(filename,Input,sheet,xlRange);

            xlRange = 'A1';
            xlswrite(filename,{'Mw';'VS30';'RJB';'FM'}',sheet,xlRange);

            xlRange = 'F1';
            Output_Param_Names = {'PGA';'PGV';
                'PSa_0.030';'PSa_0.050';'PSa_0.075';'PSa_0.100';'PSa_0.150';'PSa_0.200';
                'PSa_0.250';'PSa_0.300';'PSa_0.400';'PSa_0.500';'PSa_0.750';'PSa_1.000';
                'PSa_1.500';'PSa_2.000';'PSa_2.500';'PSa_3.000';'PSa_3.500';'PSa_4.000';}';
            xlswrite(filename,Output_Param_Names,sheet,xlRange);


            set(handles.statusText, 'String', 'Processing completed successfully!');
            set(handles.statusText, 'ForegroundColor', [0, 0.6, 0]);

        catch ME
            errordlg(sprintf('Error processing file: %s', ME.message), 'Error');
            logMessage(handles, sprintf('Error: %s', ME.message));
            set(handles.statusText, 'String', 'Error processing file');
            set(handles.statusText, 'ForegroundColor', [0.8, 0, 0]);
        end
    end

% Helper function to add messages to the log
    function logMessage(handles, message)
        currentTime = datestr(now, 'HH:MM:SS');
        fullMessage = sprintf('[%s] %s', currentTime, message);

        currentContent = get(handles.resultText, 'String');
        if isempty(currentContent)
            newContent = {fullMessage};
        elseif ischar(currentContent)
            newContent = {currentContent; fullMessage};
        else
            newContent = [currentContent; {fullMessage}];
        end

        set(handles.resultText, 'String', newContent);
        set(handles.resultText, 'Value', length(newContent)); % Auto-scroll to bottom
        drawnow;
    end
end





function validate_Inputs(Inputs)
% Inputs: N x 4 matrix
Mw   = Inputs(:, 1);
VS30 = Inputs(:, 2);
RJB  = Inputs(:, 3);
FM   = Inputs(:, 4);

% Check each condition (returns logical vectors)
validFM = ismember(FM, [1, 2, 3]);
validMw = (Mw >= 4) & (Mw <= 7.8);
validRJB = (RJB >= 0.1) & (RJB <= 200);
validVS30 = (VS30 >= 180) & (VS30 <= 1380);

% All conditions must be true for each row
allValid = validFM & validMw & validRJB & validVS30;
invalidRows = find(~allValid);

% Report results
if isempty(invalidRows)
    fprintf('✅ All %d rows are valid!\n', length(allValid));
else
    fprintf('❌ Validation failed for %d rows:\n', length(invalidRows));
    fprintf('----------------------------------------\n');

    for i = 1:length(invalidRows)
        idx = invalidRows(i);
        fprintf('Row %d: ', idx);

        % Report which parameters failed
        issues = {};
        count = 0;
        if ~validFM(idx)
            count = count + 1;
            issues{count} = sprintf('FM=%.0f (must be 1,2,3)', FM(idx));
        end
        if ~validMw(idx)
            count = count + 1;
            issues{count} = sprintf('Mw=%.2f (must be 4.0-7.8)', Mw(idx));
        end
        if ~validRJB(idx)
            count = count + 1;
            issues{count} = sprintf('RJB=%.2f (must be 0.1-200)', RJB(idx));
        end
        if ~validVS30(idx)
            count = count + 1;
            issues{count} = sprintf('VS30=%.2f (must be 180-1380)', VS30(idx));
        end

        fprintf('%s\n', strjoin(issues, ', '));
        fprintf('  Values: [%.0f, %.2f, %.2f, %.2f]\n', ...
            FM(idx), Mw(idx), RJB(idx), VS30(idx));
    end
    fprintf('----------------------------------------\n');
end
end
