#!/usr/bin/env bash
# Coconut check of the converted project, run by the exec plugin of its pom (copied into every Coconut module by
# converter/coconut/CythonToCoconutPomsCopier). CoconutBuildCheck (Java) compiles every project module with
# coconut --strict --target sys --no-tco (the runtime and the dependency projects from a compiled module cache), imports
# every module with CPython and checks that the names the code uses resolve, then copies the sources to META-INF/coconut.
# Usage (from the pom): build-cygwin.sh sourceDir outputDir importCheck failOnError [dependencySourceDir...]
# Environment: COCONUT_PYTHON, COCONUT_HOME, COCONUT_JOBS, COCONUT_CHECK_ROOT, COCONUT_CACHE, COCONUT_KEEP_CHECK (see
# CoconutBuildCheck), COCONUT_CHECK (the checker source), COCONUT_CHECK_CLASSES (a compiled checker folder, used when given).
CHECK="${COCONUT_CHECK:-G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/coconut/CoconutBuildCheck.java}"
if [ -n "${COCONUT_CHECK_CLASSES:-}" ]; then
    exec java -cp "$COCONUT_CHECK_CLASSES" CoconutBuildCheck "$@"
fi
exec java "$CHECK" "$@"
