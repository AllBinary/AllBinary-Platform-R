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
# package org.allbinary.graphics.color

ColorTemperatureUtil.jclass <- JR.newClass("ColorTemperatureUtil", function() JObject.jclass, function() list(),
    list(basicColorFactory = NULL), FALSE)
ColorTemperatureUtil.jcell_instance <- NULL
ColorTemperatureUtil.jclinitDone <- FALSE
ColorTemperatureUtil.jclinit <- function() {
    if (!ColorTemperatureUtil.jclinitDone) {
        ColorTemperatureUtil.jclinitDone <<- TRUE
        ColorTemperatureUtil.jcell_instance <<- ColorTemperatureUtil.jnew_0()
    }
    invisible(NULL)
}
ColorTemperatureUtil.jstatic_instance <- function() { ColorTemperatureUtil.jclinit(); ColorTemperatureUtil.jcell_instance }
ColorTemperatureUtil.jsetstatic_instance <- function(jvalue) { ColorTemperatureUtil.jclinit(); ColorTemperatureUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ColorTemperatureUtil.jfields <- function(this) {
    this$basicColorFactory <- BasicColorFactory.jm_getInstance_0()
    invisible(NULL)
}
ColorTemperatureUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorTemperatureUtil.jfields(this)
    invisible(this)
}
ColorTemperatureUtil.jnew_0 <- function() { this <- JR.newObject(ColorTemperatureUtil.jclass); ColorTemperatureUtil.jinit_0(this); this }

ColorTemperatureUtil.jm_getInstance_0 <- function() {
        return(ColorTemperatureUtil.jstatic_instance())
}

ColorTemperatureUtil.jvm_getBasicColor_1 <- function(this, thirdTemp) {
        basicColor <- JR.get(this$basicColorFactory, "RED")
        if (thirdTemp > 3700) {
            basicColor <- JR.get(this$basicColorFactory, "PURPLE")
        } else if (thirdTemp > 3200) {
            basicColor <- JR.get(this$basicColorFactory, "BLUE")
        } else if (thirdTemp > 2700) {
            basicColor <- JR.get(this$basicColorFactory, "PUCE")
        } else if (thirdTemp > 2200) {
            basicColor <- JR.get(this$basicColorFactory, "WHITE")
        } else if (thirdTemp > 1700) {
            basicColor <- JR.get(this$basicColorFactory, "GREEN")
        } else if (thirdTemp > 1200) {
            basicColor <- JR.get(this$basicColorFactory, "YELLOW")
        } else if (thirdTemp > 700) {
            basicColor <- JR.get(this$basicColorFactory, "ORANGE")
        }
        return(basicColor)
}
JR.defineMethod(ColorTemperatureUtil.jclass, "jm_getBasicColor_1", ColorTemperatureUtil.jvm_getBasicColor_1)



