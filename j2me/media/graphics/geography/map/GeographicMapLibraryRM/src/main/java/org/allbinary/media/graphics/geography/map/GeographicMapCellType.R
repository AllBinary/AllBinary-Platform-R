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

GeographicMapCellType.jclass <- JR.newClass("GeographicMapCellType", function() JObject.jclass, function() list(),
    list(logUtil = NULL, type = 0), FALSE)
GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY <- NULL
GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE <- NULL
GeographicMapCellType.jclinitDone <- FALSE
GeographicMapCellType.jclinit <- function() {
    if (!GeographicMapCellType.jclinitDone) {
        GeographicMapCellType.jclinitDone <<- TRUE
        GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY <<- JR.newArray(NULL, 0)
        GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE <<- GeographicMapCellType.jnew_2(Integer.jstatic_MIN_VALUE(), 0)
    }
    invisible(NULL)
}
GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY <- function() { GeographicMapCellType.jclinit(); GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY }
GeographicMapCellType.jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY <- function(jvalue) { GeographicMapCellType.jclinit(); GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY <<- jvalue; invisible(jvalue) }
GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE <- function() { GeographicMapCellType.jclinit(); GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE }
GeographicMapCellType.jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE <- function(jvalue) { GeographicMapCellType.jclinit(); GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE <<- jvalue; invisible(jvalue) }

GeographicMapCellType.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

GeographicMapCellType.jinit_2 <- function(this, type, reset) {
    JObject.jinit_0(this)
    GeographicMapCellType.jfields(this)
        this$type <- type
        if (type != Integer.jstatic_MIN_VALUE()) {
            geographicMapCellTypeFactory <- GeographicMapCellTypeFactory.jm_getInstance_0()
            geographicMapCellTypeArray <- JR.send(geographicMapCellTypeFactory, "jm_getGeographicMapCellTypeArray_0")
            if (is.null(JR.aget(geographicMapCellTypeArray, type)) || reset == 1) {
                JR.aset(geographicMapCellTypeArray, type, this)
            } else {
                if (reset != JR.i32(-1)) {
                    JR.throw(RuntimeException.jnew_0())
                }
            }
        }
    invisible(this)
}
GeographicMapCellType.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GeographicMapCellType.jclass); GeographicMapCellType.jinit_2(this, jp1, jp2); this }

GeographicMapCellType.jvm_getType_0 <- function(this) {
        return(this$type)
}
JR.defineMethod(GeographicMapCellType.jclass, "jm_getType_0", GeographicMapCellType.jvm_getType_0)

GeographicMapCellType.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", this$type)))
}
JR.defineMethod(GeographicMapCellType.jclass, "jm_toString_0", GeographicMapCellType.jvm_toString_0)



