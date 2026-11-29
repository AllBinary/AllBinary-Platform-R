# Generated Code Do Not Modify
# package org.allbinary.animation.vector

ARectangleFilledAnimation.jclass <- JR.newClass("ARectangleFilledAnimation", function() RectangleFilledAnimation.jclass, function() list(),
    list(x = 0, y = 0), FALSE)
ARectangleFilledAnimation.jclinitDone <- FALSE
ARectangleFilledAnimation.jclinit <- function() {
    if (!ARectangleFilledAnimation.jclinitDone) {
        ARectangleFilledAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ARectangleFilledAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ARectangleFilledAnimation.jinit_0 <- function(this) {
        RectangleFilledAnimation.jinit_3(this, 0, 0, JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"))
        ARectangleFilledAnimation.jfields(this)
    invisible(this)
}
ARectangleFilledAnimation.jnew_0 <- function() { this <- JR.newObject(ARectangleFilledAnimation.jclass); ARectangleFilledAnimation.jinit_0(this); this }

ARectangleFilledAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(ARectangleFilledAnimation.jclass, "jm_nextFrame_0", ARectangleFilledAnimation.jvm_nextFrame_0)

ARectangleFilledAnimation.jvm_paintXY_3 <- function(this, graphics, unusedX, unusedY) {
        JR.sendSuper(ARectangleFilledAnimation.jclass, this, "jm_paintXY_3", graphics, this$x, this$y)
}
JR.defineMethod(ARectangleFilledAnimation.jclass, "jm_paintXY_3", ARectangleFilledAnimation.jvm_paintXY_3)



