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
# package org.allbinary.media

AllBinaryVibration.jclass <- JR.newClass("AllBinaryVibration", function() AllBinaryVibrationME.jclass, function() list(),
    list(vibrator = NULL), FALSE)
AllBinaryVibration.jcell_VIBRATION <- NULL
AllBinaryVibration.jclinitDone <- FALSE
AllBinaryVibration.jclinit <- function() {
    if (!AllBinaryVibration.jclinitDone) {
        AllBinaryVibration.jclinitDone <<- TRUE
        AllBinaryVibration.jcell_VIBRATION <<- AllBinaryNoVibration.jstatic_NO_VIBRATION()
    }
    invisible(NULL)
}
AllBinaryVibration.jstatic_VIBRATION <- function() { AllBinaryVibration.jclinit(); AllBinaryVibration.jcell_VIBRATION }
AllBinaryVibration.jsetstatic_VIBRATION <- function(jvalue) { AllBinaryVibration.jclinit(); AllBinaryVibration.jcell_VIBRATION <<- jvalue; invisible(jvalue) }

AllBinaryVibration.jfields <- function(this) {
    this$vibrator <- JR.send(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getContext_0"), "jm_getSystemService_1", Context.jstatic_VIBRATOR_SERVICE())
    invisible(NULL)
}

AllBinaryVibration.jinit_0 <- function(this) {
    AllBinaryVibrationME.jinit_0(this)
    AllBinaryVibration.jfields(this)
    invisible(this)
}
AllBinaryVibration.jnew_0 <- function() { this <- JR.newObject(AllBinaryVibration.jclass); AllBinaryVibration.jinit_0(this); this }

AllBinaryVibration.jm_getInstance_0 <- function() {
        return(AllBinaryVibration.jstatic_VIBRATION())
}

AllBinaryVibration.jm_init_0 <- function() {
        if (JR.send(JR.send(JR.get(GameConfigurationCentral.jm_getInstance_0(), "VIBRATION"), "jm_getValue_0"), "jm_intValue_0") == 0) {
            AllBinaryVibration.jsetstatic_VIBRATION(AllBinaryNoVibration.jstatic_NO_VIBRATION())
        } else {
            AllBinaryVibration.jsetstatic_VIBRATION(AllBinaryVibration.jnew_0())
        }
}

AllBinaryVibration.jvm_vibrate_3 <- function(this, duration, type, volume) {
        JR.send(this$vibrator, "jm_vibrate_1", duration)
}
JR.defineMethod(AllBinaryVibration.jclass, "jm_vibrate_3", AllBinaryVibration.jvm_vibrate_3)



