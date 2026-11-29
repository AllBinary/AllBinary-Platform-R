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

MusicService.jclass <- JR.newClass("MusicService", function() BaseMusicService.jclass, function() list(),
    list(), FALSE)
MusicService.jclinitDone <- FALSE
MusicService.jclinit <- function() {
    if (!MusicService.jclinitDone) {
        MusicService.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MusicService.jfields <- function(this) {
    invisible(NULL)
}
MusicService.jinit_0 <- function(this) {
    BaseMusicService.jinit_0(this)
    MusicService.jfields(this)
    invisible(this)
}
MusicService.jnew_0 <- function() { this <- JR.newObject(MusicService.jclass); MusicService.jinit_0(this); this }



