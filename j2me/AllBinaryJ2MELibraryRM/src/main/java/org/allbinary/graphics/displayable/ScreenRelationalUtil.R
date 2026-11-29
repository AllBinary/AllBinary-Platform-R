# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable

ScreenRelationalUtil.jclass <- JR.newClass("ScreenRelationalUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ScreenRelationalUtil.jcell_instance <- NULL
ScreenRelationalUtil.jclinitDone <- FALSE
ScreenRelationalUtil.jclinit <- function() {
    if (!ScreenRelationalUtil.jclinitDone) {
        ScreenRelationalUtil.jclinitDone <<- TRUE
        ScreenRelationalUtil.jcell_instance <<- ScreenRelationalUtil.jnew_0()
    }
    invisible(NULL)
}
ScreenRelationalUtil.jstatic_instance <- function() { ScreenRelationalUtil.jclinit(); ScreenRelationalUtil.jcell_instance }
ScreenRelationalUtil.jsetstatic_instance <- function(jvalue) { ScreenRelationalUtil.jclinit(); ScreenRelationalUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ScreenRelationalUtil.jfields <- function(this) {
    invisible(NULL)
}
ScreenRelationalUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScreenRelationalUtil.jfields(this)
    invisible(this)
}
ScreenRelationalUtil.jnew_0 <- function() { this <- JR.newObject(ScreenRelationalUtil.jclass); ScreenRelationalUtil.jinit_0(this); this }

ScreenRelationalUtil.jm_getInstance_0 <- function() {
        return(ScreenRelationalUtil.jstatic_instance())
}

ScreenRelationalUtil.jvm_getScaleImage_1 <- function(this, image) {
        return(JR.send(this, "jm_getScaleWH_2", JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0")))
}
JR.defineMethod(ScreenRelationalUtil.jclass, "jm_getScaleImage_1", ScreenRelationalUtil.jvm_getScaleImage_1)

ScreenRelationalUtil.jvm_getScaleWH_2 <- function(this, aWidth, aHeight) {
        return(JR.send(this, "jm_getScaleWHA_3", aWidth, aHeight, 20))
}
JR.defineMethod(ScreenRelationalUtil.jclass, "jm_getScaleWH_2", ScreenRelationalUtil.jvm_getScaleWH_2)

ScreenRelationalUtil.jvm_getScaleWHA_3 <- function(this, aWidth, aHeight, add) {
        displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
        last <- JR.send(displayInfoSingleton, "jm_getLast_0")
        width <- JR.aget(last, JR.get(displayInfoSingleton, "WIDTH"))
        height <- JR.aget(last, JR.get(displayInfoSingleton, "HEIGHT"))
        largestSize <- width
        if (largestSize < height) {
            largestSize <- height
        }
        scale <- (largestSize) / aWidth
        return(scale)
}
JR.defineMethod(ScreenRelationalUtil.jclass, "jm_getScaleWHA_3", ScreenRelationalUtil.jvm_getScaleWHA_3)

ScreenRelationalUtil.jvm_getScaledHeight_2 <- function(this, aWidth, aHeight) {
        return(JR.d2i((JR.send(this, "jm_getScaleWH_2", aWidth, aHeight) * aHeight)))
}
JR.defineMethod(ScreenRelationalUtil.jclass, "jm_getScaledHeight_2", ScreenRelationalUtil.jvm_getScaledHeight_2)

ScreenRelationalUtil.jvm_getScaledHeightAdd_3 <- function(this, aWidth, aHeight, add) {
        return(JR.d2i((JR.send(this, "jm_getScaleWHA_3", aWidth, aHeight, add) * aHeight)))
}
JR.defineMethod(ScreenRelationalUtil.jclass, "jm_getScaledHeightAdd_3", ScreenRelationalUtil.jvm_getScaledHeightAdd_3)



