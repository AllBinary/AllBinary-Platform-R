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
# package org.allbinary.logic.communication.log.config.type

LogConfigTypes.jclass <- JR.newClass("LogConfigTypes", function() JObject.jclass, function() list(),
    list(), FALSE)
LogConfigTypes.jcell_LOGGING <- NULL
LogConfigTypes.jclinitDone <- FALSE
LogConfigTypes.jclinit <- function() {
    if (!LogConfigTypes.jclinitDone) {
        LogConfigTypes.jclinitDone <<- TRUE
        LogConfigTypes.jcell_LOGGING <<- BasicArrayListD.jnew_0()
    }
    invisible(NULL)
}
LogConfigTypes.jstatic_LOGGING <- function() { LogConfigTypes.jclinit(); LogConfigTypes.jcell_LOGGING }
LogConfigTypes.jsetstatic_LOGGING <- function(jvalue) { LogConfigTypes.jclinit(); LogConfigTypes.jcell_LOGGING <<- jvalue; invisible(jvalue) }

LogConfigTypes.jfields <- function(this) {
    invisible(NULL)
}

LogConfigTypes.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogConfigTypes.jfields(this)
    invisible(this)
}
LogConfigTypes.jnew_0 <- function() { this <- JR.newObject(LogConfigTypes.jclass); LogConfigTypes.jinit_0(this); this }



