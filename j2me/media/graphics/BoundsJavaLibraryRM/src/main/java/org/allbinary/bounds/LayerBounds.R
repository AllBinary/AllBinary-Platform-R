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
# package org.allbinary.bounds

LayerBounds.jclass <- JR.newClass("LayerBounds", function() JObject.jclass, function() list(BoundsChangeEventListener.jclass),
    list(logUtil = NULL, rectangle = NULL), FALSE)
LayerBounds.jclinitDone <- FALSE
LayerBounds.jclinit <- function() {
    if (!LayerBounds.jclinitDone) {
        LayerBounds.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LayerBounds.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

LayerBounds.jinit_1 <- function(this, rectangle) {
    JObject.jinit_0(this)
    LayerBounds.jfields(this)
        this$rectangle <- rectangle
    invisible(this)
}
LayerBounds.jnew_1 <- function(jp1) { this <- JR.newObject(LayerBounds.jclass); LayerBounds.jinit_1(this, jp1); this }

LayerBounds.jvm_getRectangleP_0 <- function(this) {
        return(this$rectangle)
}
JR.defineMethod(LayerBounds.jclass, "jm_getRectangleP_0", LayerBounds.jvm_getRectangleP_0)

LayerBounds.jvm_visit_1 <- function(this, boundsVisitorInterface) {
}
JR.defineMethod(LayerBounds.jclass, "jm_visit_1", LayerBounds.jvm_visit_1)

LayerBounds.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(LayerBounds.jclass, "jm_onEvent_1", LayerBounds.jvm_onEvent_1)

LayerBounds.jvm_onBoundsChangeEvent_1 <- function(this, boundsChangeEvent) {
        this$rectangle <- JR.send(boundsChangeEvent, "jm_getRectangle_0")
}
JR.defineMethod(LayerBounds.jclass, "jm_onBoundsChangeEvent_1", LayerBounds.jvm_onBoundsChangeEvent_1)



