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
# package org.allbinary.game.configuration.feature

GameFeatureItemCommandListener.jclass <- JR.newClass("GameFeatureItemCommandListener", function() JObject.jclass, function() list(ItemCommandListener.jclass),
    list(logUtil = NULL, gameOptionsForm = NULL), FALSE)
GameFeatureItemCommandListener.jclinitDone <- FALSE
GameFeatureItemCommandListener.jclinit <- function() {
    if (!GameFeatureItemCommandListener.jclinitDone) {
        GameFeatureItemCommandListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameFeatureItemCommandListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

GameFeatureItemCommandListener.jinit_1 <- function(this, gameOptionsForm) {
    JObject.jinit_0(this)
    GameFeatureItemCommandListener.jfields(this)
        this$gameOptionsForm <- gameOptionsForm
    invisible(this)
}
GameFeatureItemCommandListener.jnew_1 <- function(jp1) { this <- JR.newObject(GameFeatureItemCommandListener.jclass); GameFeatureItemCommandListener.jinit_1(this, jp1); this }

GameFeatureItemCommandListener.jvm_commandAction_2 <- function(this, command, item) {
        jcaught1 <- tryCatch({
            itemLabel <- JR.send(item, "jm_getLabel_0")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "ITEM_LABEL")), "jm_append_1", itemLabel)), this, JR.get(MidletStrings.jm_getInstance_0(), "COMMAND_ACTION"))
            if (JR.instanceOf(item, GameConfigurationGauge.jclass)) {
                JR.send(GameConfigurationUtil.jm_getInstance_0(), "jm_change_2", this$gameOptionsForm, item)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(MidletStrings.jm_getInstance_0(), "COMMAND_ACTION"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameFeatureItemCommandListener.jclass, "jm_commandAction_2", GameFeatureItemCommandListener.jvm_commandAction_2)



