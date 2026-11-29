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
# package org.allbinary.graphics.j2me.workarea.tools

PointsUtil.jclass <- JR.newClass("PointsUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
PointsUtil.jcell_instance <- NULL
PointsUtil.jclinitDone <- FALSE
PointsUtil.jclinit <- function() {
    if (!PointsUtil.jclinitDone) {
        PointsUtil.jclinitDone <<- TRUE
        PointsUtil.jcell_instance <<- PointsUtil.jnew_0()
    }
    invisible(NULL)
}
PointsUtil.jstatic_instance <- function() { PointsUtil.jclinit(); PointsUtil.jcell_instance }
PointsUtil.jsetstatic_instance <- function(jvalue) { PointsUtil.jclinit(); PointsUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PointsUtil.jfields <- function(this) {
    invisible(NULL)
}
PointsUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PointsUtil.jfields(this)
    invisible(this)
}
PointsUtil.jnew_0 <- function() { this <- JR.newObject(PointsUtil.jclass); PointsUtil.jinit_0(this); this }

PointsUtil.jm_getInstance_0 <- function() {
        return(PointsUtil.jstatic_instance())
}

PointsUtil.jvm_doTransforms_3 <- function(this, pointVector, angle, fulcrumPoint) {
        return(JR.send(VectorRotationGenerator.jm_getInstance_0(), "jm_getListAtAngle_4", JR.send(fulcrumPoint, "jm_getX_0"), JR.send(fulcrumPoint, "jm_getY_0"), pointVector, JR.send(AngleFactory.jm_getInstance_0(), "jm_getAt_1", JR.send(angle, "jm_intValue_0"))))
}
JR.defineMethod(PointsUtil.jclass, "jm_doTransforms_3", PointsUtil.jvm_doTransforms_3)



