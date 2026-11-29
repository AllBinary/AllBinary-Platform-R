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
# package org.allbinary.game.resource

ResourceLoadingLevelFactory.jclass <- JR.newClass("ResourceLoadingLevelFactory", function() JObject.jclass, function() list(),
    list(LOAD_EARLY = NULL, LOAD_TOUCH = NULL, LOAD_GAME = NULL, LEVEL = NULL, MAX_LEVEL = NULL, LOAD_ALL = NULL, RESOURCE_LOADING_LEVEL_ARRAY = NULL), FALSE)
ResourceLoadingLevelFactory.jcell_instance <- NULL
ResourceLoadingLevelFactory.jclinitDone <- FALSE
ResourceLoadingLevelFactory.jclinit <- function() {
    if (!ResourceLoadingLevelFactory.jclinitDone) {
        ResourceLoadingLevelFactory.jclinitDone <<- TRUE
        ResourceLoadingLevelFactory.jcell_instance <<- ResourceLoadingLevelFactory.jnew_0()
    }
    invisible(NULL)
}
ResourceLoadingLevelFactory.jstatic_instance <- function() { ResourceLoadingLevelFactory.jclinit(); ResourceLoadingLevelFactory.jcell_instance }
ResourceLoadingLevelFactory.jsetstatic_instance <- function(jvalue) { ResourceLoadingLevelFactory.jclinit(); ResourceLoadingLevelFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ResourceLoadingLevelFactory.jfields <- function(this) {
    this$LOAD_EARLY <- ResourceLoadingLevel.jnew_2("Load Early", Integer.jstatic_MAX_VALUE())
    this$LOAD_TOUCH <- ResourceLoadingLevel.jnew_2("Load Touch", JR.i32(Integer.jstatic_MAX_VALUE() - 1))
    this$LOAD_GAME <- ResourceLoadingLevel.jnew_2("Load Game", JR.i32(Integer.jstatic_MAX_VALUE() - 2))
    this$LEVEL <- ResourceLoadingLevel.jnew_2("Level", JR.i32(Integer.jstatic_MAX_VALUE() - 99))
    this$MAX_LEVEL <- ResourceLoadingLevel.jnew_2("Max Level", JR.i32(Integer.jstatic_MAX_VALUE() - 100))
    this$LOAD_ALL <- ResourceLoadingLevel.jnew_2("Load All", JR.i32(-1))
    this$RESOURCE_LOADING_LEVEL_ARRAY <- JR.arrayOf(list(), this$LOAD_ALL, this$MAX_LEVEL, this$LEVEL, this$LOAD_GAME, this$LOAD_TOUCH, this$LOAD_EARLY)
    invisible(NULL)
}
ResourceLoadingLevelFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ResourceLoadingLevelFactory.jfields(this)
    invisible(this)
}
ResourceLoadingLevelFactory.jnew_0 <- function() { this <- JR.newObject(ResourceLoadingLevelFactory.jclass); ResourceLoadingLevelFactory.jinit_0(this); this }

ResourceLoadingLevelFactory.jm_getInstance_0 <- function() {
        return(ResourceLoadingLevelFactory.jstatic_instance())
}

ResourceLoadingLevelFactory.jvm_getLevelString_1 <- function(this, level) {
        {
            index <- 0
            while (index < JR.alength(this$RESOURCE_LOADING_LEVEL_ARRAY)) {
            if (level == JR.send(JR.aget(this$RESOURCE_LOADING_LEVEL_ARRAY, index), "jm_getLevel_0")) {
                return(JR.send(JR.aget(this$RESOURCE_LOADING_LEVEL_ARRAY, index), "jm_getName_0"))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(JR.str(level))
}
JR.defineMethod(ResourceLoadingLevelFactory.jclass, "jm_getLevelString_1", ResourceLoadingLevelFactory.jvm_getLevelString_1)



