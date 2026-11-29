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
# package org.allbinary.game.input

PCGameInputMapping.jclass <- JR.newClass("PCGameInputMapping", function() PersistentInputMapping.jclass, function() list(),
    list(), FALSE)
PCGameInputMapping.jclinitDone <- FALSE
PCGameInputMapping.jclinit <- function() {
    if (!PCGameInputMapping.jclinitDone) {
        PCGameInputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PCGameInputMapping.jfields <- function(this) {
    invisible(NULL)
}

PCGameInputMapping.jinit_0 <- function(this) {
        PersistentInputMapping.jinit_1(this, JR.get(GamePersistanceStrings.jm_getInstance_0(), "SAVED_INPUT_CONFIGURATION_RECORD_ID"))
        PCGameInputMapping.jfields(this)
    invisible(this)
}
PCGameInputMapping.jnew_0 <- function() { this <- JR.newObject(PCGameInputMapping.jclass); PCGameInputMapping.jinit_0(this); this }

PCGameInputMapping.jvm_init_1 <- function(this, abeClientInformation) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "INIT"))
        PCKeyFactory.jm_getInstance_0()
        TouchMotionGestureFactory.jm_getInstance_0()
        TrackballMotionGestureFactory.jm_getInstance_0()
        BasicTouchInputFactory.jm_getInstance_0()
        JR.sendSuper(PCGameInputMapping.jclass, this, "jm_init_1", abeClientInformation)
        if (JR.send(this, "jm_getTotalMapped_0") == 0 || JR.send(this, "jm_isDefaultNew_0")) {
            JR.send(JR.send(this, "jm_getInputMapping_0"), "jm_addMapping_1", JR.send(this, "jm_getDefault_0"))
            JR.send(this, "jm_save_1", abeClientInformation)
        }
}
JR.defineMethod(PCGameInputMapping.jclass, "jm_init_1", PCGameInputMapping.jvm_init_1)

PCGameInputMapping.jvm_isDelete_1 <- function(this, input) {
        if (JR.same(input, JR.get(PCKeyFactory.jm_getInstance_0(), "DEL"))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(PCGameInputMapping.jclass, "jm_isDelete_1", PCGameInputMapping.jvm_isDelete_1)

PCGameInputMapping.jvm_isSystemInput_1 <- function(this, input) {
        return(FALSE)
}
JR.defineMethod(PCGameInputMapping.jclass, "jm_isSystemInput_1", PCGameInputMapping.jvm_isSystemInput_1)



