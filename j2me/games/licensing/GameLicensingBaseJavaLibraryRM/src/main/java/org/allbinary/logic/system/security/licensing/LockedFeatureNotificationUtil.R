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
# package org.allbinary.logic.system.security.licensing

LockedFeatureNotificationUtil.jclass <- JR.newClass("LockedFeatureNotificationUtil", function() JObject.jclass, function() list(),
    list(gameNotificationEvent = NULL), FALSE)
LockedFeatureNotificationUtil.jcell_instance <- NULL
LockedFeatureNotificationUtil.jclinitDone <- FALSE
LockedFeatureNotificationUtil.jclinit <- function() {
    if (!LockedFeatureNotificationUtil.jclinitDone) {
        LockedFeatureNotificationUtil.jclinitDone <<- TRUE
        LockedFeatureNotificationUtil.jcell_instance <<- LockedFeatureNotificationUtil.jnew_0()
    }
    invisible(NULL)
}
LockedFeatureNotificationUtil.jstatic_instance <- function() { LockedFeatureNotificationUtil.jclinit(); LockedFeatureNotificationUtil.jcell_instance }
LockedFeatureNotificationUtil.jsetstatic_instance <- function(jvalue) { LockedFeatureNotificationUtil.jclinit(); LockedFeatureNotificationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LockedFeatureNotificationUtil.jfields <- function(this) {
    this$gameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(LicenseStrings.jm_getInstance_0(), "LOCKED"), JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 3), JR.get(BasicColorFactory.jm_getInstance_0(), "RED"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
    invisible(NULL)
}
LockedFeatureNotificationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LockedFeatureNotificationUtil.jfields(this)
    invisible(this)
}
LockedFeatureNotificationUtil.jnew_0 <- function() { this <- JR.newObject(LockedFeatureNotificationUtil.jclass); LockedFeatureNotificationUtil.jinit_0(this); this }

LockedFeatureNotificationUtil.jm_getInstance_0 <- function() {
        return(LockedFeatureNotificationUtil.jstatic_instance())
}

LockedFeatureNotificationUtil.jvm_fire_0 <- function(this) {
        JR.send(PrimaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", ErrorSound.jm_getInstance_0())
        JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$gameNotificationEvent)
}
JR.defineMethod(LockedFeatureNotificationUtil.jclass, "jm_fire_0", LockedFeatureNotificationUtil.jvm_fire_0)

LockedFeatureNotificationUtil.jvm_fireWithColor_1 <- function(this, basicColor) {
        JR.send(PrimaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", ErrorSound.jm_getInstance_0())
        JR.send(this$gameNotificationEvent, "jm_setBasicColorP_1", basicColor)
        JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$gameNotificationEvent)
}
JR.defineMethod(LockedFeatureNotificationUtil.jclass, "jm_fireWithColor_1", LockedFeatureNotificationUtil.jvm_fireWithColor_1)



