# width in pixels = px size * display scale * em width
# px = pt * 4/3
# em width: Normal 0.5, SemiExtended 0.548 (widths.*.shape in build plan)
#
# Normal: 12pt (16px) is exact at 1x, 1.25x, 1.5x, 1.75x, and 2x
#   At 1x, 9pt, 10.5, 13.5, 15 are whole number pixels. At 1.5x, any whole pt size.
# SemiExtended: never exact, 15px is close at 1x (8.22) and 1.5x (12.33)
#
# alacritty/zellij round character cells to whole pixels.
# VSCode editor doesn't round its character widths, pick one that looks right.

{ iosevka }:
iosevka.override {
  set = "Legible";
  privateBuildPlan = builtins.readFile ./private-build-plan.toml;
}
