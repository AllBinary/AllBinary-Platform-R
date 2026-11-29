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

AllBinaryNoVibration.jclass <- JR.newClass("AllBinaryNoVibration", function() AllBinaryVibrationME.jclass, function() list(),
    list(), FALSE)
AllBinaryNoVibration.jcell_NO_VIBRATION <- NULL
AllBinaryNoVibration.jclinitDone <- FALSE
AllBinaryNoVibration.jclinit <- function() {
    if (!AllBinaryNoVibration.jclinitDone) {
        AllBinaryNoVibration.jclinitDone <<- TRUE
        AllBinaryNoVibration.jcell_NO_VIBRATION <<- AllBinaryNoVibration.jnew_0()
    }
    invisible(NULL)
}
AllBinaryNoVibration.jstatic_NO_VIBRATION <- function() { AllBinaryNoVibration.jclinit(); AllBinaryNoVibration.jcell_NO_VIBRATION }
AllBinaryNoVibration.jsetstatic_NO_VIBRATION <- function(jvalue) { AllBinaryNoVibration.jclinit(); AllBinaryNoVibration.jcell_NO_VIBRATION <<- jvalue; invisible(jvalue) }

AllBinaryNoVibration.jfields <- function(this) {
    invisible(NULL)
}
AllBinaryNoVibration.jinit_0 <- function(this) {
    AllBinaryVibrationME.jinit_0(this)
    AllBinaryNoVibration.jfields(this)
    invisible(this)
}
AllBinaryNoVibration.jnew_0 <- function() { this <- JR.newObject(AllBinaryNoVibration.jclass); AllBinaryNoVibration.jinit_0(this); this }

AllBinaryNoVibration.jvm_vibrate_3 <- function(this, duration, type, volume) {
}
JR.defineMethod(AllBinaryNoVibration.jclass, "jm_vibrate_3", AllBinaryNoVibration.jvm_vibrate_3)



