# Generated Code Do Not Modify
# package org.allbinary.game.input

AndroidAPI1KeyFactory.jclass <- JR.newClass("AndroidAPI1KeyFactory", function() AndroidKeyFactory.jclass, function() list(),
    list(), FALSE)
AndroidAPI1KeyFactory.jcell_instance <- NULL
AndroidAPI1KeyFactory.jclinitDone <- FALSE
AndroidAPI1KeyFactory.jclinit <- function() {
    if (!AndroidAPI1KeyFactory.jclinitDone) {
        AndroidAPI1KeyFactory.jclinitDone <<- TRUE
        AndroidAPI1KeyFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
AndroidAPI1KeyFactory.jstatic_instance <- function() { AndroidAPI1KeyFactory.jclinit(); AndroidAPI1KeyFactory.jcell_instance }
AndroidAPI1KeyFactory.jsetstatic_instance <- function(jvalue) { AndroidAPI1KeyFactory.jclinit(); AndroidAPI1KeyFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AndroidAPI1KeyFactory.jfields <- function(this) {
    invisible(NULL)
}

AndroidAPI1KeyFactory.jinit_0 <- function(this) {
    AndroidKeyFactory.jinit_0(this)
    AndroidAPI1KeyFactory.jfields(this)
    invisible(this)
}
AndroidAPI1KeyFactory.jnew_0 <- function() { this <- JR.newObject(AndroidAPI1KeyFactory.jclass); AndroidAPI1KeyFactory.jinit_0(this); this }

AndroidAPI1KeyFactory.jm_getInstance_0 <- function() {
        if (JR.same(AndroidAPI1KeyFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            AndroidAPI1KeyFactory.jsetstatic_instance(AndroidAPI1KeyFactory.jnew_0())
        }
        return(AndroidAPI1KeyFactory.jstatic_instance())
}



