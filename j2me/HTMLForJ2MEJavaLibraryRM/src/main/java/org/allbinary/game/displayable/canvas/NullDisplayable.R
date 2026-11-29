# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

#HTMLForJ2ME
NullDisplayable.jclass <- JR.newClass("NullDisplayable", function() Canvas.jclass, function() list(),
    list(baseGameStatistics = NULL), FALSE)
NullDisplayable.jcell_SINGLETON <- NULL
NullDisplayable.jclinitDone <- FALSE
NullDisplayable.jclinit <- function() {
    if (!NullDisplayable.jclinitDone) {
        NullDisplayable.jclinitDone <<- TRUE
        NullDisplayable.jcell_SINGLETON <<- NullDisplayable.jnew_0()
    }
    invisible(NULL)
}
NullDisplayable.jstatic_SINGLETON <- function() { NullDisplayable.jclinit(); NullDisplayable.jcell_SINGLETON }
NullDisplayable.jsetstatic_SINGLETON <- function(jvalue) { NullDisplayable.jclinit(); NullDisplayable.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NullDisplayable.jfields <- function(this) {
    this$baseGameStatistics <- GameStatisticsFactory.jm_getInstance_0()
    invisible(NULL)
}

NullDisplayable.jinit_0 <- function(this) {
    Canvas.jinit_0(this)
    NullDisplayable.jfields(this)
    invisible(this)
}
NullDisplayable.jnew_0 <- function() { this <- JR.newObject(NullDisplayable.jclass); NullDisplayable.jinit_0(this); this }

NullDisplayable.jm_getInstance_0 <- function() {
        return(NullDisplayable.jstatic_SINGLETON())
}

NullDisplayable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$baseGameStatistics, "jm_nextRefresh_0")
}
JR.defineMethod(NullDisplayable.jclass, "jm_paint_1", NullDisplayable.jvm_paint_1)



