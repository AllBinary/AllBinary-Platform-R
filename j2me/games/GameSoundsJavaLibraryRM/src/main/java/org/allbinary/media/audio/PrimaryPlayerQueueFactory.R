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
# package org.allbinary.media.audio

PrimaryPlayerQueueFactory.jclass <- JR.newClass("PrimaryPlayerQueueFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
PrimaryPlayerQueueFactory.jcell_SINGLETON <- NULL
PrimaryPlayerQueueFactory.jclinitDone <- FALSE
PrimaryPlayerQueueFactory.jclinit <- function() {
    if (!PrimaryPlayerQueueFactory.jclinitDone) {
        PrimaryPlayerQueueFactory.jclinitDone <<- TRUE
        PrimaryPlayerQueueFactory.jcell_SINGLETON <<- PlayerQueue.jnew_1(4)
    }
    invisible(NULL)
}
PrimaryPlayerQueueFactory.jstatic_SINGLETON <- function() { PrimaryPlayerQueueFactory.jclinit(); PrimaryPlayerQueueFactory.jcell_SINGLETON }
PrimaryPlayerQueueFactory.jsetstatic_SINGLETON <- function(jvalue) { PrimaryPlayerQueueFactory.jclinit(); PrimaryPlayerQueueFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

PrimaryPlayerQueueFactory.jfields <- function(this) {
    invisible(NULL)
}
PrimaryPlayerQueueFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PrimaryPlayerQueueFactory.jfields(this)
    invisible(this)
}
PrimaryPlayerQueueFactory.jnew_0 <- function() { this <- JR.newObject(PrimaryPlayerQueueFactory.jclass); PrimaryPlayerQueueFactory.jinit_0(this); this }

PrimaryPlayerQueueFactory.jm_getInstance_0 <- function() {
        return(PrimaryPlayerQueueFactory.jstatic_SINGLETON())
}



