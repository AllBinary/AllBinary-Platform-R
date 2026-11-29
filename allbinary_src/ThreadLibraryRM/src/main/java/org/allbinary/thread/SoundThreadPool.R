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
# package org.allbinary.thread

SoundThreadPool.jclass <- JR.newClass("SoundThreadPool", function() JObject.jclass, function() list(),
    list(), FALSE)
SoundThreadPool.jcell_instance <- NULL
SoundThreadPool.jclinitDone <- FALSE
SoundThreadPool.jclinit <- function() {
    if (!SoundThreadPool.jclinitDone) {
        SoundThreadPool.jclinitDone <<- TRUE
        SoundThreadPool.jcell_instance <<- ThreadPool.jnew_3("Sound", 1, ThreadPool.jstatic_NORMAL_PRIORITY())
    }
    invisible(NULL)
}
SoundThreadPool.jstatic_instance <- function() { SoundThreadPool.jclinit(); SoundThreadPool.jcell_instance }
SoundThreadPool.jsetstatic_instance <- function(jvalue) { SoundThreadPool.jclinit(); SoundThreadPool.jcell_instance <<- jvalue; invisible(jvalue) }

SoundThreadPool.jfields <- function(this) {
    invisible(NULL)
}
SoundThreadPool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SoundThreadPool.jfields(this)
    invisible(this)
}
SoundThreadPool.jnew_0 <- function() { this <- JR.newObject(SoundThreadPool.jclass); SoundThreadPool.jinit_0(this); this }

SoundThreadPool.jm_getInstance_0 <- function() {
        return(SoundThreadPool.jstatic_instance())
}



