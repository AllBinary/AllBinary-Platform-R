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
# package org.allbinary.canvas

CustomGameMenuUtil.jclass <- JR.newClass("CustomGameMenuUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
CustomGameMenuUtil.jclinitDone <- FALSE
CustomGameMenuUtil.jclinit <- function() {
    if (!CustomGameMenuUtil.jclinitDone) {
        CustomGameMenuUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomGameMenuUtil.jfields <- function(this) {
    invisible(NULL)
}
CustomGameMenuUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomGameMenuUtil.jfields(this)
    invisible(this)
}
CustomGameMenuUtil.jnew_0 <- function() { this <- JR.newObject(CustomGameMenuUtil.jclass); CustomGameMenuUtil.jinit_0(this); this }

CustomGameMenuUtil.jm_add_1 <- function(canvas) {
        gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
        if (AppletUtil.jm_isAppletLoader_1(canvas)) {
            invisible(NULL)
        } else if (J2MEUtil.jm_isHTML_0()) {
            invisible(NULL)
        } else {
            JR.send(canvas, "jm_addCommand_1", JR.get(gameCommandsFactory, "EXIT_COMMAND"))
        }
}



