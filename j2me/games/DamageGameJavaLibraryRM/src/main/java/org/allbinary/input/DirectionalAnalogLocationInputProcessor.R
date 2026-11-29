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
# package org.allbinary.input

DirectionalAnalogLocationInputProcessor.jclass <- JR.newClass("DirectionalAnalogLocationInputProcessor", function() AnalogLocationInputProcessor.jclass, function() list(GameKeyEventSourceInterface.jclass),
    list(logUtil = NULL, inputProcessorArray = NULL, gameKeyFactory = NULL, leftGameKeyEvent = NULL, rightGameKeyEvent = NULL, upGameKeyEvent = NULL, downGameKeyEvent = NULL, leftTriggerGameKeyEvent = NULL, rightTriggerGameKeyEvent = NULL), FALSE)
DirectionalAnalogLocationInputProcessor.jclinitDone <- FALSE
DirectionalAnalogLocationInputProcessor.jclinit <- function() {
    if (!DirectionalAnalogLocationInputProcessor.jclinitDone) {
        DirectionalAnalogLocationInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DirectionalAnalogLocationInputProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$gameKeyFactory <- GameKeyFactory.jm_getInstance_0()
    this$leftGameKeyEvent <- GameKeyEvent.jstatic_NONE()
    this$rightGameKeyEvent <- GameKeyEvent.jstatic_NONE()
    this$upGameKeyEvent <- GameKeyEvent.jstatic_NONE()
    this$downGameKeyEvent <- GameKeyEvent.jstatic_NONE()
    this$leftTriggerGameKeyEvent <- GameKeyEvent.jstatic_NONE()
    this$rightTriggerGameKeyEvent <- GameKeyEvent.jstatic_NONE()
    invisible(NULL)
}

DirectionalAnalogLocationInputProcessor.jinit_1 <- function(this, inputProcessorArray) {
    AnalogLocationInputProcessor.jinit_0(this)
    DirectionalAnalogLocationInputProcessor.jfields(this)
        this$inputProcessorArray <- inputProcessorArray
        jcaught1 <- tryCatch({
            this$leftGameKeyEvent <- JR.send(GameKeyEventFactory.jm_getInstance_0(), "jm_getInstanceForInput_2", this, JR.get(this$gameKeyFactory, "LEFT"))
            this$rightGameKeyEvent <- JR.send(GameKeyEventFactory.jm_getInstance_0(), "jm_getInstanceForInput_2", this, JR.get(this$gameKeyFactory, "RIGHT"))
            this$upGameKeyEvent <- JR.send(GameKeyEventFactory.jm_getInstance_0(), "jm_getInstanceForInput_2", this, JR.get(this$gameKeyFactory, "UP"))
            this$downGameKeyEvent <- JR.send(GameKeyEventFactory.jm_getInstance_0(), "jm_getInstanceForInput_2", this, JR.get(this$gameKeyFactory, "DOWN"))
            this$leftTriggerGameKeyEvent <- JR.send(GameKeyEventFactory.jm_getInstance_0(), "jm_getInstanceForInput_2", this, JR.get(this$gameKeyFactory, "KEY_NUM0"))
            this$rightTriggerGameKeyEvent <- JR.send(GameKeyEventFactory.jm_getInstance_0(), "jm_getInstanceForInput_2", this, JR.get(this$gameKeyFactory, "KEY_NUM5"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
DirectionalAnalogLocationInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(DirectionalAnalogLocationInputProcessor.jclass); DirectionalAnalogLocationInputProcessor.jinit_1(this, jp1); this }

DirectionalAnalogLocationInputProcessor.jvm_process_2 <- function(this, allbinaryLayerManager, analogLocationInput) {
        jcaught1 <- tryCatch({
            customGPoint <- NULL
            customGPoint <- JR.send(analogLocationInput, "jm_getCustomGPoint_0")
            x <- JR.send(customGPoint, "jm_getX_0")
            y <- JR.send(customGPoint, "jm_getY_0")
            leftTrigger <- JR.send(analogLocationInput, "jm_getLeftTrigger_0")
            rightTrigger <- JR.send(analogLocationInput, "jm_getRightTrigger_0")
            if (x < 0) {
                JR.send(JR.aget(this$inputProcessorArray, JR.send(this$leftGameKeyEvent, "jm_getKey_0")), "jm_processAnalog_3", allbinaryLayerManager, this$leftGameKeyEvent, x)
            } else if (x > 0) {
                JR.send(JR.aget(this$inputProcessorArray, JR.send(this$rightGameKeyEvent, "jm_getKey_0")), "jm_processAnalog_3", allbinaryLayerManager, this$rightGameKeyEvent, x)
            }
            if (y < 0) {
                JR.send(JR.aget(this$inputProcessorArray, JR.send(this$downGameKeyEvent, "jm_getKey_0")), "jm_processAnalog_3", allbinaryLayerManager, this$downGameKeyEvent, y)
            } else if (y > 0) {
                JR.send(JR.aget(this$inputProcessorArray, JR.send(this$upGameKeyEvent, "jm_getKey_0")), "jm_processAnalog_3", allbinaryLayerManager, this$upGameKeyEvent, y)
            }
            if (leftTrigger > 0) {
                JR.send(JR.aget(this$inputProcessorArray, JR.send(this$leftTriggerGameKeyEvent, "jm_getKey_0")), "jm_processAnalog_3", allbinaryLayerManager, this$leftTriggerGameKeyEvent, leftTrigger)
            }
            if (rightTrigger > 0) {
                JR.send(JR.aget(this$inputProcessorArray, JR.send(this$rightTriggerGameKeyEvent, "jm_getKey_0")), "jm_processAnalog_3", allbinaryLayerManager, this$rightTriggerGameKeyEvent, rightTrigger)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", "Unable to process analog input", this, JR.get(commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DirectionalAnalogLocationInputProcessor.jclass, "jm_process_2", DirectionalAnalogLocationInputProcessor.jvm_process_2)

DirectionalAnalogLocationInputProcessor.jvm_getSourceId_0 <- function(this) {
        return(0)
}
JR.defineMethod(DirectionalAnalogLocationInputProcessor.jclass, "jm_getSourceId_0", DirectionalAnalogLocationInputProcessor.jvm_getSourceId_0)



