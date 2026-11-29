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

KeyPressesAI.jclass <- JR.newClass("KeyPressesAI", function() BasicAI.jclass, function() list(),
    list(on = FALSE, keys = NULL), FALSE)
KeyPressesAI.jclinitDone <- FALSE
KeyPressesAI.jclinit <- function() {
    if (!KeyPressesAI.jclinitDone) {
        KeyPressesAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyPressesAI.jfields <- function(this) {
    this$on <- TRUE
    invisible(NULL)
    invisible(NULL)
}

KeyPressesAI.jinit_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        KeyPressesAI.jfields(this)
        this$keys <- JR.newArray(NULL, JR.send(hashtable, "jm_size_0"))
        objectArray <- JR.send(HashtableUtil.jm_getInstance_0(), "jm_getKeysAsArray_1", hashtable)
        size <- JR.alength(objectArray)
        {
            index <- 0
            while (index < size) {
            JR.aset(this$keys, index, JR.send(hashtable, "jm_get_1", JR.aget(objectArray, index)))
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
KeyPressesAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(KeyPressesAI.jclass); KeyPressesAI.jinit_3(this, jp1, jp2, jp3); this }

KeyPressesAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        if (this$on) {
            {
                index <- 0
                while (index < JR.alength(this$keys)) {
                JR.sendSuper(KeyPressesAI.jclass, this, "jm_processKeyAI_1", JR.send(JR.aget(this$keys, index), "jm_intValue_0"))
                    index <- JR.i32(index + 1)
                }
            }
        }
}
JR.defineMethod(KeyPressesAI.jclass, "jm_processAI_1", KeyPressesAI.jvm_processAI_1)

KeyPressesAI.jvm_toggle_0 <- function(this) {
        if (JR.send(this, "jm_isOn_0")) {
            JR.send(this, "jm_setOn_1", FALSE)
        } else {
            JR.send(this, "jm_setOn_1", TRUE)
        }
}
JR.defineMethod(KeyPressesAI.jclass, "jm_toggle_0", KeyPressesAI.jvm_toggle_0)

KeyPressesAI.jvm_disable_0 <- function(this) {
        JR.send(this, "jm_setOn_1", FALSE)
}
JR.defineMethod(KeyPressesAI.jclass, "jm_disable_0", KeyPressesAI.jvm_disable_0)

KeyPressesAI.jvm_enable_0 <- function(this) {
        JR.send(this, "jm_setOn_1", TRUE)
}
JR.defineMethod(KeyPressesAI.jclass, "jm_enable_0", KeyPressesAI.jvm_enable_0)

KeyPressesAI.jvm_setOn_1 <- function(this, on) {
        this$on <- on
}
JR.defineMethod(KeyPressesAI.jclass, "jm_setOn_1", KeyPressesAI.jvm_setOn_1)

KeyPressesAI.jvm_isOn_0 <- function(this) {
        return(this$on)
}
JR.defineMethod(KeyPressesAI.jclass, "jm_isOn_0", KeyPressesAI.jvm_isOn_0)



