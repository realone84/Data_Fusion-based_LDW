% run_demo.m
% Runs the data fusion LDW model on the sample clip (Clip #20).
% Points the Video input block to clip20.avi in this folder, so the
% hard coded path saved in model.slx is not needed.

here = fileparts(mfilename('fullpath'));
cd(here)

load(fullfile(here, 'parameter.mat'))

open_system(fullfile(here, 'model.slx'))
set_param('model/Video input', 'inputFilename', fullfile(here, 'clip20.avi'))

sim('model')
