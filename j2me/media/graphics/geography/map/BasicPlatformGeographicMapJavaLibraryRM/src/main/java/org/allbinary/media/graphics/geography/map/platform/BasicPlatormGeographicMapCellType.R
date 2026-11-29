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
# package org.allbinary.media.graphics.geography.map.platform

BasicPlatormGeographicMapCellType.jclass <- JR.newClass("BasicPlatormGeographicMapCellType", function() JObject.jclass, function() list(),
    list(types = NULL), FALSE)
BasicPlatormGeographicMapCellType.jclinitDone <- FALSE
BasicPlatormGeographicMapCellType.jclinit <- function() {
    if (!BasicPlatormGeographicMapCellType.jclinitDone) {
        BasicPlatormGeographicMapCellType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicPlatormGeographicMapCellType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BasicPlatormGeographicMapCellType.jinit_1 <- function(this, types) {
    JObject.jinit_0(this)
    BasicPlatormGeographicMapCellType.jfields(this)
        size <- JR.send(types, "jm_size_0")
        typeArray <- JR.newArray(0, size)
        typeAsInteger <- NULL
        type <- 0
        {
            index <- 0
            while (index < size) {
            typeAsInteger <- (JR.send(types, "jm_get_1", index))
            type <- JR.send(typeAsInteger, "jm_intValue_0")
            GeographicMapCellType.jnew_2(type, 0)
            JR.aset(typeArray, index, type)
                index <- JR.i32(index + 1)
            }
        }
        this$types <- typeArray
    invisible(this)
}
BasicPlatormGeographicMapCellType.jnew_1 <- function(jp1) { this <- JR.newObject(BasicPlatormGeographicMapCellType.jclass); BasicPlatormGeographicMapCellType.jinit_1(this, jp1); this }

BasicPlatormGeographicMapCellType.jm_createType_1 <- function(type) {
        types <- BasicArrayListS.jnew_1(1)
        JR.send(types, "jm_add_1", JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", type))
        basicPlatormGeographicMapCellType <- BasicPlatormGeographicMapCellType.jnew_1(types)
        return(basicPlatormGeographicMapCellType)
}

BasicPlatormGeographicMapCellType.jvm_isType_1 <- function(this, type) {
        return(JR.send(this, "jm_hasType_1", JR.send(type, "jm_getType_0")))
}
JR.defineMethod(BasicPlatormGeographicMapCellType.jclass, "jm_isType_1", BasicPlatormGeographicMapCellType.jvm_isType_1)

BasicPlatormGeographicMapCellType.jvm_hasType_1 <- function(this, type) {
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
JR.defineMethod(BasicPlatormGeographicMapCellType.jclass, "jm_hasType_1", BasicPlatormGeographicMapCellType.jvm_hasType_1)



