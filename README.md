# Data Fusion based Lane Departure Warning Framework Using Fuzzy Logic

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.5241452.svg)](https://doi.org/10.5281/zenodo.5241452)

MATLAB Simulink implementation of the data fusion based lane departure warning (LDW) framework described in Em, Hossen and Wong (2021), *F1000Research* 10:896. The framework fuses the lateral offset ratio from a vision based LDW framework with the yaw acceleration response of a nine degree of freedom model based vehicle dynamics framework through a multi input single output fuzzy logic controller, reducing false lane departure detection in daytime and nighttime driving.

This work originates from the author's PhD thesis, *Data Fusion-Based Lane Departure Warning Framework Using Fuzzy Logic* (Multimedia University, 2019).

## Repository contents

| File | Description |
|---|---|
| `model.slx` | Simulink model of the data fusion LDW framework |
| `parameter.mat` | Workspace variables for Clip #20: vehicle and tyre parameters for the vehicle dynamics model, the fuzzy inference system `ld`, and the synchronized inputs `t`, `speed_edited` and `angle_edited` (240 samples at 30 Hz). It also holds the outputs of a previous run (`LO`, `NEWLO`, `yawrate`, `yawacc`, lane coordinates `X11` to `Y22`) |
| `clip20.avi` | Sample road footage (Clip #20, nighttime urban driving) |

## Requirements

The model was saved in MATLAB R2019a (9.6). It needs:

* MATLAB and Simulink
* Fuzzy Logic Toolbox (Fuzzy Logic Controller block)
* Computer Vision Toolbox (From Multimedia File, Hough Transform, Hough Lines, Autothreshold, Draw Shapes, Insert Text and Video Viewer blocks)
* DSP System Toolbox (Submatrix and Overwrite Values blocks)

Later releases should open the model and offer to upgrade it.

## Usage

Quick start: place all files in one folder and run `run_demo` in MATLAB. The script loads the parameters, points the video block to `clip20.avi` and runs the simulation. The manual steps are:

1. Place `model.slx`, `parameter.mat` and `clip20.avi` in the same folder and set it as the MATLAB current folder.
2. Load the workspace variables:
   ```matlab
   load('parameter.mat')
   ```
3. Open the model:
   ```matlab
   open_system('model')
   ```
4. The **Video input** block (From Multimedia File) still points to the original path `C:\Users\embb8\Desktop\clip20.avi`. Double click the block and change the file name to `clip20.avi`, or run:
   ```matlab
   set_param('model/Video input', 'inputFilename', fullfile(pwd, 'clip20.avi'))
   ```
5. Run the simulation (fixed step discrete solver, step size 1/30 s, stop time 8 s, which matches the 240 frames of Clip #20):
   ```matlab
   sim('model')
   ```
   The fuzzy logic controller output switches the Video Viewer between the lane departure and no lane departure frames, so the viewer shows the detected lane markings with the fused warning decision. The lateral offset ratio, yaw rate, yaw acceleration and fuzzy output are written to the workspace as `LO`, `yawrate`, `yawacc` and `NEWLO`.

To run another clip from the dataset, download the clip and its steering wheel angle and vehicle speed data, set `t`, `speed_edited` and `angle_edited` to the clip's time base and signals, point the Video input block to the new video, and set the stop time to the clip duration.

## Dataset

The framework was developed and validated on a self collected Malaysian urban and highway driving dataset, documented in full in:

> P. P. Em, "A Malaysian Urban and Highway Driving Dataset for Lane Detection and Lane Departure Warning Research," *IEEE Open Journal of Intelligent Transportation Systems*, vol. 7, pp. 3004 to 3013, 2026. doi:[10.1109/OJITS.2026.3756249](https://doi.org/10.1109/OJITS.2026.3756249)

Clips 5 to 27 include synchronized steering wheel angle and vehicle speed and are the clips used by this code. Each clip is a separate Mendeley Data record:

| Clip | DOI | Clip | DOI |
|---|---|---|---|
| 5 | [10.17632/f24x2p6b5h.3](https://doi.org/10.17632/f24x2p6b5h.3) | 17 | [10.17632/bxmmttx535.3](https://doi.org/10.17632/bxmmttx535.3) |
| 6 | [10.17632/xskxs82mz6.3](https://doi.org/10.17632/xskxs82mz6.3) | 18 | [10.17632/smx7tbx29p.3](https://doi.org/10.17632/smx7tbx29p.3) |
| 7 | [10.17632/dppstzh8n6.4](https://doi.org/10.17632/dppstzh8n6.4) | 19 | [10.17632/kcxpm835gw.3](https://doi.org/10.17632/kcxpm835gw.3) |
| 8 | [10.17632/hgt5whhj6n.3](https://doi.org/10.17632/hgt5whhj6n.3) | 20 | [10.17632/m25z57438h.3](https://doi.org/10.17632/m25z57438h.3) |
| 9 | [10.17632/bvbykc4hxf.4](https://doi.org/10.17632/bvbykc4hxf.4) | 21 | [10.17632/cjptbmddpk.4](https://doi.org/10.17632/cjptbmddpk.4) |
| 10 | [10.17632/g98zzcn6nr.3](https://doi.org/10.17632/g98zzcn6nr.3) | 22 | [10.17632/yhd2j7ddxc.3](https://doi.org/10.17632/yhd2j7ddxc.3) |
| 11 | [10.17632/z3yjbd4567.3](https://doi.org/10.17632/z3yjbd4567.3) | 23 | [10.17632/5zjf62drv7.3](https://doi.org/10.17632/5zjf62drv7.3) |
| 12 | [10.17632/ytn823rw8j.3](https://doi.org/10.17632/ytn823rw8j.3) | 24 | [10.17632/r8vm7nbgvm.3](https://doi.org/10.17632/r8vm7nbgvm.3) |
| 13 | [10.17632/946jzttn7n.3](https://doi.org/10.17632/946jzttn7n.3) | 25 | [10.17632/642n3xx8s6.3](https://doi.org/10.17632/642n3xx8s6.3) |
| 14 | [10.17632/cww75348bj.3](https://doi.org/10.17632/cww75348bj.3) | 26 | [10.17632/wmymrk79tg.3](https://doi.org/10.17632/wmymrk79tg.3) |
| 15 | [10.17632/k74tdgbhjm.3](https://doi.org/10.17632/k74tdgbhjm.3) | 27 | [10.17632/wb4hgnr6k3.3](https://doi.org/10.17632/wb4hgnr6k3.3) |
| 16 | [10.17632/hps9jsjwxp.4](https://doi.org/10.17632/hps9jsjwxp.4) | | |

Companion records:

* Vehicle Input Parameters (vehicle and tyre parameters for the vehicle dynamics model): [10.17632/6wfg4kdkbb.2](https://doi.org/10.17632/6wfg4kdkbb.2)
* Clip level lane annotation table: [10.17632/tskd2pmy66.1](https://doi.org/10.17632/tskd2pmy66.1)
* Automated lane boundary annotations: [10.17632/cnsj5fnb29.2](https://doi.org/10.17632/cnsj5fnb29.2)
* File integrity checksums: [10.17632/cy52rs8vbx.1](https://doi.org/10.17632/cy52rs8vbx.1)

## Related publications

1. P. P. Em, J. Hossen and E. K. Wong, "Data fusion based lane departure warning framework using fuzzy logic," *F1000Research*, vol. 10, p. 896, 2021. doi:[10.12688/f1000research.67209.1](https://doi.org/10.12688/f1000research.67209.1)
2. P. P. Em, J. Hossen, I. Fitrian and E. K. Wong, "Vision-based lane departure warning framework," *Heliyon*, vol. 5, no. 8, e02169, 2019. doi:[10.1016/j.heliyon.2019.e02169](https://doi.org/10.1016/j.heliyon.2019.e02169)
3. P. P. Em, J. Hossen and E. K. Wong, "Lane departure warning estimation using yaw acceleration," *Open Engineering*, vol. 11, no. 1, pp. 102 to 111, 2020. doi:[10.1515/eng-2021-0008](https://doi.org/10.1515/eng-2021-0008)
4. P. P. Em, J. Hossen, F. Imaduddin, E. K. Wong and U. Sabino, "Experimental of vision-based lane markings segmentation methods in lane detection application," *Journal of Engineering Science and Technology Review*, vol. 12, no. 1, pp. 185 to 195, 2019. doi:[10.25103/jestr.121.22](https://doi.org/10.25103/jestr.121.22)

## How to cite

If you use this code, please cite the F1000Research article (reference 1 above) and the software archive:

> Em, P. P. (2021). *Data Fusion based Lane Departure Warning Framework Using Fuzzy Logic (MATLAB Simulink Implementation)* (Version v1.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.5241452

If you use the driving data, please also cite the IEEE OJ-ITS dataset paper.

## Funding

Ministry of Higher Education Malaysia, Fundamental Research Grant Scheme FRGS/1/2018/TK03/MMU/02/1, and the Multimedia University Mini Fund MMUI/180170.

## Licence

Code is released under the MIT License (see `LICENSE`). The driving data on Mendeley Data are released under CC BY 4.0.
