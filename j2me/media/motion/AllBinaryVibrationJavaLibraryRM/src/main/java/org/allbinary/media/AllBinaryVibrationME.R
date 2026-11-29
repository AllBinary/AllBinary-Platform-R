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

AllBinaryVibrationME.jclass <- JR.newClass("AllBinaryVibrationME", function() JObject.jclass, function() list(),
    list(), FALSE)
AllBinaryVibrationME.jclinitDone <- FALSE
AllBinaryVibrationME.jclinit <- function() {
    if (!AllBinaryVibrationME.jclinitDone) {
        AllBinaryVibrationME.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryVibrationME.jfields <- function(this) {
    invisible(NULL)
}
AllBinaryVibrationME.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinaryVibrationME.jfields(this)
    invisible(this)
}
AllBinaryVibrationME.jnew_0 <- function() { this <- JR.newObject(AllBinaryVibrationME.jclass); AllBinaryVibrationME.jinit_0(this); this }

AllBinaryVibrationME.jvm_vibrate_3 <- function(this, duration, type, volume) {
}
JR.defineMethod(AllBinaryVibrationME.jclass, "jm_vibrate_3", AllBinaryVibrationME.jvm_vibrate_3)



