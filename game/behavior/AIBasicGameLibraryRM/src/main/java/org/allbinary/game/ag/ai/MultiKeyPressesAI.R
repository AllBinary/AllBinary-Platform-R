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

MultiKeyPressesAI.jclass <- JR.newClass("MultiKeyPressesAI", function() KeyPressesAI.jclass, function() list(),
    list(toggleTimeHelper = NULL, gameTickTimeDelayHelper = NULL), FALSE)
MultiKeyPressesAI.jclinitDone <- FALSE
MultiKeyPressesAI.jclinit <- function() {
    if (!MultiKeyPressesAI.jclinitDone) {
        MultiKeyPressesAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultiKeyPressesAI.jfields <- function(this) {
    this$toggleTimeHelper <- TimeDelayHelper.jnew_1(600)
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    invisible(NULL)
}

MultiKeyPressesAI.jinit_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        KeyPressesAI.jinit_3(this, hashtable, ownerLayerInterface, gameInput)
        MultiKeyPressesAI.jfields(this)
        JR.send(this, "jm_update_0")
    invisible(this)
}
MultiKeyPressesAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(MultiKeyPressesAI.jclass); MultiKeyPressesAI.jinit_3(this, jp1, jp2, jp3); this }

MultiKeyPressesAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
}
JR.defineMethod(MultiKeyPressesAI.jclass, "jm_processAI_1", MultiKeyPressesAI.jvm_processAI_1)

MultiKeyPressesAI.jvm_update_0 <- function(this) {
        gameInput <- JR.send(this, "jm_getGameInput_0")
        keys <- this$keys
        size <- JR.alength(keys)
        if (JR.send(this, "jm_isOn_0")) {
            {
                index <- 0
                while (index < size) {
                key <- JR.send(JR.aget(keys, index), "jm_intValue_0")
                if (key != JR.i32(-1)) {
                    JR.send(gameInput, "jm_add_1", JR.send(this$gameKeyEventFactory, "jm_getInstanceForKey_2", this, key))
                }
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            {
                index <- 0
                while (index < size) {
                key <- JR.send(JR.aget(keys, index), "jm_intValue_0")
                if (key != JR.i32(-1)) {
                    JR.send(gameInput, "jm_addForRemoval_1", JR.send(this$gameKeyEventFactory, "jm_getInstanceForKey_2", this, key))
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
}
JR.defineMethod(MultiKeyPressesAI.jclass, "jm_update_0", MultiKeyPressesAI.jvm_update_0)

MultiKeyPressesAI.jvm_toggle_0 <- function(this) {
        if (JR.send(this$toggleTimeHelper, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))) {
            JR.sendSuper(MultiKeyPressesAI.jclass, this, "jm_toggle_0")
            JR.send(this, "jm_update_0")
        }
}
JR.defineMethod(MultiKeyPressesAI.jclass, "jm_toggle_0", MultiKeyPressesAI.jvm_toggle_0)

MultiKeyPressesAI.jvm_disable_0 <- function(this) {
        if (JR.send(this$toggleTimeHelper, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))) {
            JR.sendSuper(MultiKeyPressesAI.jclass, this, "jm_disable_0")
            JR.send(this, "jm_update_0")
        }
}
JR.defineMethod(MultiKeyPressesAI.jclass, "jm_disable_0", MultiKeyPressesAI.jvm_disable_0)

MultiKeyPressesAI.jvm_enable_0 <- function(this) {
        if (JR.send(this$toggleTimeHelper, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))) {
            JR.sendSuper(MultiKeyPressesAI.jclass, this, "jm_enable_0")
            JR.send(this, "jm_update_0")
        }
}
JR.defineMethod(MultiKeyPressesAI.jclass, "jm_enable_0", MultiKeyPressesAI.jvm_enable_0)



