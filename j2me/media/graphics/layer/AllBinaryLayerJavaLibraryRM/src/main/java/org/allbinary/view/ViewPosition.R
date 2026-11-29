# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.view

ViewPosition.jclass <- JR.newClass("ViewPosition", function() ViewPositionBase.jclass, function() list(),
    list(allbinaryLayer = NULL), FALSE)
ViewPosition.jclinitDone <- FALSE
ViewPosition.jclinit <- function() {
    if (!ViewPosition.jclinitDone) {
        ViewPosition.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ViewPosition.jfields <- function(this) {
    this$allbinaryLayer <- AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()
    invisible(NULL)
}

ViewPosition.jinit_3 <- function(this, x, y, z) {
        ViewPositionBase.jinit_3(this, x, y, z)
        ViewPosition.jfields(this)
    invisible(this)
}
ViewPosition.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ViewPosition.jclass); ViewPosition.jinit_3(this, jp1, jp2, jp3); this }

ViewPosition.jm_getInstanceD_0 <- function() {
        return(ViewPosition.jnew_3(0, 0, 0))
}

ViewPosition.jvm_getX_0 <- function(this) {
        return(JR.send(this$allbinaryLayer, "jm_getXP_0"))
}
JR.defineMethod(ViewPosition.jclass, "jm_getX_0", ViewPosition.jvm_getX_0)

ViewPosition.jvm_getY_0 <- function(this) {
        return(JR.send(this$allbinaryLayer, "jm_getYP_0"))
}
JR.defineMethod(ViewPosition.jclass, "jm_getY_0", ViewPosition.jvm_getY_0)

ViewPosition.jvm_getZ_0 <- function(this) {
        return(JR.send(this$allbinaryLayer, "jm_getZP_0"))
}
JR.defineMethod(ViewPosition.jclass, "jm_getZ_0", ViewPosition.jvm_getZ_0)

ViewPosition.jvm_getX2_0 <- function(this) {
        return(JR.i32(JR.send(this, "jm_getX_0") + JR.send(this$allbinaryLayer, "jm_getWidth_0")))
}
JR.defineMethod(ViewPosition.jclass, "jm_getX2_0", ViewPosition.jvm_getX2_0)

ViewPosition.jvm_getY2_0 <- function(this) {
        return(JR.i32(JR.send(this, "jm_getY_0") + JR.send(this$allbinaryLayer, "jm_getHeight_0")))
}
JR.defineMethod(ViewPosition.jclass, "jm_getY2_0", ViewPosition.jvm_getY2_0)

ViewPosition.jvm_getZ2_0 <- function(this) {
        return(JR.i32((JR.i64(JR.send(this, "jm_getZ_0") + JR.send(this$allbinaryLayer, "jm_getDepth_0")))))
}
JR.defineMethod(ViewPosition.jclass, "jm_getZ2_0", ViewPosition.jvm_getZ2_0)

ViewPosition.jvm_setAllbinaryLayer_1 <- function(this, allbinaryLayer) {
        this$allbinaryLayer <- allbinaryLayer
}
JR.defineMethod(ViewPosition.jclass, "jm_setAllbinaryLayer_1", ViewPosition.jvm_setAllbinaryLayer_1)



