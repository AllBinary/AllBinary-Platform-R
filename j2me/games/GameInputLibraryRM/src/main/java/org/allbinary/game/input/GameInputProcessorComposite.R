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
# package org.allbinary.game.input

GameInputProcessorComposite.jclass <- JR.newClass("GameInputProcessorComposite", function() PlayerGameInput.jclass, function() list(),
    list(name = NULL, gameInputProcessorInterface = NULL, NAME_LABEL = NULL), FALSE)
GameInputProcessorComposite.jclinitDone <- FALSE
GameInputProcessorComposite.jclinit <- function() {
    if (!GameInputProcessorComposite.jclinitDone) {
        GameInputProcessorComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInputProcessorComposite.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$NAME_LABEL <- " GameInputProcessorInterface: "
    invisible(NULL)
}

GameInputProcessorComposite.jinit_2 <- function(this, name, gameInputProcessorInterface) {
        PlayerGameInput.jinit_3(this, BasicArrayListD.jnew_0(), BasicArrayListD.jnew_0(), JR.i32(-1))
        GameInputProcessorComposite.jfields(this)
        this$name <- name
        this$gameInputProcessorInterface <- gameInputProcessorInterface
    invisible(this)
}
GameInputProcessorComposite.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GameInputProcessorComposite.jclass); GameInputProcessorComposite.jinit_2(this, jp1, jp2); this }

GameInputProcessorComposite.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            list <- JR.send(this, "jm_getGameKeyEventList_0")
            JR.send(this$gameInputProcessorInterface, "jm_onInput_1", list)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "UPDATE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameInputProcessorComposite.jclass, "jm_update_0", GameInputProcessorComposite.jvm_update_0)

GameInputProcessorComposite.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.sendSuper(GameInputProcessorComposite.jclass, this, "jm_toString_0")), "jm_append_1", this$NAME_LABEL), "jm_append_1", this$name)))
}
JR.defineMethod(GameInputProcessorComposite.jclass, "jm_toString_0", GameInputProcessorComposite.jvm_toString_0)



