#
# This file is a script which compiles the package manual.
#
if fail = LoadPackage("AutoDoc", "2022.07.10") then
    Error("AutoDoc version 2022.07.10 or newer is required.");
fi;

AutoDoc(rec(
    scaffold := rec(
        TitlePage := false,
        includes := [
            "preface.xml",
            "install.xml",
            "streams.xml",
            "openmath.xml",
            "server.xml",
            "client.xml",
            "examples.xml",
            "parallel.xml",
            "service.xml",
        ],
        bib := "manual",
    ),
    extract_examples := true,
    gapdoc := rec(
        LaTeXOptions := rec( LateExtraPreamble := "\\usepackage[pdftex]{graphicx}" ),
        files := [
            "lib/connect.gd",
            "lib/openmath.gd",
            "lib/process.gd",
            "lib/remote.gd",
            "lib/scscp.gd",
            "lib/utils.g",
            "lib/xstream.gd",
            "par/parlist.g",
            "tracing/tracing.g",
        ],
    ),
));
