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
# package org.allbinary.game.ag.layer.hud.basic.notification

NoGameNotificationHudSingleton.jclass <- JR.newClass("NoGameNotificationHudSingleton", function() JObject.jclass, function() list(),
    list(logUtil = NULL, gameNotificationHud = NULL), FALSE)
NoGameNotificationHudSingleton.jcell_instance <- NULL
NoGameNotificationHudSingleton.jclinitDone <- FALSE
NoGameNotificationHudSingleton.jclinit <- function() {
    if (!NoGameNotificationHudSingleton.jclinitDone) {
        NoGameNotificationHudSingleton.jclinitDone <<- TRUE
        NoGameNotificationHudSingleton.jcell_instance <<- NoGameNotificationHudSingleton.jnew_0()
    }
    invisible(NULL)
}
NoGameNotificationHudSingleton.jstatic_instance <- function() { NoGameNotificationHudSingleton.jclinit(); NoGameNotificationHudSingleton.jcell_instance }
NoGameNotificationHudSingleton.jsetstatic_instance <- function(jvalue) { NoGameNotificationHudSingleton.jclinit(); NoGameNotificationHudSingleton.jcell_instance <<- jvalue; invisible(jvalue) }

NoGameNotificationHudSingleton.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$gameNotificationHud <- GameNotificationHud.jstatic_NULL_GAME_NOTIFICATION()
    invisible(NULL)
}

NoGameNotificationHudSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NoGameNotificationHudSingleton.jfields(this)
        jcaught1 <- tryCatch({
            basicHudFactory <- BasicHudFactory.jm_getInstance_0()
            this$gameNotificationHud <- NoGameGameNotificationHud.jnew_0()
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
NoGameNotificationHudSingleton.jnew_0 <- function() { this <- JR.newObject(NoGameNotificationHudSingleton.jclass); NoGameNotificationHudSingleton.jinit_0(this); this }

NoGameNotificationHudSingleton.jm_getInstance_0 <- function() {
        return(NoGameNotificationHudSingleton.jstatic_instance())
}

NoGameNotificationHudSingleton.jvm_getGameNotificationHud_0 <- function(this) {
        return(this$gameNotificationHud)
}
JR.defineMethod(NoGameNotificationHudSingleton.jclass, "jm_getGameNotificationHud_0", NoGameNotificationHudSingleton.jvm_getGameNotificationHud_0)



