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

GeographicMapCellPositionFactory.jclass <- JR.newClass("GeographicMapCellPositionFactory", function() GeographicMapCellPositionBaseFactory.jclass, function() list(),
    list(logUtil = NULL), FALSE)
GeographicMapCellPositionFactory.jcell_hashtable <- NULL
GeographicMapCellPositionFactory.jclinitDone <- FALSE
GeographicMapCellPositionFactory.jclinit <- function() {
    if (!GeographicMapCellPositionFactory.jclinitDone) {
        GeographicMapCellPositionFactory.jclinitDone <<- TRUE
        GeographicMapCellPositionFactory.jcell_hashtable <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    }
    invisible(NULL)
}
GeographicMapCellPositionFactory.jstatic_hashtable <- function() { GeographicMapCellPositionFactory.jclinit(); GeographicMapCellPositionFactory.jcell_hashtable }
GeographicMapCellPositionFactory.jsetstatic_hashtable <- function(jvalue) { GeographicMapCellPositionFactory.jclinit(); GeographicMapCellPositionFactory.jcell_hashtable <<- jvalue; invisible(jvalue) }

GeographicMapCellPositionFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
GeographicMapCellPositionFactory.jinit_0 <- function(this) {
    GeographicMapCellPositionBaseFactory.jinit_0(this)
    GeographicMapCellPositionFactory.jfields(this)
    invisible(this)
}
GeographicMapCellPositionFactory.jnew_0 <- function() { this <- JR.newObject(GeographicMapCellPositionFactory.jclass); GeographicMapCellPositionFactory.jinit_0(this); this }

GeographicMapCellPositionFactory.jvm_getInstance_1 <- function(this, geographicMapInterface) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        allBinaryTiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        geographicMapCellPositionFactoryCanBeNull <- JR.send(GeographicMapCellPositionFactory.jstatic_hashtable(), "jm_get_1", JR.send(allBinaryTiledLayer, "jm_getDataId_0"))
        if (is.null(geographicMapCellPositionFactoryCanBeNull)) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Creating GeographicMapCellPositionFactory for TileLayer: "), "jm_appendint_1", JR.send(JR.send(allBinaryTiledLayer, "jm_getDataId_0"), "jm_intValue_0"))), this, JR.get(commonStrings, "GET_INSTANCE"))
            geographicMapCellPositionFactoryCanBeNull <- BasicGeographicMapCellPositionFactory.jnew_1(geographicMapInterface)
            JR.send(GeographicMapCellPositionFactory.jstatic_hashtable(), "jm_put_2", JR.send(allBinaryTiledLayer, "jm_getDataId_0"), geographicMapCellPositionFactoryCanBeNull)
            return(geographicMapCellPositionFactoryCanBeNull)
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Reusing GeographicMapCellPositionFactory for TileLayer: "), "jm_appendint_1", JR.send(JR.send(allBinaryTiledLayer, "jm_getDataId_0"), "jm_intValue_0"))), this, JR.get(commonStrings, "GET_INSTANCE"))
            return(geographicMapCellPositionFactoryCanBeNull)
        }
}
JR.defineMethod(GeographicMapCellPositionFactory.jclass, "jm_getInstance_1", GeographicMapCellPositionFactory.jvm_getInstance_1)

GeographicMapCellPositionFactory.jm_getHashtable_0 <- function() {
        return(GeographicMapCellPositionFactory.jstatic_hashtable())
}



