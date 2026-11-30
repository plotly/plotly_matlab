# Plotly Graphing Library for MATLAB® and GNU Octave

[![CI](https://github.com/plotly/plotly_matlab/actions/workflows/ci.yml/badge.svg)](https://github.com/plotly/plotly_matlab/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/plotly/plotly_matlab)](https://github.com/plotly/plotly_matlab/releases)

> Create interactive, web-based charts in your browser from MATLAB® and GNU Octave.

<div align="center">
  <a href="https://dash.plotly.com/project-maintenance">
    <img src="https://dash.plotly.com/assets/images/maintained-by-community.png" width="400px" alt="Maintained by the Plotly Community">
  </a>
</div>

*MATLAB is a registered trademark of The MathWorks, Inc.*

## Features

- Convert native MATLAB and GNU Octave figures to interactive [Plotly](https://plotly.com) charts with a single line of code
- Fully offline: charts render locally in your browser — plotly.js is downloaded once after installing and cached on your machine
- Publication-quality static export (PNG, JPEG, PDF, SVG) via the Kaleido runtime (downloaded once during setup)
- Comparison gallery generator (`makegallery`) showing native and converted figures side by side

## Install

### MATLAB (R2021a or later)

1. Download `plotly_matlab-<version>.mltbx` from the [latest release](https://github.com/plotly/plotly_matlab/releases/latest).
2. In MATLAB's file browser, double-click the file and follow the installer, or run:

   ```matlab
   matlab.addons.install('plotly_matlab-<version>.mltbx')
   ```

   The toolbox installs into your Add-Ons folder, and MATLAB adds it to the path.
3. Download plotly.js (needs an internet connection the first time):

   ```matlab
   getplotlyoffline()
   ```

### GNU Octave, or MATLAB from source

Download the [source](https://github.com/plotly/plotly_matlab/archive/master.zip) (or clone the repository), then run from the extracted folder:

```matlab
plotlysetup_offline()   % adds plotly to the path and downloads plotly.js (requires internet once)
```

This adds plotly to the path for the current session and prints the `addpath` line to add to your `~/.octaverc` (Octave) or `startup.m` (MATLAB) to keep it there.

### Uninstall

- Toolbox: `matlab.addons.uninstall('Plotly Graphing Library for MATLAB')`
- Source: delete the folder and the `addpath` line from your `~/.octaverc` or `startup.m`

The plotly.js bundle and any saved Plotly credentials are kept in a `.plotly` folder in your home folder (`%APPDATA%\.plotly` on Windows); delete it to remove them too.

## Usage

Convert your MATLAB® or Octave figure into an interactive Plotly chart with a single line of code:

```matlab
% Create some data for the two curves to be plotted
x  = 0:0.01:20;
y1 = 200*exp(-0.05*x).*sin(x);
y2 = 0.8*exp(-0.5*x).*sin(10*x);

% Create a plot with 2 y axes using the plotyy function
figure;
[ax, h1, h2] = plotyy(x, y1, x, y2, 'plot');

% Add title and x axis label
xlabel('Time (s)');
title('Frequency Response');

% Use the axis handles to set the labels of the y axes
ylabel(ax(1), 'Low Frequency');
ylabel(ax(2), 'High Frequency');

%--PLOTLY--%
p = fig2plotly; % <-- converts the current figure to an interactive Plotly chart
```

![Sample Plot](sample_plot.png)

The resulting figure is an interactive web chart: pan, zoom, hover, and download from the plotly.js toolbar.

## Static export

Export figures to publication-quality static images:

```matlab
p = fig2plotly;
saveplotlyfig(p, 'testimage.svg')  % PNG, JPEG, PDF, and SVG supported
```

## Online mode

Offline usage is the default and requires nothing. For online features — storing charts on the Plotly cloud, retrieving figures with `getplotlyfig`, and streaming — configure your Plotly credentials:

```matlab
saveplotlycredentials('your_username', 'your_api_key')
```

## Retrieving figures

Fetch figures stored on the Plotly cloud:

```matlab
p = getplotlyfig('chris', 1638)  % downloads the graph data
```


## Gallery

Generate a side-by-side comparison of native and converted figures for over 80 plot types:

```matlab
makegallery('OutputFolder', 'gallery')
```

## Documentation

- [plotly.com/matlab](https://plotly.com/matlab) - official documentation

## Questions & troubleshooting

Ask on the [Plotly Community Forum](https://community.plotly.com/c/plotly-r-matlab-julia-net).

## Contribute

Please do! This is an open source project. Check out [the issues](https://github.com/plotly/plotly_matlab/issues) or open a PR!

We want to encourage a warm, welcoming, and safe environment for contributing to this project. See the [code of conduct](CODE_OF_CONDUCT.md) for more information.

The test suite (`plotly/testing/runplotlytests.m`) runs in both MATLAB and GNU Octave and is executed on every push via GitHub Actions.

## License

[MIT](LICENSE) © Plotly, Inc.
