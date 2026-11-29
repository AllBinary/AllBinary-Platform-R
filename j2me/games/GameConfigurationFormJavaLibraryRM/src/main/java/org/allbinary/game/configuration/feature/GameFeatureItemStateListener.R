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

GameFeatureItemStateListener.jclass <- JR.newClass("GameFeatureItemStateListener", function() JObject.jclass, function() list(ItemStateListener.jclass),
    list(logUtil = NULL, gameOptionsForm = NULL), FALSE)
GameFeatureItemStateListener.jcell_toggleList <- NULL
GameFeatureItemStateListener.jclinitDone <- FALSE
GameFeatureItemStateListener.jclinit <- function() {
    if (!GameFeatureItemStateListener.jclinitDone) {
        GameFeatureItemStateListener.jclinitDone <<- TRUE
        GameFeatureItemStateListener.jcell_toggleList <<- BasicArrayListD.jnew_0()
    }
    invisible(NULL)
}
GameFeatureItemStateListener.jstatic_toggleList <- function() { GameFeatureItemStateListener.jclinit(); GameFeatureItemStateListener.jcell_toggleList }
GameFeatureItemStateListener.jsetstatic_toggleList <- function(jvalue) { GameFeatureItemStateListener.jclinit(); GameFeatureItemStateListener.jcell_toggleList <<- jvalue; invisible(jvalue) }

GameFeatureItemStateListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

GameFeatureItemStateListener.jinit_1 <- function(this, gameOptionsForm) {
    JObject.jinit_0(this)
    GameFeatureItemStateListener.jfields(this)
        this$gameOptionsForm <- gameOptionsForm
        gameFeatureFactory <- GameFeatureFactory.jm_getInstance_0()
        GameFeatureItemStateListener.jm_add_1(JR.get(gameFeatureFactory, "ARTIFICIAL_INTELLEGENCE_PROCESSOR"))
        GameFeatureItemStateListener.jm_add_1(JR.get(gameFeatureFactory, "COLLIDABLE_INTERFACE_LAYER_PROCESSOR"))
        GameFeatureItemStateListener.jm_add_1(JR.get(gameFeatureFactory, "DAMAGE_FLOATERS"))
        GameFeatureItemStateListener.jm_add_1(JR.get(gameFeatureFactory, "DROPPED_ITEMS"))
        GameFeatureItemStateListener.jm_add_1(JR.get(gameFeatureFactory, "GAME_INPUT_LAYER_PROCESSOR"))
        GameFeatureItemStateListener.jm_add_1(JR.get(gameFeatureFactory, "HEALTH_BARS"))
        GameFeatureItemStateListener.jm_add_1(JR.get(gameFeatureFactory, "SOUND"))
        GameFeatureItemStateListener.jm_add_1(JR.get(gameFeatureFactory, "TICKABLE_LAYER_PROCESSOR"))
    invisible(this)
}
GameFeatureItemStateListener.jnew_1 <- function(jp1) { this <- JR.newObject(GameFeatureItemStateListener.jclass); GameFeatureItemStateListener.jinit_1(this, jp1); this }

GameFeatureItemStateListener.jm_add_1 <- function(gameFeature) {
        if (!JR.send(GameFeatureItemStateListener.jstatic_toggleList(), "jm_contains_1", gameFeature)) {
            JR.send(GameFeatureItemStateListener.jstatic_toggleList(), "jm_add_1", gameFeature)
        }
}

GameFeatureItemStateListener.jvm_itemStateChanged_1 <- function(this, item) {
        jcaught1 <- tryCatch({
            itemLabel <- JR.send(item, "jm_getLabel_0")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "ITEM_LABEL")), "jm_append_1", itemLabel)), this, "itemStateChanged")
            if (JR.instanceOf(item, GameConfigurationGauge.jclass)) {
                JR.send(GameConfigurationUtil.jm_getInstance_0(), "jm_change_2", this$gameOptionsForm, item)
            } else if (JR.instanceOf(item, ChoiceGroup.jclass)) {
                gameFeatureUtil <- GameFeatureUtil.jm_getInstance_0()
                if (JR.send(gameFeatureUtil, "jm_isExclusive_1", itemLabel)) {
                    JR.send(gameFeatureUtil, "jm_updateExclusiveForChoiceGroup_1", item)
                } else {
                    JR.send(gameFeatureUtil, "jm_updateMultiple_1", item)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "itemStateChanged", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameFeatureItemStateListener.jclass, "jm_itemStateChanged_1", GameFeatureItemStateListener.jvm_itemStateChanged_1)



