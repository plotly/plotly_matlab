function f = addtheme(f, theme)
    %-validate theme name-%

    themePath = fullfile(fileparts(mfilename('fullpath')), 'themes');
    S = dir(fullfile(themePath, '*.json'));

    N = {S.name};

    if ~any(strcmp(N,strcat(theme, '.json'))) == 1
        ME = MException('MyComponent:noSuchVariable', ...
                [strcat('\n<strong>', theme, ...
                '</strong> is not a supported themes.'), ...
                ' Please choose one of these theme names:\n\n', ...
                strrep(strrep([S.name], '...', ''), '.json', ' | ')]);
        throw(ME)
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
