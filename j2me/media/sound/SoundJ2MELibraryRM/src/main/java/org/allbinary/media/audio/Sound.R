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

Sound.jclass <- JR.newClass("Sound", function() JObject.jclass, function() list(SoundInterface.jclass, Runnable.jclass),
    list(resource = NULL, player = NULL), FALSE)
Sound.jclinitDone <- FALSE
Sound.jclinit <- function() {
    if (!Sound.jclinitDone) {
        Sound.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Sound.jfields <- function(this) {
    invisible(NULL)
    this$player <- NoPlayer.jstatic_NO_PLAYER()
    invisible(NULL)
}

Sound.jinit_1 <- function(this, resource) {
    JObject.jinit_0(this)
    Sound.jfields(this)
        this$resource <- resource
    invisible(this)
}
Sound.jnew_1 <- function(jp1) { this <- JR.newObject(Sound.jclass); Sound.jinit_1(this, jp1); this }

Sound.jvm_getResource_0 <- function(this) {
        return(this$resource)
}
JR.defineMethod(Sound.jclass, "jm_getResource_0", Sound.jvm_getResource_0)

Sound.jvm_getPlayerP_0 <- function(this) {
        return(this$player)
}
JR.defineMethod(Sound.jclass, "jm_getPlayerP_0", Sound.jvm_getPlayerP_0)

Sound.jvm_setPlayerP_1 <- function(this, player) {
        this$player <- player
}
JR.defineMethod(Sound.jclass, "jm_setPlayerP_1", Sound.jvm_setPlayerP_1)

Sound.jvm_init_0 <- function(this) {
}
JR.defineMethod(Sound.jclass, "jm_init_0", Sound.jvm_init_0)

Sound.jvm_getDuration_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(Sound.jclass, "jm_getDuration_0", Sound.jvm_getDuration_0)

Sound.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$player, "jm_start_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_put_3(JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(Sound.jclass, "jm_run_0", Sound.jvm_run_0)



