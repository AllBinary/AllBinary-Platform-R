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

PlatformFormInputMappingFactory.jclass <- JR.newClass("PlatformFormInputMappingFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, inputToGameKeyMapping = NULL), FALSE)
PlatformFormInputMappingFactory.jcell_instance <- NULL
PlatformFormInputMappingFactory.jclinitDone <- FALSE
PlatformFormInputMappingFactory.jclinit <- function() {
    if (!PlatformFormInputMappingFactory.jclinitDone) {
        PlatformFormInputMappingFactory.jclinitDone <<- TRUE
        PlatformFormInputMappingFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
PlatformFormInputMappingFactory.jstatic_instance <- function() { PlatformFormInputMappingFactory.jclinit(); PlatformFormInputMappingFactory.jcell_instance }
PlatformFormInputMappingFactory.jsetstatic_instance <- function(jvalue) { PlatformFormInputMappingFactory.jclinit(); PlatformFormInputMappingFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PlatformFormInputMappingFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$inputToGameKeyMapping <- InputToGameKeyMapping.jm_getNullInstance_0()
    invisible(NULL)
}
PlatformFormInputMappingFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlatformFormInputMappingFactory.jfields(this)
    invisible(this)
}
PlatformFormInputMappingFactory.jnew_0 <- function() { this <- JR.newObject(PlatformFormInputMappingFactory.jclass); PlatformFormInputMappingFactory.jinit_0(this); this }

PlatformFormInputMappingFactory.jm_getInstance_0 <- function() {
        if (JR.same(PlatformFormInputMappingFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            PlatformFormInputMappingFactory.jsetstatic_instance(PlatformFormInputMappingFactory.jnew_0())
        }
        return(PlatformFormInputMappingFactory.jstatic_instance())
}

PlatformFormInputMappingFactory.jvm_getOrCreate_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.same(this$inputToGameKeyMapping, InputToGameKeyMapping.jm_getNullInstance_0())) {
                pcKeyFactory <- PCKeyFactory.jm_getInstance_0()
                inputToGameKeyMapping <- InputToGameKeyMapping.jnew_0()
                gameKeyFactory <- GameKeyFactory.jm_getInstance_0()
                basicTouchInputFactory <- BasicTouchInputFactory.jm_getInstance_0()
                JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(pcKeyFactory, "DPAD_UP"))
                JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(pcKeyFactory, "DPAD_DOWN"))
                JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(pcKeyFactory, "DPAD_LEFT"))
                JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(pcKeyFactory, "DPAD_RIGHT"))
                JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM1"), JR.get(pcKeyFactory, "ENTER"))
                JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(basicTouchInputFactory, "UP"))
                JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(basicTouchInputFactory, "LEFT"))
                JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(basicTouchInputFactory, "RIGHT"))
                JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(basicTouchInputFactory, "DOWN"))
                this$inputToGameKeyMapping <- inputToGameKeyMapping
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            } else JR.throw(jcaught1)
        }
        return(this$inputToGameKeyMapping)
}
JR.defineMethod(PlatformFormInputMappingFactory.jclass, "jm_getOrCreate_0", PlatformFormInputMappingFactory.jvm_getOrCreate_0)



