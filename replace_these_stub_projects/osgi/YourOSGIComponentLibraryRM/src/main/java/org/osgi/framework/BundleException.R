# Generated Code Do Not Modify
# package org.osgi.framework

BundleException.jclass <- JR.newClass("BundleException", function() Exception.jclass, function() list(),
    list(), FALSE)
BundleException.jclinitDone <- FALSE
BundleException.jclinit <- function() {
    if (!BundleException.jclinitDone) {
        BundleException.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BundleException.jfields <- function(this) {
    invisible(NULL)
}
BundleException.jinit_0 <- function(this) {
    Exception.jinit_0(this)
    BundleException.jfields(this)
    invisible(this)
}
BundleException.jnew_0 <- function() { this <- JR.newObject(BundleException.jclass); BundleException.jinit_0(this); this }



