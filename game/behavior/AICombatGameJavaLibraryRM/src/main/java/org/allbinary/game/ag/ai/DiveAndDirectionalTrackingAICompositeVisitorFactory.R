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
# package org.allbinary.game.ag.ai

DiveAndDirectionalTrackingAICompositeVisitorFactory.jclass <- JR.newClass("DiveAndDirectionalTrackingAICompositeVisitorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
DiveAndDirectionalTrackingAICompositeVisitorFactory.jclinitDone <- FALSE
DiveAndDirectionalTrackingAICompositeVisitorFactory.jclinit <- function() {
    if (!DiveAndDirectionalTrackingAICompositeVisitorFactory.jclinitDone) {
        DiveAndDirectionalTrackingAICompositeVisitorFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DiveAndDirectionalTrackingAICompositeVisitorFactory.jfields <- function(this) {
    invisible(NULL)
}
DiveAndDirectionalTrackingAICompositeVisitorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DiveAndDirectionalTrackingAICompositeVisitorFactory.jfields(this)
    invisible(this)
}
DiveAndDirectionalTrackingAICompositeVisitorFactory.jnew_0 <- function() { this <- JR.newObject(DiveAndDirectionalTrackingAICompositeVisitorFactory.jclass); DiveAndDirectionalTrackingAICompositeVisitorFactory.jinit_0(this); this }

DiveAndDirectionalTrackingAICompositeVisitorFactory.jvm_getInstance_1 <- function(this, diveBombAI) {
        return(Visitor.jm_getInstance_0())
}
JR.defineMethod(DiveAndDirectionalTrackingAICompositeVisitorFactory.jclass, "jm_getInstance_1", DiveAndDirectionalTrackingAICompositeVisitorFactory.jvm_getInstance_1)



