$pdf_mode = 1;                 # pdflatex  (5 = xelatex, then define $xelatex instead)
$out_dir  = '../build';        # only the PDF lands here
$aux_dir  = '/aux';            # aux files stay inside a Docker volume
$emulate_aux = 1;
@default_files = ('main.tex');
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error %O %S';

# Mirror src/ subfolders into the aux dir so \include{chapters/...} can write its .aux files
use File::Find; use File::Path qw(make_path);
find({ wanted => sub { make_path("$aux_dir/$File::Find::name") if -d }, no_chdir => 1 }, '.');
