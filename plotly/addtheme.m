function f = addtheme(f, theme)
    %-validate theme name-%

    themePath = fullfile(fileparts(mfilename('fullpath')), 'themes');
    S = dir(fullfile(themePath, '*.json'));

    N = {S.name};

    if ~any(strcmp(N, strcat(theme, '.json')))
        error('addtheme:unknownTheme', ...
            '%s is not a supported theme. Choose one of: %s', ...
            theme, strjoin(strrep(N, '.json', ''), ' | '));
    end

    %-add theme to figure-%

    fname = fullfile(themePath, sprintf('%s.json', theme));
    fid = fopen(fname);
    raw = fread(fid,inf);
    str = char(raw');
    fclose(fid);
    theme_template = jsondecode(str);

    f.layout.template = theme_template;
end
