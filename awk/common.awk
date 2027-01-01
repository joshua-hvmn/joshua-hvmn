# What the images share: the theme, the animations and a few SVG helpers.

BEGIN {
    if (theme == "dark") {
        surface = "#0d1117"; ink = "#f0f6fc"; muted = "#9198a1"; grid = "#21262d"; other = "#59636e"
        split("#338ced #e76624 #00a888 #d28e05 #e24d8b #0aac23 #9887ef #eb6263 " \
            "#0eb0d0 #9a5505 #a522d2 #87af16", color, " ")
    } else {
        surface = "#ffffff"; ink = "#1f2328"; muted = "#59636e"; grid = "#e4e8ec"; other = "#a8b0b9"
        split("#257de0 #f47230 #00b894 #f2a600 #ee7fac #008a17 #6a4ce2 #ec4647 " \
            "#1696ad #7c410a #ce34d2 #989912", color, " ")
    }
    width = 640
}

function clamp(v, lo, hi) { return v < lo ? lo : v > hi ? hi : v }
function escape(s) { gsub(/&/, "\\&amp;", s); gsub(/</, "\\&lt;", s); return s }

function text(px, py, class, anchor, s) {
    printf "<text x=\"%.1f\" y=\"%.1f\" class=\"%s\" text-anchor=\"%s\">%s</text>\n", \
        px, py, class, anchor, escape(s)
}

# Everything is in its final place without the animations, for viewers that don't run them.
function open_svg(height, title) {
    printf "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 %d %d\" role=\"img\">\n", width, height
    printf "<title>%s</title>\n<style>\n", escape(title)
    print "text{font-family:ui-monospace,SFMono-Regular,Menlo,Consolas,\"Liberation Mono\",monospace}"
    printf ".a{font-size:16px;fill:%s}.b{font-size:13px;fill:%s}\n", ink, muted
    print ".line{fill:none;stroke-width:2;stroke-linecap:round}"
    printf ".dot{stroke:%s;stroke-width:1.5}\n", surface
    print "@media (prefers-reduced-motion:no-preference){"
    print ".line{animation:draw 1.4s ease-out backwards}"
    print ".fade{animation:fade .6s ease-out backwards}"
    print ".up{animation:up .5s ease-out backwards;transform-box:fill-box;transform-origin:bottom}"
    print ".across{animation:across .8s ease-out backwards;transform-box:fill-box;transform-origin:left}"
    print ".dot{animation:pop .35s ease-out backwards;transform-box:fill-box;transform-origin:center}"
    print "@keyframes draw{from{stroke-dasharray:1;stroke-dashoffset:1}to{stroke-dasharray:1;stroke-dashoffset:0}}"
    print "@keyframes fade{from{opacity:0}}"
    print "@keyframes up{from{transform:scaleY(0)}}"
    print "@keyframes across{from{transform:scaleX(0)}}"
    print "@keyframes pop{from{transform:scale(0)}}"
    print "}</style>"
}
