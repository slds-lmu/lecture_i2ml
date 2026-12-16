# Overleaf support: lets plain latexmk (as Overleaf runs it) find the central
# slidemk style and latex-math in slidemk/, a read-only copy that a workflow
# refreshes from lecture_service_2. slidemk itself does not read this file.
# Overleaf starts latexmk in the project root and then compiles in the main
# file's folder (latexmk -cd), so search upwards from the start folder.
use Cwd qw(getcwd);
use File::Basename qw(dirname);
my $slidemk_root = getcwd();
$slidemk_root = dirname($slidemk_root)
  while !-d "$slidemk_root/slidemk/style" && $slidemk_root ne dirname($slidemk_root);
if (-d "$slidemk_root/slidemk/style") {
  $ENV{'TEXINPUTS'} = "$slidemk_root/slidemk/style:$slidemk_root/slidemk/latex-math:" . ($ENV{'TEXINPUTS'} // '');
}
$pdf_mode = 1;
