function [filePathList, fileNameList] = getFilesFromPathList(inputPathList, tempFolder, expectedExt)
    arguments
        inputPathList cell
        tempFolder (1,:) char
        expectedExt = []
    end

    filePathList = {};
    fileNameList = {};
    
    idx = 1;
    while true
        currentPath = inputPathList{idx};

        if isfolder(currentPath)
            dirEntries = dir(currentPath);
            dirEntries(ismember({dirEntries.name}, {'.', '..'})) = [];

            if ~isempty(dirEntries)
                inputPathList = [inputPathList, fullfile(dirEntries(1).folder, {dirEntries.name})];
            end

        else
            [~, ~, fileExt] = fileparts(currentPath);
            
            if ~isempty(fileExt) && strcmpi(fileExt, '.zip')
                tempExtractFolder = getTempFolder(tempFolder);
        
                try
                    unzip(currentPath, tempExtractFolder);
    
                    nestedFileList = util.getFilesFromPathList({tempExtractFolder}, tempFolder);
                    filePathList = [filePathList, nestedFileList]; 
                catch
                end

            else
                filePathList{end+1} = inputPathList{idx};
            end
        end
        
        idx = idx+1;
        if idx > numel(inputPathList)
            break
        end
    end

    if ~isempty(filePathList)
        [~, fileBaseNameList, fileExtList] = fileparts(filePathList);        
        fileNameWithExtList = strcat(fileBaseNameList, fileExtList);
        [fileNameList, fileNameIdxs] = unique(fileNameWithExtList, 'stable');
        filePathList = filePathList(fileNameIdxs);
        fileExtList  = fileExtList(fileNameIdxs);
        
        if ~isempty(expectedExt)
            matchesExpectedExt = ismember(lower(fileExtList), lower(expectedExt));    
            filePathList = filePathList(matchesExpectedExt);
            fileNameList = fileNameList(matchesExpectedExt);
        end
    end
end

%-------------------------------------------------------------------------%
function tempFolder = getTempFolder(baseTempFolder)
    if isfolder(baseTempFolder)
        tempFolder = fullfile(baseTempFolder, char(matlab.lang.internal.uuid()));
    else
        tempFolder = tempname;
    end
end