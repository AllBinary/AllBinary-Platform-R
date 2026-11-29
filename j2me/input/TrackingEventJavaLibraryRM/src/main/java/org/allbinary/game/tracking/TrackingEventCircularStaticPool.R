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
# package org.allbinary.game.tracking

TrackingEventCircularStaticPool.jclass <- JR.newClass("TrackingEventCircularStaticPool", function() JObject.jclass, function() list(),
    list(EVENT_POOL = NULL), FALSE)
TrackingEventCircularStaticPool.jcell_instance <- NULL
TrackingEventCircularStaticPool.jclinitDone <- FALSE
TrackingEventCircularStaticPool.jclinit <- function() {
    if (!TrackingEventCircularStaticPool.jclinitDone) {
        TrackingEventCircularStaticPool.jclinitDone <<- TRUE
        TrackingEventCircularStaticPool.jcell_instance <<- TrackingEventCircularStaticPool.jnew_0()
    }
    invisible(NULL)
}
TrackingEventCircularStaticPool.jstatic_instance <- function() { TrackingEventCircularStaticPool.jclinit(); TrackingEventCircularStaticPool.jcell_instance }
TrackingEventCircularStaticPool.jsetstatic_instance <- function(jvalue) { TrackingEventCircularStaticPool.jclinit(); TrackingEventCircularStaticPool.jcell_instance <<- jvalue; invisible(jvalue) }

TrackingEventCircularStaticPool.jfields <- function(this) {
    this$EVENT_POOL <- AllBinaryEventCircularPool.jnew_1(20)
    invisible(NULL)
}
TrackingEventCircularStaticPool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TrackingEventCircularStaticPool.jfields(this)
    invisible(this)
}
TrackingEventCircularStaticPool.jnew_0 <- function() { this <- JR.newObject(TrackingEventCircularStaticPool.jclass); TrackingEventCircularStaticPool.jinit_0(this); this }

TrackingEventCircularStaticPool.jm_getInstance_0 <- function() {
        return(TrackingEventCircularStaticPool.jstatic_instance())
}

TrackingEventCircularStaticPool.jvm_init_0 <- function(this) {
        JR.send(this$EVENT_POOL, "jm_initAllBinaryEventCircularPool_1", TrackingEventFactory.jnew_0())
}
JR.defineMethod(TrackingEventCircularStaticPool.jclass, "jm_init_0", TrackingEventCircularStaticPool.jvm_init_0)

TrackingEventCircularStaticPool.jvm_getNextInstance_1 <- function(this, layerInterface) {
        trackingEvent <- JR.send(this$EVENT_POOL, "jm_getNextInstance_0")
        JR.send(trackingEvent, "jm_setLayerInterfaceForCircularStaticPool_1", layerInterface)
        return(trackingEvent)
}
JR.defineMethod(TrackingEventCircularStaticPool.jclass, "jm_getNextInstance_1", TrackingEventCircularStaticPool.jvm_getNextInstance_1)



