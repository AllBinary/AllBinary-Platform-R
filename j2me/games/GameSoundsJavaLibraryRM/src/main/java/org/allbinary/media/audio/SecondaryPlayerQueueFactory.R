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

SecondaryPlayerQueueFactory.jclass <- JR.newClass("SecondaryPlayerQueueFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
SecondaryPlayerQueueFactory.jcell_SINGLETON <- NULL
SecondaryPlayerQueueFactory.jclinitDone <- FALSE
SecondaryPlayerQueueFactory.jclinit <- function() {
    if (!SecondaryPlayerQueueFactory.jclinitDone) {
        SecondaryPlayerQueueFactory.jclinitDone <<- TRUE
        SecondaryPlayerQueueFactory.jcell_SINGLETON <<- PlayerQueue.jnew_1(4)
    }
    invisible(NULL)
}
SecondaryPlayerQueueFactory.jstatic_SINGLETON <- function() { SecondaryPlayerQueueFactory.jclinit(); SecondaryPlayerQueueFactory.jcell_SINGLETON }
SecondaryPlayerQueueFactory.jsetstatic_SINGLETON <- function(jvalue) { SecondaryPlayerQueueFactory.jclinit(); SecondaryPlayerQueueFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

SecondaryPlayerQueueFactory.jfields <- function(this) {
    invisible(NULL)
}
SecondaryPlayerQueueFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SecondaryPlayerQueueFactory.jfields(this)
    invisible(this)
}
SecondaryPlayerQueueFactory.jnew_0 <- function() { this <- JR.newObject(SecondaryPlayerQueueFactory.jclass); SecondaryPlayerQueueFactory.jinit_0(this); this }

SecondaryPlayerQueueFactory.jm_getInstance_0 <- function() {
        return(SecondaryPlayerQueueFactory.jstatic_SINGLETON())
}



