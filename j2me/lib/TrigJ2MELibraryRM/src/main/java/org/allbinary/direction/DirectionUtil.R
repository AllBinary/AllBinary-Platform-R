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
# package org.allbinary.direction

DirectionUtil.jclass <- JR.newClass("DirectionUtil", function() JObject.jclass, function() list(),
    list(directionArray = NULL, directionArray2 = NULL), FALSE)
DirectionUtil.jcell_instance <- NULL
DirectionUtil.jclinitDone <- FALSE
DirectionUtil.jclinit <- function() {
    if (!DirectionUtil.jclinitDone) {
        DirectionUtil.jclinitDone <<- TRUE
        DirectionUtil.jcell_instance <<- DirectionUtil.jnew_0()
    }
    invisible(NULL)
}
DirectionUtil.jstatic_instance <- function() { DirectionUtil.jclinit(); DirectionUtil.jcell_instance }
DirectionUtil.jsetstatic_instance <- function(jvalue) { DirectionUtil.jclinit(); DirectionUtil.jcell_instance <<- jvalue; invisible(jvalue) }

DirectionUtil.jfields <- function(this) {
    this$directionArray <- JR.newArray(NULL, 10)
    this$directionArray2 <- JR.newArray(NULL, 10)
    invisible(NULL)
}

DirectionUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DirectionUtil.jfields(this)
        angleFactory <- AngleFactory.jm_getInstance_0()
        directionFactory <- DirectionFactory.jm_getInstance_0()
        JR.aset(this$directionArray, JR.send(JR.get(directionFactory, "LEFT"), "jm_getValue_0"), JR.get(angleFactory, "LEFT"))
        JR.aset(this$directionArray, JR.send(JR.get(directionFactory, "RIGHT"), "jm_getValue_0"), JR.get(angleFactory, "RIGHT"))
        JR.aset(this$directionArray, JR.send(JR.get(directionFactory, "UP"), "jm_getValue_0"), JR.get(angleFactory, "UP"))
        JR.aset(this$directionArray, JR.send(JR.get(directionFactory, "DOWN"), "jm_getValue_0"), JR.get(angleFactory, "DOWN"))
        JR.aset(this$directionArray2, JR.send(JR.get(directionFactory, "LEFT"), "jm_getValue_0"), JR.get(angleFactory, "LEFT"))
        JR.aset(this$directionArray2, JR.send(JR.get(directionFactory, "RIGHT"), "jm_getValue_0"), JR.get(angleFactory, "RIGHT"))
        JR.aset(this$directionArray2, JR.send(JR.get(directionFactory, "UP"), "jm_getValue_0"), JR.get(angleFactory, "UP"))
        JR.aset(this$directionArray2, JR.send(JR.get(directionFactory, "DOWN"), "jm_getValue_0"), JR.get(angleFactory, "DOWN"))
    invisible(this)
}
DirectionUtil.jnew_0 <- function() { this <- JR.newObject(DirectionUtil.jclass); DirectionUtil.jinit_0(this); this }

DirectionUtil.jm_getInstance_0 <- function() {
        return(DirectionUtil.jstatic_instance())
}

DirectionUtil.jvm_getAngle_1 <- function(this, direction) {
        return(JR.aget(this$directionArray2, JR.send(direction, "jm_getValue_0")))
}
JR.defineMethod(DirectionUtil.jclass, "jm_getAngle_1", DirectionUtil.jvm_getAngle_1)

DirectionUtil.jvm_getFrameAngle_1 <- function(this, direction) {
        return(JR.aget(this$directionArray, JR.send(direction, "jm_getValue_0")))
}
JR.defineMethod(DirectionUtil.jclass, "jm_getFrameAngle_1", DirectionUtil.jvm_getFrameAngle_1)



