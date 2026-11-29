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
# package org.allbinary.media.audio

AllBinaryMediaManagerShutdown.jclass <- JR.newClass("AllBinaryMediaManagerShutdown", function() JObject.jclass, function() list(),
    list(), FALSE)
AllBinaryMediaManagerShutdown.jcell_instance <- NULL
AllBinaryMediaManagerShutdown.jclinitDone <- FALSE
AllBinaryMediaManagerShutdown.jclinit <- function() {
    if (!AllBinaryMediaManagerShutdown.jclinitDone) {
        AllBinaryMediaManagerShutdown.jclinitDone <<- TRUE
        AllBinaryMediaManagerShutdown.jcell_instance <<- AllBinaryMediaManagerShutdown.jnew_0()
    }
    invisible(NULL)
}
AllBinaryMediaManagerShutdown.jstatic_instance <- function() { AllBinaryMediaManagerShutdown.jclinit(); AllBinaryMediaManagerShutdown.jcell_instance }
AllBinaryMediaManagerShutdown.jsetstatic_instance <- function(jvalue) { AllBinaryMediaManagerShutdown.jclinit(); AllBinaryMediaManagerShutdown.jcell_instance <<- jvalue; invisible(jvalue) }

AllBinaryMediaManagerShutdown.jfields <- function(this) {
    invisible(NULL)
}
AllBinaryMediaManagerShutdown.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinaryMediaManagerShutdown.jfields(this)
    invisible(this)
}
AllBinaryMediaManagerShutdown.jnew_0 <- function() { this <- JR.newObject(AllBinaryMediaManagerShutdown.jclass); AllBinaryMediaManagerShutdown.jinit_0(this); this }

AllBinaryMediaManagerShutdown.jm_shutdown_1 <- function(soundsFactoryInterface) {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), AllBinaryMediaManagerShutdown.jstatic_instance(), "shutdown")
        AllBinaryMediaManager.jm_shutdown_1(soundsFactoryInterface)
}



