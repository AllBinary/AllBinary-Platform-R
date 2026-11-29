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
# package org.allbinary.media.graphics.geography.map

GeographicMapCellTypeFactory.jclass <- JR.newClass("GeographicMapCellTypeFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, geographicMapCellTypeArray = NULL), FALSE)
GeographicMapCellTypeFactory.jcell_instance <- NULL
GeographicMapCellTypeFactory.jclinitDone <- FALSE
GeographicMapCellTypeFactory.jclinit <- function() {
    if (!GeographicMapCellTypeFactory.jclinitDone) {
        GeographicMapCellTypeFactory.jclinitDone <<- TRUE
        GeographicMapCellTypeFactory.jcell_instance <<- GeographicMapCellTypeFactory.jnew_0()
    }
    invisible(NULL)
}
GeographicMapCellTypeFactory.jstatic_instance <- function() { GeographicMapCellTypeFactory.jclinit(); GeographicMapCellTypeFactory.jcell_instance }
GeographicMapCellTypeFactory.jsetstatic_instance <- function(jvalue) { GeographicMapCellTypeFactory.jclinit(); GeographicMapCellTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GeographicMapCellTypeFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$geographicMapCellTypeArray <- JR.newArray(NULL, 512)
    invisible(NULL)
}
GeographicMapCellTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeographicMapCellTypeFactory.jfields(this)
    invisible(this)
}
GeographicMapCellTypeFactory.jnew_0 <- function() { this <- JR.newObject(GeographicMapCellTypeFactory.jclass); GeographicMapCellTypeFactory.jinit_0(this); this }

GeographicMapCellTypeFactory.jm_getInstance_0 <- function() {
        return(GeographicMapCellTypeFactory.jstatic_instance())
}

GeographicMapCellTypeFactory.jvm_get_1 <- function(this, type) {
        return(JR.aget(this$geographicMapCellTypeArray, type))
}
JR.defineMethod(GeographicMapCellTypeFactory.jclass, "jm_get_1", GeographicMapCellTypeFactory.jvm_get_1)

GeographicMapCellTypeFactory.jvm_getGeographicMapCellTypeArray_0 <- function(this) {
        return(this$geographicMapCellTypeArray)
}
JR.defineMethod(GeographicMapCellTypeFactory.jclass, "jm_getGeographicMapCellTypeArray_0", GeographicMapCellTypeFactory.jvm_getGeographicMapCellTypeArray_0)

GeographicMapCellTypeFactory.jvm_getStartType_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicMapCellTypeFactory.jclass, "jm_getStartType_0", GeographicMapCellTypeFactory.jvm_getStartType_0)

GeographicMapCellTypeFactory.jvm_getEndType_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicMapCellTypeFactory.jclass, "jm_getEndType_0", GeographicMapCellTypeFactory.jvm_getEndType_0)

GeographicMapCellTypeFactory.jvm_getEmptyType_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicMapCellTypeFactory.jclass, "jm_getEmptyType_0", GeographicMapCellTypeFactory.jvm_getEmptyType_0)

GeographicMapCellTypeFactory.jvm_isPath_1 <- function(this, cellType) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicMapCellTypeFactory.jclass, "jm_isPath_1", GeographicMapCellTypeFactory.jvm_isPath_1)



