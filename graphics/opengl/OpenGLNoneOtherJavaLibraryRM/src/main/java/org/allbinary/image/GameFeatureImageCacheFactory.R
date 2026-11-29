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
# package org.allbinary.image

GameFeatureImageCacheFactory.jclass <- JR.newClass("GameFeatureImageCacheFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
GameFeatureImageCacheFactory.jclinitDone <- FALSE
GameFeatureImageCacheFactory.jclinit <- function() {
    if (!GameFeatureImageCacheFactory.jclinitDone) {
        GameFeatureImageCacheFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameFeatureImageCacheFactory.jfields <- function(this) {
    invisible(NULL)
}
GameFeatureImageCacheFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameFeatureImageCacheFactory.jfields(this)
    invisible(this)
}
GameFeatureImageCacheFactory.jnew_0 <- function() { this <- JR.newObject(GameFeatureImageCacheFactory.jclass); GameFeatureImageCacheFactory.jinit_0(this); this }

GameFeatureImageCacheFactory.jm_getInstance_0 <- function() {
        return(ImageCacheFactory.jm_getInstance_0())
}

GameFeatureImageCacheFactory.jm_init_0 <- function() {
        ImageCacheFactory.jm_init_0()
}

GameFeatureImageCacheFactory.jm_releaseAll_0 <- function() {
        JR.send(ImageCacheFactory.jm_getInstance_0(), "jm_releaseAll_0")
}



