# Generated Code Do Not Modify
# package org.allbinary.animation

FillAnimation.jclass <- JR.newClass("FillAnimation", function() IndexedAnimation.jclass, function() list(),
    list(pixelBuffer = NULL, width = 0, height = 0), FALSE)
FillAnimation.jclinitDone <- FALSE
FillAnimation.jclinit <- function() {
    if (!FillAnimation.jclinitDone) {
        FillAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FillAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

FillAnimation.jinit_4 <- function(this, pixelBuffer, width, height, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        FillAnimation.jfields(this)
        this$width <- 100
        this$height <- 100
        this$pixelBuffer <- pixelBuffer
    invisible(this)
}
FillAnimation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(FillAnimation.jclass); FillAnimation.jinit_4(this, jp1, jp2, jp3, jp4); this }

FillAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        changed <- FALSE
        if (is.null(JR.send(this, "jm_getBasicColorP_0")) || JR.send(JR.send(this, "jm_getBasicColorP_0"), "jm_intValue_0") != JR.send(basicColor, "jm_intValue_0")) {
            changed <- TRUE
        }
        JR.sendSuper(FillAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
        if (changed) {
            JR.send(this, "jm_updateModifiers_0")
        }
}
JR.defineMethod(FillAnimation.jclass, "jm_setBasicColorP_1", FillAnimation.jvm_setBasicColorP_1)

FillAnimation.jvm_changeBasicColor_1 <- function(this, basicColor) {
        changed <- FALSE
        if (is.null(JR.send(this, "jm_getChangeBasicColor_0")) || JR.send(JR.send(this, "jm_getChangeBasicColor_0"), "jm_intValue_0") != JR.send(basicColor, "jm_intValue_0")) {
            changed <- TRUE
        }
        JR.sendSuper(FillAnimation.jclass, this, "jm_changeBasicColor_1", basicColor)
        if (changed) {
            JR.send(this, "jm_updateModifiers_0")
        }
}
JR.defineMethod(FillAnimation.jclass, "jm_changeBasicColor_1", FillAnimation.jvm_changeBasicColor_1)

FillAnimation.jvm_setAlpha_1 <- function(this, alpha) {
        changed <- FALSE
        if (!JR.same(this$alphaP, alpha)) {
            changed <- TRUE
        }
        JR.sendSuper(FillAnimation.jclass, this, "jm_setAlpha_1", alpha)
        if (changed) {
            JR.send(this, "jm_updateModifiers_0")
        }
}
JR.defineMethod(FillAnimation.jclass, "jm_setAlpha_1", FillAnimation.jvm_setAlpha_1)

FillAnimation.jvm_setScale_2 <- function(this, scaleX, scaleY) {
}
JR.defineMethod(FillAnimation.jclass, "jm_setScale_2", FillAnimation.jvm_setScale_2)

FillAnimation.jvm_setMaxScale_2 <- function(this, maxScaleX, maxScaleY) {
}
JR.defineMethod(FillAnimation.jclass, "jm_setMaxScale_2", FillAnimation.jvm_setMaxScale_2)

FillAnimation.jvm_updateModifiers_0 <- function(this) {
}
JR.defineMethod(FillAnimation.jclass, "jm_updateModifiers_0", FillAnimation.jvm_updateModifiers_0)

FillAnimation.jvm_paint_1 <- function(this, g) {
        JR.send(g, "jm_drawRGB_8", this$pixelBuffer, 0, this$width, 0, 0, this$width, this$height, TRUE)
}
JR.defineMethod(FillAnimation.jclass, "jm_paint_1", FillAnimation.jvm_paint_1)



