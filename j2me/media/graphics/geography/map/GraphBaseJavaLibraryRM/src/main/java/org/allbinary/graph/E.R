# Generated Code Do Not Modify
# package org.allbinary.graph

E.jclass <- JR.newClass("E", function() JObject.jclass, function() list(),
    list(), FALSE)
E.jcell_e <- NULL
E.jclinitDone <- FALSE
E.jclinit <- function() {
    if (!E.jclinitDone) {
        E.jclinitDone <<- TRUE
        E.jcell_e <<- E.jnew_0()
    }
    invisible(NULL)
}
E.jstatic_e <- function() { E.jclinit(); E.jcell_e }
E.jsetstatic_e <- function(jvalue) { E.jclinit(); E.jcell_e <<- jvalue; invisible(jvalue) }

E.jfields <- function(this) {
    invisible(NULL)
}
E.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    E.jfields(this)
    invisible(this)
}
E.jnew_0 <- function() { this <- JR.newObject(E.jclass); E.jinit_0(this); this }

E.jvm_newInstance_0 <- function(this) {
        return(E.jstatic_e())
}
JR.defineMethod(E.jclass, "jm_newInstance_0", E.jvm_newInstance_0)



