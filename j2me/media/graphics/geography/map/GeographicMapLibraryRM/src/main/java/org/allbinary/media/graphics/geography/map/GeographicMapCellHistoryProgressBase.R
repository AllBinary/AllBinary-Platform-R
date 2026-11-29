# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.media.graphics.geography.map

GeographicMapCellHistoryProgressBase.jclass <- JR.newClass("GeographicMapCellHistoryProgressBase", function() JObject.jclass, function() list(),
    list(), FALSE)
GeographicMapCellHistoryProgressBase.jcell_instance <- NULL
GeographicMapCellHistoryProgressBase.jclinitDone <- FALSE
GeographicMapCellHistoryProgressBase.jclinit <- function() {
    if (!GeographicMapCellHistoryProgressBase.jclinitDone) {
        GeographicMapCellHistoryProgressBase.jclinitDone <<- TRUE
        GeographicMapCellHistoryProgressBase.jcell_instance <<- GeographicMapCellHistoryProgressBase.jnew_0()
    }
    invisible(NULL)
}
GeographicMapCellHistoryProgressBase.jstatic_instance <- function() { GeographicMapCellHistoryProgressBase.jclinit(); GeographicMapCellHistoryProgressBase.jcell_instance }
GeographicMapCellHistoryProgressBase.jsetstatic_instance <- function(jvalue) { GeographicMapCellHistoryProgressBase.jclinit(); GeographicMapCellHistoryProgressBase.jcell_instance <<- jvalue; invisible(jvalue) }

GeographicMapCellHistoryProgressBase.jfields <- function(this) {
    invisible(NULL)
}

GeographicMapCellHistoryProgressBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeographicMapCellHistoryProgressBase.jfields(this)
    invisible(this)
}
GeographicMapCellHistoryProgressBase.jnew_0 <- function() { this <- JR.newObject(GeographicMapCellHistoryProgressBase.jclass); GeographicMapCellHistoryProgressBase.jinit_0(this); this }

GeographicMapCellHistoryProgressBase.jm_getInstance_0 <- function() {
        return(GeographicMapCellHistoryProgressBase.jstatic_instance())
}

GeographicMapCellHistoryProgressBase.jvm_init_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicMapCellHistoryProgressBase.jclass, "jm_init_0", GeographicMapCellHistoryProgressBase.jvm_init_0)

GeographicMapCellHistoryProgressBase.jvm_isAnyProgress_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicMapCellHistoryProgressBase.jclass, "jm_isAnyProgress_0", GeographicMapCellHistoryProgressBase.jvm_isAnyProgress_0)



