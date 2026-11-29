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
# package org.allbinary.game.ai.path

BasicAIProcessor.jclass <- JR.newClass("BasicAIProcessor", function() JObject.jclass, function() list(),
    list(name = NULL, geographicMapCellHistory = NULL, geographicMapCellPositionBasicArrayList = NULL, geographicMapCellPathHistoryInfo = NULL, basicAI = NULL, geographicMapDirectionUtil = NULL), FALSE)
BasicAIProcessor.jclinitDone <- FALSE
BasicAIProcessor.jclinit <- function() {
    if (!BasicAIProcessor.jclinitDone) {
        BasicAIProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicAIProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$geographicMapDirectionUtil <- GeographicMapDirectionUtil.jm_getInstance_0()
    invisible(NULL)
}

BasicAIProcessor.jinit_6 <- function(this, name, geographicMapCellHistory, geographicMapCellPathHistoryInfo, chosenPathList, angleInfo, seed) {
    JObject.jinit_0(this)
    BasicAIProcessor.jfields(this)
        this$name <- name
        this$geographicMapCellHistory <- geographicMapCellHistory
        this$geographicMapCellPositionBasicArrayList <- chosenPathList
        this$geographicMapCellPathHistoryInfo <- geographicMapCellPathHistoryInfo
        JR.send(this, "jm_setName_1", name)
        JR.send(this, "jm_setNewPath_2", geographicMapCellHistory, chosenPathList)
        this$basicAI <- BasicDirectionAIHelper.jnew_2(JR.send(this, "jm_getName_0"), angleInfo)
    invisible(this)
}
BasicAIProcessor.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(BasicAIProcessor.jclass); BasicAIProcessor.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

BasicAIProcessor.jvm_setNewPath_2 <- function(this, geographicMapCellHistory, chosenPathList) {
        JR.send(this, "jm_setGeographicMapCellHistory_1", geographicMapCellHistory)
        this$geographicMapCellPositionBasicArrayList <- chosenPathList
        JR.send(this, "jm_init_0")
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_setNewPath_2", BasicAIProcessor.jvm_setNewPath_2)

BasicAIProcessor.jvm_init_0 <- function(this) {
        this$geographicMapCellPathHistoryInfo <- GeographicMapCellPathHistoryInfo.jnew_0()
        JR.send(this$geographicMapCellPathHistoryInfo, "jm_setPreviousOnPathGeographicMapCellPosition_1", JR.send(this$geographicMapCellPositionBasicArrayList, "jm_get_1", JR.i32(JR.send(this$geographicMapCellPositionBasicArrayList, "jm_size_0") - 1)))
        JR.send(this$geographicMapCellPathHistoryInfo, "jm_setNextOnPathGeographicMapCellPosition_1", JR.send(this$geographicMapCellPositionBasicArrayList, "jm_get_1", JR.i32(JR.send(this$geographicMapCellPositionBasicArrayList, "jm_size_0") - 1)))
        JR.send(this, "jm_update_0")
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_init_0", BasicAIProcessor.jvm_init_0)

BasicAIProcessor.jvm_goTowardNextChosenOnPathPosition_1 <- function(this, currentGeographicMapCellPosition) {
        keyDirection <- JR.i32(-1)
        goToGeographicMapCellPosition <- JR.send(this$geographicMapCellPathHistoryInfo, "jm_getNextChosenOnPathGeographicMapCellPosition_0")
        geographicMapDirectionData <- JR.send(this$geographicMapDirectionUtil, "jm_getDirectionFromCellPositionToAdjacentCellPosition_2", currentGeographicMapCellPosition, goToGeographicMapCellPosition)
        if (JR.same(geographicMapDirectionData, JR.get(DirectionFactory.jm_getInstance_0(), "NOT_BORDERED_WITH"))) {
            geographicMapDirectionData <- JR.send(this$geographicMapDirectionUtil, "jm_getDirectionFromCellPositionToCellPosition_2", currentGeographicMapCellPosition, goToGeographicMapCellPosition)
        }
        keyDirection <- JR.send(this$basicAI, "jm_getAIKeyPressedFromDirection_1", geographicMapDirectionData)
        return(keyDirection)
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_goTowardNextChosenOnPathPosition_1", BasicAIProcessor.jvm_goTowardNextChosenOnPathPosition_1)

BasicAIProcessor.jvm_update_0 <- function(this) {
        JR.send(this$geographicMapCellPathHistoryInfo, "jm_setNextUnvisitedOnPathGeographicMapCellPosition_1", JR.send(JR.send(this, "jm_getGeographicMapCellHistory_0"), "jm_getFirstUnvisited_0"))
        JR.send(this$geographicMapCellPathHistoryInfo, "jm_setNextChosenOnPathGeographicMapCellPosition_1", JR.send(this$geographicMapCellPathHistoryInfo, "jm_getNextUnvisitedOnPathGeographicMapCellPosition_0"))
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_update_0", BasicAIProcessor.jvm_update_0)

BasicAIProcessor.jvm_processAI_2 <- function(this, myManager, currentGeographicMapCellPosition) {
        keyDirection <- JR.i32(-1)
        if (JR.send(this$geographicMapCellPositionBasicArrayList, "jm_contains_1", currentGeographicMapCellPosition)) {
            JR.send(this, "jm_update_0")
            keyDirection <- JR.send(this, "jm_goTowardNextChosenOnPathPosition_1", currentGeographicMapCellPosition)
            JR.send(this$geographicMapCellPathHistoryInfo, "jm_setPreviousOnPathGeographicMapCellPosition_1", currentGeographicMapCellPosition)
        } else {
            keyDirection <- JR.send(this, "jm_goTowardNextChosenOnPathPosition_1", currentGeographicMapCellPosition)
        }
        return(keyDirection)
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_processAI_2", BasicAIProcessor.jvm_processAI_2)

BasicAIProcessor.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_getName_0", BasicAIProcessor.jvm_getName_0)

BasicAIProcessor.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_setName_1", BasicAIProcessor.jvm_setName_1)

BasicAIProcessor.jvm_getGeographicMapCellPathHistoryInfo_0 <- function(this) {
        return(this$geographicMapCellPathHistoryInfo)
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_getGeographicMapCellPathHistoryInfo_0", BasicAIProcessor.jvm_getGeographicMapCellPathHistoryInfo_0)

BasicAIProcessor.jvm_setGeographicMapCellPathHistoryInfo_1 <- function(this, geographicMapCellPathHistoryInfo) {
        this$geographicMapCellPathHistoryInfo <- geographicMapCellPathHistoryInfo
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_setGeographicMapCellPathHistoryInfo_1", BasicAIProcessor.jvm_setGeographicMapCellPathHistoryInfo_1)

BasicAIProcessor.jvm_getGeographicMapCellHistory_0 <- function(this) {
        return(this$geographicMapCellHistory)
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_getGeographicMapCellHistory_0", BasicAIProcessor.jvm_getGeographicMapCellHistory_0)

BasicAIProcessor.jvm_setGeographicMapCellHistory_1 <- function(this, geographicMapCellHistory) {
        this$geographicMapCellHistory <- geographicMapCellHistory
}
JR.defineMethod(BasicAIProcessor.jclass, "jm_setGeographicMapCellHistory_1", BasicAIProcessor.jvm_setGeographicMapCellHistory_1)



