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

GameConfigurationTextInput.jclass <- JR.newClass("GameConfigurationTextInput", function() JObject.jclass, function() list(),
    list(label = NULL, text = NULL), FALSE)
GameConfigurationTextInput.jcell_hashtable <- NULL
GameConfigurationTextInput.jcell_SIMULATOR_IP <- NULL
GameConfigurationTextInput.jcell_SIMULATOR_PORT <- NULL
GameConfigurationTextInput.jclinitDone <- FALSE
GameConfigurationTextInput.jclinit <- function() {
    if (!GameConfigurationTextInput.jclinitDone) {
        GameConfigurationTextInput.jclinitDone <<- TRUE
        GameConfigurationTextInput.jcell_hashtable <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        GameConfigurationTextInput.jcell_SIMULATOR_IP <<- GameConfigurationTextInput.jnew_2("IP: ", "192.168.1.3")
        GameConfigurationTextInput.jcell_SIMULATOR_PORT <<- GameConfigurationTextInput.jnew_2("Port: ", "8010")
    }
    invisible(NULL)
}
GameConfigurationTextInput.jstatic_hashtable <- function() { GameConfigurationTextInput.jclinit(); GameConfigurationTextInput.jcell_hashtable }
GameConfigurationTextInput.jsetstatic_hashtable <- function(jvalue) { GameConfigurationTextInput.jclinit(); GameConfigurationTextInput.jcell_hashtable <<- jvalue; invisible(jvalue) }
GameConfigurationTextInput.jstatic_SIMULATOR_IP <- function() { GameConfigurationTextInput.jclinit(); GameConfigurationTextInput.jcell_SIMULATOR_IP }
GameConfigurationTextInput.jsetstatic_SIMULATOR_IP <- function(jvalue) { GameConfigurationTextInput.jclinit(); GameConfigurationTextInput.jcell_SIMULATOR_IP <<- jvalue; invisible(jvalue) }
GameConfigurationTextInput.jstatic_SIMULATOR_PORT <- function() { GameConfigurationTextInput.jclinit(); GameConfigurationTextInput.jcell_SIMULATOR_PORT }
GameConfigurationTextInput.jsetstatic_SIMULATOR_PORT <- function(jvalue) { GameConfigurationTextInput.jclinit(); GameConfigurationTextInput.jcell_SIMULATOR_PORT <<- jvalue; invisible(jvalue) }

GameConfigurationTextInput.jfields <- function(this) {
    this$label <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$text <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

GameConfigurationTextInput.jinit_2 <- function(this, label, text) {
    JObject.jinit_0(this)
    GameConfigurationTextInput.jfields(this)
        JR.send(this, "jm_setText_1", text)
        JR.send(this, "jm_setLabel_1", label)
        JR.send(GameConfigurationTextInput.jstatic_hashtable(), "jm_put_2", JR.send(this, "jm_getLabel_0"), this)
    invisible(this)
}
GameConfigurationTextInput.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GameConfigurationTextInput.jclass); GameConfigurationTextInput.jinit_2(this, jp1, jp2); this }

GameConfigurationTextInput.jm_update_1 <- function(textField) {
        anyType <- JR.send(textField, "jm_getLabel_0")
        gameConfigurationTextInput <- JR.send(GameConfigurationTextInput.jstatic_hashtable(), "jm_get_1", anyType)
        JR.send(gameConfigurationTextInput, "jm_setText_1", JR.send(textField, "jm_getString_0"))
}

GameConfigurationTextInput.jvm_setText_1 <- function(this, text) {
        this$text <- text
}
JR.defineMethod(GameConfigurationTextInput.jclass, "jm_setText_1", GameConfigurationTextInput.jvm_setText_1)

GameConfigurationTextInput.jvm_getText_0 <- function(this) {
        return(this$text)
}
JR.defineMethod(GameConfigurationTextInput.jclass, "jm_getText_0", GameConfigurationTextInput.jvm_getText_0)

GameConfigurationTextInput.jvm_setLabel_1 <- function(this, label) {
        this$label <- label
}
JR.defineMethod(GameConfigurationTextInput.jclass, "jm_setLabel_1", GameConfigurationTextInput.jvm_setLabel_1)

GameConfigurationTextInput.jvm_getLabel_0 <- function(this) {
        return(this$label)
}
JR.defineMethod(GameConfigurationTextInput.jclass, "jm_getLabel_0", GameConfigurationTextInput.jvm_getLabel_0)

GameConfigurationTextInput.jm_getHashtable_0 <- function() {
        return(GameConfigurationTextInput.jstatic_hashtable())
}



