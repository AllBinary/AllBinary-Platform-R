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
# package org.allbinary.media.graphics.geography.map.topview

BasicTopViewGeographicMapCellType.jclass <- JR.newClass("BasicTopViewGeographicMapCellType", function() JObject.jclass, function() list(),
    list(logUtil = NULL, name = NULL, cost = 0, types = NULL), FALSE)
BasicTopViewGeographicMapCellType.jclinitDone <- FALSE
BasicTopViewGeographicMapCellType.jclinit <- function() {
    if (!BasicTopViewGeographicMapCellType.jclinitDone) {
        BasicTopViewGeographicMapCellType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicTopViewGeographicMapCellType.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicTopViewGeographicMapCellType.jinit_3 <- function(this, name, types, cost) {
    JObject.jinit_0(this)
    BasicTopViewGeographicMapCellType.jfields(this)
        size <- JR.send(types, "jm_size_0")
        typeArray <- JR.newArray(0, size)
        typeAsInteger <- NULL
        type <- 0
        {
            index <- 0
            while (index < size) {
            typeAsInteger <- (JR.send(types, "jm_get_1", index))
            type <- JR.send(typeAsInteger, "jm_intValue_0")
            if (is.null(JR.aget(JR.send(GeographicMapCellTypeFactory.jm_getInstance_0(), "jm_getGeographicMapCellTypeArray_0"), type))) {
                RaceTrackGeographicMapCellType.jnew_4(name, type, cost, 0)
            } else {
                invisible(NULL)
            }
            JR.aset(typeArray, index, type)
                index <- JR.i32(index + 1)
            }
        }
        this$name <- name
        this$cost <- cost
        this$types <- typeArray
    invisible(this)
}
BasicTopViewGeographicMapCellType.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BasicTopViewGeographicMapCellType.jclass); BasicTopViewGeographicMapCellType.jinit_3(this, jp1, jp2, jp3); this }

BasicTopViewGeographicMapCellType.jm_createType_3 <- function(name, type, cost) {
        types <- BasicArrayListS.jnew_1(1)
        JR.send(types, "jm_add_1", type)
        return(BasicTopViewGeographicMapCellType.jnew_3(name, types, cost))
}

BasicTopViewGeographicMapCellType.jvm_isType_1 <- function(this, type) {
        return(JR.send(this, "jm_hasType_1", JR.send(type, "jm_getType_0")))
}
JR.defineMethod(BasicTopViewGeographicMapCellType.jclass, "jm_isType_1", BasicTopViewGeographicMapCellType.jvm_isType_1)

BasicTopViewGeographicMapCellType.jvm_hasType_1 <- function(this, type) {
        size <- JR.alength(this$types)
        {
            index <- 0
            while (index < size) {
            if (JR.aget(this$types, index) == type) {
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(BasicTopViewGeographicMapCellType.jclass, "jm_hasType_1", BasicTopViewGeographicMapCellType.jvm_hasType_1)

BasicTopViewGeographicMapCellType.jvm_getTypes_0 <- function(this) {
        return(this$types)
}
JR.defineMethod(BasicTopViewGeographicMapCellType.jclass, "jm_getTypes_0", BasicTopViewGeographicMapCellType.jvm_getTypes_0)

BasicTopViewGeographicMapCellType.jvm_toString_0 <- function(this) {
        stringMaker <- StringMaker.jnew_0()
        size <- JR.alength(this$types)
        {
            index <- 0
            while (index < size) {
            JR.send(JR.send(stringMaker, "jm_appendint_1", JR.aget(this$types, index)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringMaker))
}
JR.defineMethod(BasicTopViewGeographicMapCellType.jclass, "jm_toString_0", BasicTopViewGeographicMapCellType.jvm_toString_0)



