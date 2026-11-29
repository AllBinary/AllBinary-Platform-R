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
# package org.allbinary.input.motion.button

TouchScreenTypeFactory.jclass <- JR.newClass("TouchScreenTypeFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TouchScreenTypeFactory.jcell_instance <- NULL
TouchScreenTypeFactory.jclinitDone <- FALSE
TouchScreenTypeFactory.jclinit <- function() {
    if (!TouchScreenTypeFactory.jclinitDone) {
        TouchScreenTypeFactory.jclinitDone <<- TRUE
        TouchScreenTypeFactory.jcell_instance <<- TouchScreenTypeFactory.jnew_0()
    }
    invisible(NULL)
}
TouchScreenTypeFactory.jstatic_instance <- function() { TouchScreenTypeFactory.jclinit(); TouchScreenTypeFactory.jcell_instance }
TouchScreenTypeFactory.jsetstatic_instance <- function(jvalue) { TouchScreenTypeFactory.jclinit(); TouchScreenTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TouchScreenTypeFactory.jfields <- function(this) {
    invisible(NULL)
}
TouchScreenTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchScreenTypeFactory.jfields(this)
    invisible(this)
}
TouchScreenTypeFactory.jnew_0 <- function() { this <- JR.newObject(TouchScreenTypeFactory.jclass); TouchScreenTypeFactory.jinit_0(this); this }

TouchScreenTypeFactory.jm_getInstance_0 <- function() {
        return(TouchScreenTypeFactory.jstatic_instance())
}

TouchScreenTypeFactory.jvm_update_1 <- function(this, activity) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        touchScreenFactory <- TouchScreenFactory.jm_getInstance_0()
        touchScreenTypesFactory <- TouchScreenTypesFactory.jm_getInstance_0()
        configuration <- JR.send(JR.send(activity, "jm_getResources_0"), "jm_getConfiguration_0")
        touchScreen <- JR.get(configuration, "touchscreen")
        if (JR.same(touchScreen, Configuration.jstatic_TOUCHSCREEN_FINGER())) {
            JR.send(touchScreenFactory, "jm_setTouchScreenType_1", JR.get(touchScreenTypesFactory, "FINGER"))
            if (!JR.send(touchScreenFactory, "jm_isTouch_0")) {
                PreLogUtil.jm_put_3("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, JR.get(commonStrings, "PROCESS"))
                JR.send(touchScreenFactory, "jm_setTouch_1", TRUE)
            }
        } else if (JR.same(touchScreen, Configuration.jstatic_TOUCHSCREEN_STYLUS())) {
            JR.send(touchScreenFactory, "jm_setTouchScreenType_1", JR.get(touchScreenTypesFactory, "STYLUS"))
            if (!JR.send(touchScreenFactory, "jm_isTouch_0")) {
                PreLogUtil.jm_put_3("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, JR.get(commonStrings, "PROCESS"))
                JR.send(touchScreenFactory, "jm_setTouch_1", TRUE)
            }
        } else if (JR.same(touchScreen, Configuration.jstatic_TOUCHSCREEN_NOTOUCH())) {
            JR.send(touchScreenFactory, "jm_setTouchScreenType_1", JR.get(touchScreenTypesFactory, "NOTOUCH"))
        } else if (JR.same(touchScreen, Configuration.jstatic_TOUCHSCREEN_UNDEFINED())) {
            JR.send(touchScreenFactory, "jm_setTouchScreenType_1", JR.get(touchScreenTypesFactory, "UNDEFINED"))
        }
}
JR.defineMethod(TouchScreenTypeFactory.jclass, "jm_update_1", TouchScreenTypeFactory.jvm_update_1)



