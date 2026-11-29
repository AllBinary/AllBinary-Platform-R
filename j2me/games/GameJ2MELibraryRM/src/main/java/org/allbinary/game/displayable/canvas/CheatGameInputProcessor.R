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
# package org.allbinary.game.displayable.canvas

CheatGameInputProcessor.jclass <- JR.newClass("CheatGameInputProcessor", function() PlayerGameInput.jclass, function() list(),
    list(PROCESS_GAME = NULL, gameCanvas = NULL, gameKeyFactory = NULL), FALSE)
CheatGameInputProcessor.jcell_inputProcessor <- NULL
CheatGameInputProcessor.jclinitDone <- FALSE
CheatGameInputProcessor.jclinit <- function() {
    if (!CheatGameInputProcessor.jclinitDone) {
        CheatGameInputProcessor.jclinitDone <<- TRUE
        CheatGameInputProcessor.jcell_inputProcessor <<- SpecialGameInputFactory.jstatic_NO_SPECIAL_GAME_INPUT()
    }
    invisible(NULL)
}
CheatGameInputProcessor.jstatic_inputProcessor <- function() { CheatGameInputProcessor.jclinit(); CheatGameInputProcessor.jcell_inputProcessor }
CheatGameInputProcessor.jsetstatic_inputProcessor <- function(jvalue) { CheatGameInputProcessor.jclinit(); CheatGameInputProcessor.jcell_inputProcessor <<- jvalue; invisible(jvalue) }

CheatGameInputProcessor.jfields <- function(this) {
    this$PROCESS_GAME <- "processGame"
    invisible(NULL)
    this$gameKeyFactory <- GameKeyFactory.jm_getInstance_0()
    invisible(NULL)
}

CheatGameInputProcessor.jinit_1 <- function(this, gameCanvas) {
        PlayerGameInput.jinit_3(this, BasicArrayListD.jnew_0(), BasicArrayListD.jnew_0(), JR.i32(-1))
        CheatGameInputProcessor.jfields(this)
        this$gameCanvas <- gameCanvas
    invisible(this)
}
CheatGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(CheatGameInputProcessor.jclass); CheatGameInputProcessor.jinit_1(this, jp1); this }

CheatGameInputProcessor.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            gameLayerManager <- JR.send(this$gameCanvas, "jm_getLayerManager_0")
            list <- JR.send(this, "jm_getGameKeyEventList_0")
            size <- JR.send(list, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                anyType <- JR.aget(JR.get(list, "objectArray"), index)
                key <- GameKeyEventUtil.jm_getKey_1(anyType)
                if (key == JR.send(JR.get(this$gameKeyFactory, "LEVEL_DOWN"), "jm_getId_0")) {
                    JR.send(CheatGameInputProcessor.jstatic_inputProcessor(), "jm_strafeLeft_0")
                    break
                } else if (key == JR.send(JR.get(this$gameKeyFactory, "LEVEL_UP"), "jm_getId_0")) {
                    JR.send(CheatGameInputProcessor.jstatic_inputProcessor(), "jm_strafeRight_0")
                    break
                }
                if (key == JR.send(JR.get(this$gameKeyFactory, "LEFT"), "jm_getId_0")) {
                    JR.send(CheatGameInputProcessor.jstatic_inputProcessor(), "jm_left_0")
                    break
                } else if (key == JR.send(JR.get(this$gameKeyFactory, "RIGHT"), "jm_getId_0")) {
                    JR.send(CheatGameInputProcessor.jstatic_inputProcessor(), "jm_right_0")
                    break
                } else if (key == JR.send(JR.get(this$gameKeyFactory, "UP"), "jm_getId_0")) {
                    JR.send(CheatGameInputProcessor.jstatic_inputProcessor(), "jm_up_0")
                    break
                } else if (key == JR.send(JR.get(this$gameKeyFactory, "DOWN"), "jm_getId_0")) {
                    JR.send(CheatGameInputProcessor.jstatic_inputProcessor(), "jm_down_0")
                    break
                } else if (key == JR.send(JR.get(this$gameKeyFactory, "KEY_NUM1"), "jm_getId_0")) {
                    JR.send(CheatGameInputProcessor.jstatic_inputProcessor(), "jm_special1_2", gameLayerManager, GameKeyEvent.jstatic_NONE())
                    break
                } else if (key == JR.send(JR.get(this$gameKeyFactory, "KEY_NUM3"), "jm_getId_0")) {
                    JR.send(CheatGameInputProcessor.jstatic_inputProcessor(), "jm_special2_2", gameLayerManager, GameKeyEvent.jstatic_NONE())
                    break
                }
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(list, "jm_clear_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "UPDATE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CheatGameInputProcessor.jclass, "jm_update_0", CheatGameInputProcessor.jvm_update_0)



