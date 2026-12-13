% Figure 1C -- x-z view of run 0013, frame 111 (11 s). x to the right, z DOWN (membrane at top, as in poster0111.png).
% Field at zoom 3: 333 x 205 nm (width = view_size/zoom; height = width*800/1300). Ruler major tick = 100 nm (1560 px at 5200 px).
% Focus z = -0.317 puts the top edge at z = -0.42 (membrane z = -0.4 is 20 nm below it) and the bottom edge at z = -0.215.
% Zoom 3 (Dec 2026, checklist item 1C 'crop further'; zoom 3.5 and 4 were tried and rejected): keeps 91% of Hip1R-associated
% points of run 0013 at 11 s (55 of 57 filaments fully in frame); the two long filaments leave the frame. Previous zoom-2 render is in git (commit 420e125).
% Bud centre at 11 s is (-0.014, 0.022, -0.356).
% Palette matches the 1B schematic in Figure1_BiophysJ.svg (bud grey, Arp2/3 #47a0f8, Hip1R #8065a4).
% Background: back_color black (was Cytosim default #161616) so 1C matches the 1D panels and the rose plots;
% the membrane marker stays grey so the membrane band is visible.
% Exact commands used for the final snapshot (4 Dec 2026, this machine, Cytosim play from ~/Desktop/cytosim/bin).
% Simulation: endocytosis2_baseline_zero_diffusion (full Arp2/3 ring, zero Arp2/3 diffusion), run 0013, frame 111 = 11.0 s.
% Data copy: /Volumes/ActiveNAS/Cytosim/abhi_simulations (mirror of the former /Volumes/homes/akamatsuadmin/_Cytosim path).
% play writes poster0111.png into the current directory; it is moved straight into the repo, leaving the run folder unchanged.
%
%   STY=~/Desktop/Abhi/Nonuniformity_manuscript/Panels/figure1
%   cd /Volumes/ActiveNAS/Cytosim/abhi_simulations/endocytosis2_baseline_zero_diffusion_output/run-endocytosis2_baseline_zero_diffusion0000-0013
%   ~/Desktop/cytosim/bin/play "$STY/style_1C_bar.cyp" image frame=111 size=1300,800 magnify=4
%   mv -f poster0111.png "$STY/1C_run0013_frame111_xz_bar.png"
%
% Output: 1C_run0013_frame111_xz_bar.png, 5200 x 3200 px (1300 x 800 window x magnify 4), placed at 56.875 x 35 mm in Figure1_BiophysJ.svg.
% Filaments: style 0 = line segments (eLife 2020 look), line_width 5 px (x magnify 4 = 20 px = 0.22 mm = 0.6 pt at the
% 56.875 mm 1C placement; unchanged by zoom, since width is in pixels). No model points. Plus end = cylinder stub (end_style 3), 7 px; minus end unmarked.
% Arp2/3 (12 px) now stands above the 20 px line, so branch-point complexes are visible.
set internalize display
{
 zoom                 = 3;
 view_size            = 1;
 auto_scale           = 0;
 focus                = -0.014 0.022 -0.317;
 rotation             = 0.7071068 0.7071068 0 0;
 perspective          = 0;
 window_size          = 1300, 800;
 back_color           = 0x000000FF;
 scale_bar            = 10, 0xFFFF88AA, 1;
 point_size           = 12;
}

set fiber:display actin
{
 style                = 0;
 color                = 0xFFFFFFFF, 0x7F7F7FFF, 0xFFFFFF00;
 line_width           = 5;
 points               = 12, 0, 1;
 end_style            = 3, 0;
 end_size             = 7, 7;
}

set hand:display binder
{
 color                = 0x47A0F8FF;
 size                 = 12;
 width                = 8;
}

set hand:display boundNucleator
{
 visible              = 0;
}

set hand:display strongbinder
{
 color                = 0x8065A4FF;
 size                 = 10;
 width                = 6.66667;
}

set hand:display nucleator
{
 visible              = 0;
}

set solid:display bud
{
 color                = 0x999999FF;
 size                 = 12;
 style                = 5;
}

set space:display cell
{
 color                = 0x00000044;
 size                 = 12;
}

set space:display insidecell
{
 color                = 0xFFFFFFFF;
 size                 = 12;
}

set space:display membraneMarker
{
 visible              = 2;
 color                = 0x505050FF;
 size                 = 12;
}
