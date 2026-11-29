# Generated Code Do Not Modify
# package org.osgi.framework

InvalidSyntaxException.jclass <- JR.newClass("InvalidSyntaxException", function() Exception.jclass, function() list(),
    list(), FALSE)
InvalidSyntaxException.jclinitDone <- FALSE
InvalidSyntaxException.jclinit <- function() {
    if (!InvalidSyntaxException.jclinitDone) {
        InvalidSyntaxException.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InvalidSyntaxException.jfields <- function(this) {
    invisible(NULL)
}
InvalidSyntaxException.jinit_0 <- function(this) {
    Exception.jinit_0(this)
    InvalidSyntaxException.jfields(this)
    invisible(this)
}
InvalidSyntaxException.jnew_0 <- function() { this <- JR.newObject(InvalidSyntaxException.jclass); InvalidSyntaxException.jinit_0(this); this }



