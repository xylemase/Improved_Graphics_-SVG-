# This script is to convert any code into an SVG that can be endowned with 
# extra explanatory content to gradually reveal an explanation of each line
# of code.
# Since I expect the output of this to fit into the width of a nicely-formatted 
# report, I am assuming that the author of the code to have observe an 80 char
# width to the column of code.
# The approach taken here is to partition each line of code into its own tspan
# object under one global text object. This is done as a first pass to automate 
# the most tedious aspect of the conversion. There may be good reason to group
# lines into separate <text> objects, but that is left to the user as a post-
# processing detail.
# It seems to work well with the font I've chosen to observe a 1.2em advance
# vertically down the page.
# and an indent of 10 em per leading space. The script basically remembers
# 
#

# Set up a closure to mete out line offsets.
#sub row-count-gen {
#    my $file-row-count = 0;
#    return sub row-increm {
#        return ++$file-row-count;
#    }


sub MAIN($orig_code_file) {
    my $if = $orig_code_file;
    my $of = "{$orig_code_file}.out.html";
    say "The input file candidate is $if.IO.absolute\n\n";
    my $ifh = $if.IO.open;
    my $ofh = $of.IO.open: :a; 
    my $line-pattern = /^(" "*)(\w.*)$/;
    for $ifh.IO.lines(:enc<utf8>) -> $line {
        my $svg_2_encompass = $line-pattern ~~ $line-pattern;
        repl;
    }
}
        
     


