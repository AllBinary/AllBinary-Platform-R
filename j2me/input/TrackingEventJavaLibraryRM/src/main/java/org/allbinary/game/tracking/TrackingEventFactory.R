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

TrackingEventFactory.jclass <- JR.newClass("TrackingEventFactory", function() JObject.jclass, function() list(AllBinaryEventObjectFactoryInterface.jclass),
    list(), FALSE)
TrackingEventFactory.jclinitDone <- FALSE
TrackingEventFactory.jclinit <- function() {
    if (!TrackingEventFactory.jclinitDone) {
        TrackingEventFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TrackingEventFactory.jfields <- function(this) {
    invisible(NULL)
}

TrackingEventFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TrackingEventFactory.jfields(this)
    invisible(this)
}
TrackingEventFactory.jnew_0 <- function() { this <- JR.newObject(TrackingEventFactory.jclass); TrackingEventFactory.jinit_0(this); this }

TrackingEventFactory.jvm_getInstance_0 <- function(this) {
        return(TrackingEvent.jnew_1(TrackingEventHandler.jm_getInstance_0()))
}
JR.defineMethod(TrackingEventFactory.jclass, "jm_getInstance_0", TrackingEventFactory.jvm_getInstance_0)



