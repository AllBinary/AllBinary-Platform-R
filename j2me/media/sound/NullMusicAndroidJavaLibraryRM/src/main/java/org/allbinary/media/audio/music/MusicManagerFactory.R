# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.audio.music

MusicManagerFactory.jclass <- JR.newClass("MusicManagerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
MusicManagerFactory.jclinitDone <- FALSE
MusicManagerFactory.jclinit <- function() {
    if (!MusicManagerFactory.jclinitDone) {
        MusicManagerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MusicManagerFactory.jfields <- function(this) {
    invisible(NULL)
}
MusicManagerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MusicManagerFactory.jfields(this)
    invisible(this)
}
MusicManagerFactory.jnew_0 <- function() { this <- JR.newObject(MusicManagerFactory.jclass); MusicManagerFactory.jinit_0(this); this }

MusicManagerFactory.jm_createMusicManager_1 <- function(soundList) {
        return(MusicManager.jnew_2("MusicService", soundList))
}



