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
# package org.allbinary.graphics

Line.jclass <- JR.newClass("Line", function() JObject.jclass, function() list(),
    list(p1 = NULL, p2 = NULL, deltaX = 0, deltaY = 0), FALSE)
Line.jclinitDone <- FALSE
Line.jclinit <- function() {
    if (!Line.jclinitDone) {
        Line.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Line.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Line.jinit_2 <- function(this, p1, p2) {
    JObject.jinit_0(this)
    Line.jfields(this)
        this$p1 <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
        this$p2 <- this$p1
        JR.send(this, "jm_setP1_1", p1)
        JR.send(this, "jm_setP2_1", p2)
    invisible(this)
}
Line.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(Line.jclass); Line.jinit_2(this, jp1, jp2); this }

Line.jvm_getGradient_0 <- function(this) {
        return(JR.send(this, "jm_getDeltaY_0") / JR.send(this, "jm_getDeltaX_0"))
}
JR.defineMethod(Line.jclass, "jm_getGradient_0", Line.jvm_getGradient_0)

Line.jvm_update_0 <- function(this) {
        this$deltaX <- JR.send(JR.send(this, "jm_getP1_0"), "jm_getX_0") - JR.send(JR.send(this, "jm_getP2_0"), "jm_getX_0")
        this$deltaY <- JR.send(JR.send(this, "jm_getP1_0"), "jm_getY_0") - JR.send(JR.send(this, "jm_getP2_0"), "jm_getY_0")
}
JR.defineMethod(Line.jclass, "jm_update_0", Line.jvm_update_0)

Line.jvm_getDeltaX_0 <- function(this) {
        return(this$deltaX)
}
JR.defineMethod(Line.jclass, "jm_getDeltaX_0", Line.jvm_getDeltaX_0)

Line.jvm_getDeltaY_0 <- function(this) {
        return(this$deltaY)
}
JR.defineMethod(Line.jclass, "jm_getDeltaY_0", Line.jvm_getDeltaY_0)

Line.jvm_getP1_0 <- function(this) {
        return(this$p1)
}
JR.defineMethod(Line.jclass, "jm_getP1_0", Line.jvm_getP1_0)

Line.jvm_getP2_0 <- function(this) {
        return(this$p2)
}
JR.defineMethod(Line.jclass, "jm_getP2_0", Line.jvm_getP2_0)

Line.jvm_setP1_1 <- function(this, p1) {
        this$p1 <- p1
        JR.send(this, "jm_update_0")
}
JR.defineMethod(Line.jclass, "jm_setP1_1", Line.jvm_setP1_1)

Line.jvm_setP2_1 <- function(this, p2) {
        this$p2 <- p2
        JR.send(this, "jm_update_0")
}
JR.defineMethod(Line.jclass, "jm_setP2_1", Line.jvm_setP2_1)



