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

GameFeatureFactory.jclass <- JR.newClass("GameFeatureFactory", function() JObject.jclass, function() list(),
    list(SOUND = NULL, MUSIC = NULL, SCREEN_SHAKE = NULL, POST_IMAGE_LOADING_MODIFICATION = NULL, HEALTH_BARS = NULL, DAMAGE_FLOATERS = NULL, GAME_INPUT_LAYER_PROCESSOR = NULL, ARTIFICIAL_INTELLEGENCE_PROCESSOR = NULL, COLLIDABLE_INTERFACE_LAYER_PROCESSOR = NULL, TICKABLE_LAYER_PROCESSOR = NULL, CHEATING = NULL, DROPPED_ITEMS = NULL, DROPPED_ITEMS_FROM_DEATH = NULL, TEST_DESTROYED_LAYER_PROCESSOR = NULL, COLLISIONS_WITH_SOURCE = NULL, COLLISIONS_FORCED_TWO_DIMENSIONAL = NULL), FALSE)
GameFeatureFactory.jcell_instance <- NULL
GameFeatureFactory.jclinitDone <- FALSE
GameFeatureFactory.jclinit <- function() {
    if (!GameFeatureFactory.jclinitDone) {
        GameFeatureFactory.jclinitDone <<- TRUE
        GameFeatureFactory.jcell_instance <<- GameFeatureFactory.jnew_0()
    }
    invisible(NULL)
}
GameFeatureFactory.jstatic_instance <- function() { GameFeatureFactory.jclinit(); GameFeatureFactory.jcell_instance }
GameFeatureFactory.jsetstatic_instance <- function(jvalue) { GameFeatureFactory.jclinit(); GameFeatureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameFeatureFactory.jfields <- function(this) {
    this$SOUND <- GameFeature.jnew_1("Sound")
    this$MUSIC <- GameFeature.jnew_1("Music")
    this$SCREEN_SHAKE <- Feature.jnew_1("Screen Shake")
    this$POST_IMAGE_LOADING_MODIFICATION <- Feature.jnew_1("Post Image Loading Modification (Scaling, Rotation, or Other)")
    this$HEALTH_BARS <- GameFeature.jnew_1("Health Bars")
    this$DAMAGE_FLOATERS <- GameFeature.jnew_1("Damage Floaters")
    this$GAME_INPUT_LAYER_PROCESSOR <- GameFeature.jnew_1("Game Input Layer Processor")
    this$ARTIFICIAL_INTELLEGENCE_PROCESSOR <- GameFeature.jnew_1("Artificial Intelligence Layer Processor")
    this$COLLIDABLE_INTERFACE_LAYER_PROCESSOR <- GameFeature.jnew_1("Collidable Interface Layer Processor")
    this$TICKABLE_LAYER_PROCESSOR <- GameFeature.jnew_1("Tickable Layer Processor")
    this$CHEATING <- GameFeature.jnew_1("Cheating")
    this$DROPPED_ITEMS <- GameFeature.jnew_1("Drops")
    this$DROPPED_ITEMS_FROM_DEATH <- GameFeature.jnew_1("Drops from Dead")
    this$TEST_DESTROYED_LAYER_PROCESSOR <- GameFeature.jnew_1("Destroyed Layer Processor")
    this$COLLISIONS_WITH_SOURCE <- GameFeature.jnew_1("Allow Collisions With Source")
    this$COLLISIONS_FORCED_TWO_DIMENSIONAL <- GameFeature.jnew_1("Collisions Forced Two Dimensional")
    invisible(NULL)
}

GameFeatureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameFeatureFactory.jfields(this)
    invisible(this)
}
GameFeatureFactory.jnew_0 <- function() { this <- JR.newObject(GameFeatureFactory.jclass); GameFeatureFactory.jinit_0(this); this }

GameFeatureFactory.jm_getInstance_0 <- function() {
        return(GameFeatureFactory.jstatic_instance())
}



