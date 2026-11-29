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
# package org.allbinary.input.media.image.capture

ScreenScavangerRobot.jclass <- JR.newClass("ScreenScavangerRobot", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
ScreenScavangerRobot.jclinitDone <- FALSE
ScreenScavangerRobot.jclinit <- function() {
    if (!ScreenScavangerRobot.jclinitDone) {
        ScreenScavangerRobot.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScreenScavangerRobot.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

ScreenScavangerRobot.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScreenScavangerRobot.jfields(this)
    invisible(this)
}
ScreenScavangerRobot.jnew_0 <- function() { this <- JR.newObject(ScreenScavangerRobot.jclass); ScreenScavangerRobot.jinit_0(this); this }

ScreenScavangerRobot.jvm_getScreenAsBufferedImages_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getScreenAsBufferedImages")
        dimScreenSize <- JR.send(Toolkit.jm_getDefaultToolkit_0(), "jm_getScreenSize_0")
        rectScreenSize <- Rectangle.jnew_1(dimScreenSize)
        robotHashtable <- JR.send(InputRobotFactory.jm_getInstance_0(), "jm_get_0")
        bufferedImageArray <- JR.newArray(NULL, 1)
        index <- 0
        inputRobotInterface <- JR.send(robotHashtable, "jm_get_1", "Java Robot")
        JR.aset(bufferedImageArray, index, JR.send(inputRobotInterface, "jm_createScreenCapture_1", rectScreenSize))
        JR.send(this$logUtil, "jm_putF_3", "Finish", this, "getScreenAsBufferedImages")
        return(bufferedImageArray)
}
JR.defineMethod(ScreenScavangerRobot.jclass, "jm_getScreenAsBufferedImages_0", ScreenScavangerRobot.jvm_getScreenAsBufferedImages_0)



