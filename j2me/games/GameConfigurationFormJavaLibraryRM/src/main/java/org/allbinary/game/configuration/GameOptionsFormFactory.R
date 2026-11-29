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
# package org.allbinary.game.configuration

GameOptionsFormFactory.jclass <- JR.newClass("GameOptionsFormFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
GameOptionsFormFactory.jcell_instance <- NULL
GameOptionsFormFactory.jclinitDone <- FALSE
GameOptionsFormFactory.jclinit <- function() {
    if (!GameOptionsFormFactory.jclinitDone) {
        GameOptionsFormFactory.jclinitDone <<- TRUE
        GameOptionsFormFactory.jcell_instance <<- GameOptionsFormFactory.jnew_0()
    }
    invisible(NULL)
}
GameOptionsFormFactory.jstatic_instance <- function() { GameOptionsFormFactory.jclinit(); GameOptionsFormFactory.jcell_instance }
GameOptionsFormFactory.jsetstatic_instance <- function(jvalue) { GameOptionsFormFactory.jclinit(); GameOptionsFormFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameOptionsFormFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

GameOptionsFormFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameOptionsFormFactory.jfields(this)
    invisible(this)
}
GameOptionsFormFactory.jnew_0 <- function() { this <- JR.newObject(GameOptionsFormFactory.jclass); GameOptionsFormFactory.jinit_0(this); this }

GameOptionsFormFactory.jm_getInstance_0 <- function() {
        return(GameOptionsFormFactory.jstatic_instance())
}

GameOptionsFormFactory.jvm_init_4 <- function(this, commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        jcaught1 <- tryCatch({
            return(GameOptionsForm.jnew_4(commandListener, title, backgrounBasicColor, foregroundBasicColor))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "INIT"), e)
            return(CommandForm.jm_getNullCommandForm_0())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameOptionsFormFactory.jclass, "jm_init_4", GameOptionsFormFactory.jvm_init_4)



