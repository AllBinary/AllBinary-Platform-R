# Generated Code Do Not Modify
# package org.osgi.framework

Constants.jclass <- JR.newClass("Constants", function() NULL, function() list(),
    list(), TRUE)
Constants.jcell_BUNDLE_SYMBOLICNAME <- NULL
Constants.jclinitDone <- FALSE
Constants.jclinit <- function() {
    if (!Constants.jclinitDone) {
        Constants.jclinitDone <<- TRUE
        Constants.jcell_BUNDLE_SYMBOLICNAME <<- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    }
    invisible(NULL)
}
Constants.jstatic_BUNDLE_SYMBOLICNAME <- function() { Constants.jclinit(); Constants.jcell_BUNDLE_SYMBOLICNAME }
Constants.jsetstatic_BUNDLE_SYMBOLICNAME <- function(jvalue) { Constants.jclinit(); Constants.jcell_BUNDLE_SYMBOLICNAME <<- jvalue; invisible(jvalue) }



