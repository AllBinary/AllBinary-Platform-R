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

GeographicMapCellPositionBaseFactory.jclass <- JR.newClass("GeographicMapCellPositionBaseFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
GeographicMapCellPositionBaseFactory.jclinitDone <- FALSE
GeographicMapCellPositionBaseFactory.jclinit <- function() {
    if (!GeographicMapCellPositionBaseFactory.jclinitDone) {
        GeographicMapCellPositionBaseFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeographicMapCellPositionBaseFactory.jfields <- function(this) {
    invisible(NULL)
}
GeographicMapCellPositionBaseFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeographicMapCellPositionBaseFactory.jfields(this)
    invisible(this)
}
GeographicMapCellPositionBaseFactory.jnew_0 <- function() { this <- JR.newObject(GeographicMapCellPositionBaseFactory.jclass); GeographicMapCellPositionBaseFactory.jinit_0(this); this }

GeographicMapCellPositionBaseFactory.jvm_getInstance_1 <- function(this, geographicMapInterface) {
        return(BasicGeographicMapCellPositionFactory.jnew_1(geographicMapInterface))
}
JR.defineMethod(GeographicMapCellPositionBaseFactory.jclass, "jm_getInstance_1", GeographicMapCellPositionBaseFactory.jvm_getInstance_1)



