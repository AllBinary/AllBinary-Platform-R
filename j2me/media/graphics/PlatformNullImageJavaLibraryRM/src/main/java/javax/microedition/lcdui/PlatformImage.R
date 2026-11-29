# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package javax.microedition.lcdui

#PlatformNullImageJavaLibrary
PlatformImage.jclass <- JR.newClass("PlatformImage", function() JObject.jclass, function() list(),
    list(), FALSE)
PlatformImage.jclinitDone <- FALSE
PlatformImage.jclinit <- function() {
    if (!PlatformImage.jclinitDone) {
        PlatformImage.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PlatformImage.jfields <- function(this) {
    invisible(NULL)
}
PlatformImage.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlatformImage.jfields(this)
    invisible(this)
}
PlatformImage.jnew_0 <- function() { this <- JR.newObject(PlatformImage.jclass); PlatformImage.jinit_0(this); this }

PlatformImage.jvm_getImage_1 <- function(this, graphicsSurface2) {
        return(NullImage.jstatic_NULL_IMAGE())
}
JR.defineMethod(PlatformImage.jclass, "jm_getImage_1", PlatformImage.jvm_getImage_1)

PlatformImage.jvm_getSurfaceWidth_2 <- function(this, graphicsSurface2, width) {
        return(width)
}
JR.defineMethod(PlatformImage.jclass, "jm_getSurfaceWidth_2", PlatformImage.jvm_getSurfaceWidth_2)

PlatformImage.jvm_getSurfaceHeight_2 <- function(this, graphicsSurface2, height) {
        return(height)
}
JR.defineMethod(PlatformImage.jclass, "jm_getSurfaceHeight_2", PlatformImage.jvm_getSurfaceHeight_2)

PlatformImage.jvm_getWidth_2 <- function(this, image, width) {
        return(width)
}
JR.defineMethod(PlatformImage.jclass, "jm_getWidth_2", PlatformImage.jvm_getWidth_2)

PlatformImage.jvm_getHeight_2 <- function(this, image, height) {
        return(height)
}
JR.defineMethod(PlatformImage.jclass, "jm_getHeight_2", PlatformImage.jvm_getHeight_2)

PlatformImage.jvm_getGraphics_4 <- function(this, graphicsSurface, width, height, image) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PlatformImage.jclass, "jm_getGraphics_4", PlatformImage.jvm_getGraphics_4)

PlatformImage.jvm_drawImage_6 <- function(this, image, x, y, anchor, g2, g) {
}
JR.defineMethod(PlatformImage.jclass, "jm_drawImage_6", PlatformImage.jvm_drawImage_6)

PlatformImage.jvm_drawRegion_10 <- function(this, image, x_src, y_src, width, height, transform, x_dst, y_dst, anchor, g) {
}
JR.defineMethod(PlatformImage.jclass, "jm_drawRegion_10", PlatformImage.jvm_drawRegion_10)

PlatformImage.jvm_getRGB_8 <- function(this, argb, offset, scanlength, x, y, width, height, image) {
}
JR.defineMethod(PlatformImage.jclass, "jm_getRGB_8", PlatformImage.jvm_getRGB_8)

PlatformImage.jvm_setRGB_8 <- function(this, argb, offset, scanlength, x, y, width, height, image) {
}
JR.defineMethod(PlatformImage.jclass, "jm_setRGB_8", PlatformImage.jvm_setRGB_8)

PlatformImage.jvm_getData_1 <- function(this, image) {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY"))
}
JR.defineMethod(PlatformImage.jclass, "jm_getData_1", PlatformImage.jvm_getData_1)



