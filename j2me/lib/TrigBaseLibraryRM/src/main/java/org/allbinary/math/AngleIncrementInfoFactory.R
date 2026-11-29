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

AngleIncrementInfoFactory.jclass <- JR.newClass("AngleIncrementInfoFactory", function() JObject.jclass, function() list(),
    list(angleIncrementInfo = NULL), FALSE)
AngleIncrementInfoFactory.jcell_instance <- NULL
AngleIncrementInfoFactory.jclinitDone <- FALSE
AngleIncrementInfoFactory.jclinit <- function() {
    if (!AngleIncrementInfoFactory.jclinitDone) {
        AngleIncrementInfoFactory.jclinitDone <<- TRUE
        AngleIncrementInfoFactory.jcell_instance <<- AngleIncrementInfoFactory.jnew_0()
    }
    invisible(NULL)
}
AngleIncrementInfoFactory.jstatic_instance <- function() { AngleIncrementInfoFactory.jclinit(); AngleIncrementInfoFactory.jcell_instance }
AngleIncrementInfoFactory.jsetstatic_instance <- function(jvalue) { AngleIncrementInfoFactory.jclinit(); AngleIncrementInfoFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AngleIncrementInfoFactory.jfields <- function(this) {
    this$angleIncrementInfo <- JR.newArray(NULL, JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"))
    invisible(NULL)
}
AngleIncrementInfoFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AngleIncrementInfoFactory.jfields(this)
    invisible(this)
}
AngleIncrementInfoFactory.jnew_0 <- function() { this <- JR.newObject(AngleIncrementInfoFactory.jclass); AngleIncrementInfoFactory.jinit_0(this); this }

AngleIncrementInfoFactory.jm_getInstance_0 <- function() {
        return(AngleIncrementInfoFactory.jstatic_instance())
}

AngleIncrementInfoFactory.jvm_getAt_1 <- function(this, angleIncrement) {
        halfAngleIncrement <- (JR.shr(angleIncrement, 1))
        angleIncrementInfo <- NULL
        angleIncrementInfoCanBeNull <- JR.aget(this$angleIncrementInfo, halfAngleIncrement)
        if (is.null(angleIncrementInfoCanBeNull)) {
            angleIncrementInfo <- AngleIncrementInfo.jnew_1(angleIncrement)
            JR.aset(this$angleIncrementInfo, halfAngleIncrement, angleIncrementInfo)
            return(angleIncrementInfo)
        } else {
            angleIncrementInfo <- angleIncrementInfoCanBeNull
        }
        return(angleIncrementInfo)
}
JR.defineMethod(AngleIncrementInfoFactory.jclass, "jm_getAt_1", AngleIncrementInfoFactory.jvm_getAt_1)



