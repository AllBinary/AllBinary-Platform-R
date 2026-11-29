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

NoGameGameNotificationHud.jclass <- JR.newClass("NoGameGameNotificationHud", function() GameNotificationHud.jclass, function() list(),
    list(), FALSE)
NoGameGameNotificationHud.jclinitDone <- FALSE
NoGameGameNotificationHud.jclinit <- function() {
    if (!NoGameGameNotificationHud.jclinitDone) {
        NoGameGameNotificationHud.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoGameGameNotificationHud.jfields <- function(this) {
    invisible(NULL)
}

NoGameGameNotificationHud.jinit_0 <- function(this) {
        GameNotificationHud.jinit_4(this, JR.get(BasicHudFactory.jm_getInstance_0(), "TOPCENTER"), JR.get(BasicHudFactory.jm_getInstance_0(), "HORIZONTAL"), 2, JR.get(BasicColorFactory.jm_getInstance_0(), "RED"))
        NoGameGameNotificationHud.jfields(this)
        this$updateMaxWidth <- 40
        this$updateMaxHeight <- 14
    invisible(this)
}
NoGameGameNotificationHud.jnew_0 <- function() { this <- JR.newObject(NoGameGameNotificationHud.jclass); NoGameGameNotificationHud.jinit_0(this); this }



