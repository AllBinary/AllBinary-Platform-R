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
# package org.allbinary.math

DistanceUtil.jclass <- JR.newClass("DistanceUtil", function() JObject.jclass, function() list(),
    list(mathUtil = NULL), FALSE)
DistanceUtil.jcell_instance <- NULL
DistanceUtil.jclinitDone <- FALSE
DistanceUtil.jclinit <- function() {
    if (!DistanceUtil.jclinitDone) {
        DistanceUtil.jclinitDone <<- TRUE
        DistanceUtil.jcell_instance <<- DistanceUtil.jnew_0()
    }
    invisible(NULL)
}
DistanceUtil.jstatic_instance <- function() { DistanceUtil.jclinit(); DistanceUtil.jcell_instance }
DistanceUtil.jsetstatic_instance <- function(jvalue) { DistanceUtil.jclinit(); DistanceUtil.jcell_instance <<- jvalue; invisible(jvalue) }

DistanceUtil.jfields <- function(this) {
    this$mathUtil <- MathUtil.jm_getInstance_0()
    invisible(NULL)
}
DistanceUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DistanceUtil.jfields(this)
    invisible(this)
}
DistanceUtil.jnew_0 <- function() { this <- JR.newObject(DistanceUtil.jclass); DistanceUtil.jinit_0(this); this }

DistanceUtil.jm_getInstance_0 <- function() {
        return(DistanceUtil.jstatic_instance())
}

DistanceUtil.jvm_getDistance_4 <- function(this, x1, y1, x2, y2) {
        dx <- JR.i32(x1 - x2)
        dy <- JR.i32(y1 - y2)
        return(JR.send(this$mathUtil, "jm_sqrt_1", JR.i32((JR.imul(dx, dx)) + (JR.imul(dy, dy)))))
}
JR.defineMethod(DistanceUtil.jclass, "jm_getDistance_4", DistanceUtil.jvm_getDistance_4)



