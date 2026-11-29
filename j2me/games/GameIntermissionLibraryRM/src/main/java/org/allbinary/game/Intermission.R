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
# package org.allbinary.game

Intermission.jclass <- JR.newClass("Intermission", function() JObject.jclass, function() list(IntermissionInterface.jclass),
    list(enabled = FALSE, timeElapsedHelper = NULL, intermissionEnableListener = NULL), FALSE)
Intermission.jclinitDone <- FALSE
Intermission.jclinit <- function() {
    if (!Intermission.jclinitDone) {
        Intermission.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Intermission.jfields <- function(this) {
    invisible(NULL)
    this$timeElapsedHelper <- TimeDelayHelper.jnew_1(0)
    this$intermissionEnableListener <- NullIntermissionEnableListener.jm_getInstance_0()
    invisible(NULL)
}

Intermission.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Intermission.jfields(this)
    invisible(this)
}
Intermission.jnew_0 <- function() { this <- JR.newObject(Intermission.jclass); Intermission.jinit_0(this); this }

Intermission.jvm_setListener_1 <- function(this, enableListener) {
        this$intermissionEnableListener <- enableListener
}
JR.defineMethod(Intermission.jclass, "jm_setListener_1", Intermission.jvm_setListener_1)

Intermission.jvm_getTimeDelayHelper_0 <- function(this) {
        return(this$timeElapsedHelper)
}
JR.defineMethod(Intermission.jclass, "jm_getTimeDelayHelper_0", Intermission.jvm_getTimeDelayHelper_0)

Intermission.jvm_setEnabled_1 <- function(this, enabled) {
        this$enabled <- enabled
        if (JR.send(this, "jm_isEnabled_0")) {
            JR.send(JR.send(this, "jm_getTimeDelayHelper_0"), "jm_setStartTimeTNT_0")
        }
        JR.send(this$intermissionEnableListener, "jm_notifyIntermission_1", enabled)
}
JR.defineMethod(Intermission.jclass, "jm_setEnabled_1", Intermission.jvm_setEnabled_1)

Intermission.jvm_isEnabled_0 <- function(this) {
        return(this$enabled)
}
JR.defineMethod(Intermission.jclass, "jm_isEnabled_0", Intermission.jvm_isEnabled_0)



