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
# package org.allbinary.game.ag.ai.scroller

TimedFireAI.jclass <- JR.newClass("TimedFireAI", function() BasicAI.jclass, function() list(),
    list(maxFireDelayTimeHelper = NULL, delay = 0), FALSE)
TimedFireAI.jcell_TIME <- NULL
TimedFireAI.jclinitDone <- FALSE
TimedFireAI.jclinit <- function() {
    if (!TimedFireAI.jclinitDone) {
        TimedFireAI.jclinitDone <<- TRUE
        TimedFireAI.jcell_TIME <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 1)
    }
    invisible(NULL)
}
TimedFireAI.jstatic_TIME <- function() { TimedFireAI.jclinit(); TimedFireAI.jcell_TIME }
TimedFireAI.jsetstatic_TIME <- function(jvalue) { TimedFireAI.jclinit(); TimedFireAI.jcell_TIME <<- jvalue; invisible(jvalue) }

TimedFireAI.jfields <- function(this) {
    this$maxFireDelayTimeHelper <- TimeDelayHelper.jnew_1(0)
    invisible(NULL)
    invisible(NULL)
}

TimedFireAI.jinit_3 <- function(this, delay, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        TimedFireAI.jfields(this)
        this$delay <- delay
    invisible(this)
}
TimedFireAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TimedFireAI.jclass); TimedFireAI.jinit_3(this, jp1, jp2, jp3); this }

TimedFireAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        timeFiredInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        if (JR.send(this$maxFireDelayTimeHelper, "jm_isTime_1", JR.get(GameTickTimeDelayHelperFactory.jm_getInstance_0(), "startTime")) && JR.i64(JR.send(timeFiredInterface, "jm_getLastFireTime_0") + JR.get(this$maxFireDelayTimeHelper, "delay")) < JR.send(this$maxFireDelayTimeHelper, "jm_getStartTime_0")) {
            JR.sendSuper(TimedFireAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_NUM1())
            JR.set(this$maxFireDelayTimeHelper, "delay", this$delay)
        }
}
JR.defineMethod(TimedFireAI.jclass, "jm_processAI_1", TimedFireAI.jvm_processAI_1)



