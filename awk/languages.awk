# Adds up `git ls-tree -r -l` by language: code|n|language|bytes. Prose, data and config don't count.

BEGIN {
    # .bats files are Bash with a test runner
    split("sh Shell bash Shell zsh Shell fish Shell bats Shell awk Awk lua Lua go Go rs Rust " \
        "ts TypeScript tsx TypeScript js JavaScript jsx JavaScript mjs JavaScript " \
        "html HTML css CSS py Python c C cpp C++", pairs, " ")
    for (i = 1; i in pairs; i += 2) language[pairs[i]] = pairs[i + 1]
}

# <mode> <type> <object> <size>\t<path>
{
    path = substr($0, index($0, "\t") + 1)
    file = path; sub(/.*\//, "", file)
    if (file ~ /\./) {
        extension = file; sub(/.*\./, "", extension)
        if (extension in language) bytes[language[extension]] += $4
    } else if ($1 == "100755") {
        bytes["Shell"] += $4        # my commands: executable, and no extension
    }
}

END { for (l in bytes) print "code|" n "|" l "|" bytes[l] }
