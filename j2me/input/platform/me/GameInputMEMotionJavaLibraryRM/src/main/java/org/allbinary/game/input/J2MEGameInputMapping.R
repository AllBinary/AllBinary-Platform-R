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

J2MEGameInputMapping.jclass <- JR.newClass("J2MEGameInputMapping", function() PersistentInputMapping.jclass, function() list(),
    list(), FALSE)
J2MEGameInputMapping.jclinitDone <- FALSE
J2MEGameInputMapping.jclinit <- function() {
    if (!J2MEGameInputMapping.jclinitDone) {
        J2MEGameInputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

J2MEGameInputMapping.jfields <- function(this) {
    invisible(NULL)
}

J2MEGameInputMapping.jinit_0 <- function(this) {
        PersistentInputMapping.jinit_1(this, JR.get(GamePersistanceStrings.jm_getInstance_0(), "SAVED_INPUT_CONFIGURATION_RECORD_ID"))
        J2MEGameInputMapping.jfields(this)
    invisible(this)
}
J2MEGameInputMapping.jnew_0 <- function() { this <- JR.newObject(J2MEGameInputMapping.jclass); J2MEGameInputMapping.jinit_0(this); this }

J2MEGameInputMapping.jvm_init_1 <- function(this, abeClientInformation) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "INIT"))
        JR.send(J2MEKeyFactory.jm_getInstance_0(), "jm_init_0")
        JR.sendSuper(J2MEGameInputMapping.jclass, this, "jm_init_1", abeClientInformation)
        if (JR.send(this, "jm_getTotalMapped_0") == 0 || JR.send(this, "jm_isDefaultNew_0")) {
            JR.send(JR.send(this, "jm_getInputMapping_0"), "jm_addMapping_1", JR.send(this, "jm_getDefault_0"))
            JR.send(this, "jm_save_1", abeClientInformation)
        }
}
JR.defineMethod(J2MEGameInputMapping.jclass, "jm_init_1", J2MEGameInputMapping.jvm_init_1)

J2MEGameInputMapping.jvm_isDelete_1 <- function(this, input) {
        if (JR.same(input, JR.get(GameKeyFactory.jm_getInstance_0(), "GAME_D"))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(J2MEGameInputMapping.jclass, "jm_isDelete_1", J2MEGameInputMapping.jvm_isDelete_1)

J2MEGameInputMapping.jvm_isSystemInput_1 <- function(this, input) {
        return(FALSE)
}
JR.defineMethod(J2MEGameInputMapping.jclass, "jm_isSystemInput_1", J2MEGameInputMapping.jvm_isSystemInput_1)



