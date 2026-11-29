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
# package org.allbinary.media.graphics.geography.pathfinding

StaticPathGenerator.jclass <- JR.newClass("StaticPathGenerator", function() JObject.jclass, function() list(PathGeneratorInterface.jclass),
    list(logUtil = NULL, basicArrayListUtil = NULL), FALSE)
StaticPathGenerator.jclinitDone <- FALSE
StaticPathGenerator.jclinit <- function() {
    if (!StaticPathGenerator.jclinitDone) {
        StaticPathGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StaticPathGenerator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    invisible(NULL)
}

StaticPathGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StaticPathGenerator.jfields(this)
        PreLogUtil.jm_put_3("Using Static Path Finding", this, JR.get(CommonStrings.jm_getInstance_0(), "CONSTRUCTOR"))
    invisible(this)
}
StaticPathGenerator.jnew_0 <- function() { this <- JR.newObject(StaticPathGenerator.jclass); StaticPathGenerator.jinit_0(this); this }

StaticPathGenerator.jvm_init_2 <- function(this, geographicMapInterface, totalPaths) {
}
JR.defineMethod(StaticPathGenerator.jclass, "jm_init_2", StaticPathGenerator.jvm_init_2)

StaticPathGenerator.jvm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2 <- function(this, geographicMapCellPositionFactory, pathList) {
        list <- BasicArrayListD.jnew_0()
        size <- JR.send(pathList, "jm_size_0")
        basicGeographicMapCellPosition <- NULL
        geographicMapCellPosition <- NULL
        {
            index <- 0
            while (index < size) {
            basicGeographicMapCellPosition <- JR.send(pathList, "jm_get_1", index)
            geographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", JR.send(basicGeographicMapCellPosition, "jm_getColumn_0"), JR.send(basicGeographicMapCellPosition, "jm_getRow_0"))
            JR.send(list, "jm_add_1", geographicMapCellPosition)
                index <- JR.i32(index + 1)
            }
        }
        return(list)
}
JR.defineMethod(StaticPathGenerator.jclass, "jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2", StaticPathGenerator.jvm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2)

StaticPathGenerator.jvm_createList_4 <- function(this, geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            pathCacheFactory <- PathCacheFactory.jm_getInstance_0()
            mapIdInteger <- JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getDataId_0")
            list <- JR.send(pathCacheFactory, "jm_getOrCreate_1", mapIdInteger)
            if (JR.same(list, JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))) {
                list <- BasicArrayListD.jnew_0()
                smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
                geographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
                id <- JR.i32(JR.get(PathData.jm_getInstance_0(), "OFFSET") + JR.send(mapIdInteger, "jm_intValue_0"))
                basicList <- JR.send(pathCacheFactory, "jm_getOrCreate_1", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", id))
                size <- JR.send(basicList, "jm_size_0")
                pathList <- NULL
                {
                    index <- 0
                    while (index < size) {
                    pathList <- JR.send(this, "jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2", geographicMapCellPositionFactory, JR.send(basicList, "jm_get_1", index))
                    JR.send(list, "jm_add_1", pathList)
                        index <- JR.i32(index + 1)
                    }
                }
                JR.send(pathCacheFactory, "jm_add_2", mapIdInteger, list)
                JR.send(pathCacheFactory, "jm_remove_1", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", id))
            }
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Using Cached Path(s): "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", list))), this, JR.get(commonStrings, "GET_INSTANCE"))
            return(list)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            return(BasicArrayListD.jnew_0())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StaticPathGenerator.jclass, "jm_createList_4", StaticPathGenerator.jvm_createList_4)



