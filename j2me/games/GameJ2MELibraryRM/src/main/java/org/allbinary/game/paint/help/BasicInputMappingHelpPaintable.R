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
# package org.allbinary.game.paint.help

BasicInputMappingHelpPaintable.jclass <- JR.newClass("BasicInputMappingHelpPaintable", function() HelpPaintable.jclass, function() list(),
    list(gameInputMappingArray = NULL, NONE = NULL), FALSE)
BasicInputMappingHelpPaintable.jclinitDone <- FALSE
BasicInputMappingHelpPaintable.jclinit <- function() {
    if (!BasicInputMappingHelpPaintable.jclinitDone) {
        BasicInputMappingHelpPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicInputMappingHelpPaintable.jfields <- function(this) {
    invisible(NULL)
    this$NONE <- JR.get(GameKeyFactory.jm_getInstance_0(), "NONE")
    invisible(NULL)
}

BasicInputMappingHelpPaintable.jinit_2 <- function(this, gameInputMappingArray, basicColor) {
        HelpPaintable.jinit_3(this, "Help Screen", JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), basicColor)
        BasicInputMappingHelpPaintable.jfields(this)
        this$gameInputMappingArray <- gameInputMappingArray
        JR.send(this, "jm_update_2", this$NONE, this$NONE)
    invisible(this)
}
BasicInputMappingHelpPaintable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicInputMappingHelpPaintable.jclass); BasicInputMappingHelpPaintable.jinit_2(this, jp1, jp2); this }

BasicInputMappingHelpPaintable.jvm_update_2 <- function(this, selectedGameKey, selectedInput) {
        gameKeyMapping <- JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0")
        EQUAL <- " = "
        stringMaker <- StringMaker.jnew_0()
        size <- JR.alength(this$gameInputMappingArray)
        keyInfo <- JR.newArray(NULL, size)
        gameInputMapping <- NULL
        gameKey <- NULL
        list <- NULL
        {
            index <- 0
            while (index < size) {
            gameInputMapping <- JR.aget(this$gameInputMappingArray, index)
            gameKey <- JR.send(gameInputMapping, "jm_getGameKey_0")
            list <- JR.send(JR.send(gameKeyMapping, "jm_getInputMapping_0"), "jm_getMappedInput_1", gameKey)
            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
            JR.aset(keyInfo, index, JR.toString(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.send(gameInputMapping, "jm_getName_0")), "jm_append_1", EQUAL), "jm_append_1", JR.send(this, "jm_get_1", list))))
                index <- JR.i32(index + 1)
            }
        }
        JR.sendSuper(BasicInputMappingHelpPaintable.jclass, this, "jm_setInputInfoP_1", keyInfo)
}
JR.defineMethod(BasicInputMappingHelpPaintable.jclass, "jm_update_2", BasicInputMappingHelpPaintable.jvm_update_2)

BasicInputMappingHelpPaintable.jvm_get_1 <- function(this, keyList) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        AND <- "and "
        key <- NULL
        size <- JR.send(keyList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            key <- JR.aget(JR.get(keyList, "objectArray"), index)
            JR.send(stringBuffer, "jm_append_1", JR.send(key, "jm_getName_0"))
            if (JR.i32(index + 1) < JR.send(keyList, "jm_size_0")) {
                if (JR.send(keyList, "jm_size_0") == 2) {
                    JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", AND)
                } else {
                    if (JR.i32(index + 2) == JR.send(keyList, "jm_size_0")) {
                        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA_SEP"))
                        JR.send(stringBuffer, "jm_append_1", AND)
                    } else {
                        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA_SEP"))
                    }
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasicInputMappingHelpPaintable.jclass, "jm_get_1", BasicInputMappingHelpPaintable.jvm_get_1)



