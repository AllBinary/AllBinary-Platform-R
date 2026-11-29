#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.vector

VectorInfo.jclass <- JR.newClass("VectorInfo", function() JObject.jclass, function() list(),
    list(width = 0, height = 0, points = NULL, totalFrames = 0), FALSE)
VectorInfo.jclinitDone <- FALSE
VectorInfo.jclinit <- function() {
    if (!VectorInfo.jclinitDone) {
        VectorInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VectorInfo.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

VectorInfo.jinit_4 <- function(this, width, height, points, totalFrames) {
    JObject.jinit_0(this)
    VectorInfo.jfields(this)
        this$width <- width
        this$height <- height
        this$points <- points
        this$totalFrames <- totalFrames
    invisible(this)
}
VectorInfo.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(VectorInfo.jclass); VectorInfo.jinit_4(this, jp1, jp2, jp3, jp4); this }

VectorInfo.jvm_getWidth_0 <- function(this) {
        return(this$width)
}
JR.defineMethod(VectorInfo.jclass, "jm_getWidth_0", VectorInfo.jvm_getWidth_0)

VectorInfo.jvm_setWidth_1 <- function(this, width) {
        this$width <- width
}
JR.defineMethod(VectorInfo.jclass, "jm_setWidth_1", VectorInfo.jvm_setWidth_1)

VectorInfo.jvm_getHeight_0 <- function(this) {
        return(this$height)
}
JR.defineMethod(VectorInfo.jclass, "jm_getHeight_0", VectorInfo.jvm_getHeight_0)

VectorInfo.jvm_setHeight_1 <- function(this, height) {
        this$height <- height
}
JR.defineMethod(VectorInfo.jclass, "jm_setHeight_1", VectorInfo.jvm_setHeight_1)

VectorInfo.jvm_getPoints_0 <- function(this) {
        return(this$points)
}
JR.defineMethod(VectorInfo.jclass, "jm_getPoints_0", VectorInfo.jvm_getPoints_0)

VectorInfo.jvm_setPoints_1 <- function(this, points) {
        this$points <- points
}
JR.defineMethod(VectorInfo.jclass, "jm_setPoints_1", VectorInfo.jvm_setPoints_1)

VectorInfo.jvm_getTotalFrames_0 <- function(this) {
        return(this$totalFrames)
}
JR.defineMethod(VectorInfo.jclass, "jm_getTotalFrames_0", VectorInfo.jvm_getTotalFrames_0)

VectorInfo.jvm_setTotalFrames_1 <- function(this, totalFrames) {
        this$totalFrames <- totalFrames
}
JR.defineMethod(VectorInfo.jclass, "jm_setTotalFrames_1", VectorInfo.jvm_setTotalFrames_1)



