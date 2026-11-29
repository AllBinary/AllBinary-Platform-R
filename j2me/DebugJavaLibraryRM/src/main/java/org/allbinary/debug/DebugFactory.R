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
# package org.allbinary.debug

DebugFactory.jclass <- JR.newClass("DebugFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
DebugFactory.jclinitDone <- FALSE
DebugFactory.jclinit <- function() {
    if (!DebugFactory.jclinitDone) {
        DebugFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DebugFactory.jfields <- function(this) {
    invisible(NULL)
}
DebugFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DebugFactory.jfields(this)
    invisible(this)
}
DebugFactory.jnew_0 <- function() { this <- JR.newObject(DebugFactory.jclass); DebugFactory.jinit_0(this); this }

DebugFactory.jm_getInstance_0 <- function() {
        return(NoDebug.jm_getInstance_0())
}



