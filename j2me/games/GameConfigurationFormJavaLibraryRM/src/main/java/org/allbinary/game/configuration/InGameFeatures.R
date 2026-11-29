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
# package org.allbinary.game.configuration

InGameFeatures.jclass <- JR.newClass("InGameFeatures", function() Init.jclass, function() list(),
    list(), FALSE)
InGameFeatures.jclinitDone <- FALSE
InGameFeatures.jclinit <- function() {
    if (!InGameFeatures.jclinitDone) {
        InGameFeatures.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InGameFeatures.jfields <- function(this) {
    invisible(NULL)
}
InGameFeatures.jinit_0 <- function(this) {
    Init.jinit_0(this)
    InGameFeatures.jfields(this)
    invisible(this)
}
InGameFeatures.jnew_0 <- function() { this <- JR.newObject(InGameFeatures.jclass); InGameFeatures.jinit_0(this); this }

InGameFeatures.jvm_init_0 <- function(this) {
        LABEL <- "Screen Buttons"
        orientationData <- OrientationData.jm_getInstance_0()
        exclusiveOrientationSensorVector <- JR.send(JR.send(GameFeatureChoiceGroups.jm_getExclusiveInstance_0(), "jm_get_0"), "jm_get_1", JR.get(orientationData, "ORIENTATION_SENSOR_INPUT"))
        inGameFeatureChoiceGroups <- InGameFeatureChoiceGroups.jm_getExclusiveInstance_0()
        if (!is.null(exclusiveOrientationSensorVector)) {
            inGameExclusiveOrientationSensorVectorCanBeNull <- JR.send(JR.send(inGameFeatureChoiceGroups, "jm_get_0"), "jm_get_1", JR.get(orientationData, "ORIENTATION_SENSOR_INPUT"))
            if (is.null(inGameExclusiveOrientationSensorVectorCanBeNull)) {
                JR.send(this, "jm_addToInGameMenu_0")
            } else {
                inGameExclusiveOrientationSensorVector <- inGameExclusiveOrientationSensorVectorCanBeNull
                if (JR.send(inGameExclusiveOrientationSensorVector, "jm_size_0") == 0) {
                    JR.send(this, "jm_addToInGameMenu_0")
                }
            }
        }
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(TouchFeatureFactory.jm_getInstance_0(), "SHOW_SCREEN_BUTTONS")) || JR.send(features, "jm_isFeature_1", JR.get(TouchFeatureFactory.jm_getInstance_0(), "AUTO_HIDE_SHOW_SCREEN_BUTTONS")) || JR.send(features, "jm_isFeature_1", JR.get(TouchFeatureFactory.jm_getInstance_0(), "HIDE_SCREEN_BUTTONS"))) {
            exclusiveScreenButtonsVector <- BasicArrayListD.jnew_0()
            touchFeatureFactory <- TouchFeatureFactory.jm_getInstance_0()
            JR.send(exclusiveScreenButtonsVector, "jm_add_1", JR.get(touchFeatureFactory, "AUTO_HIDE_SHOW_SCREEN_BUTTONS"))
            JR.send(exclusiveScreenButtonsVector, "jm_add_1", JR.get(touchFeatureFactory, "SHOW_SCREEN_BUTTONS"))
            JR.send(exclusiveScreenButtonsVector, "jm_add_1", JR.get(touchFeatureFactory, "HIDE_SCREEN_BUTTONS"))
            JR.send(inGameFeatureChoiceGroups, "jm_add_2", LABEL, exclusiveScreenButtonsVector)
        }
}
JR.defineMethod(InGameFeatures.jclass, "jm_init_0", InGameFeatures.jvm_init_0)

InGameFeatures.jvm_addToInGameMenu_0 <- function(this) {
        orientationData <- OrientationData.jm_getInstance_0()
        inGameExclusiveOrientationSensorVector <- BasicArrayListD.jnew_0()
        JR.send(inGameExclusiveOrientationSensorVector, "jm_add_1", JR.get(SensorFeatureFactory.jm_getInstance_0(), "ORIENTATION_SENSORS"))
        JR.send(inGameExclusiveOrientationSensorVector, "jm_add_1", JR.get(SensorFeatureFactory.jm_getInstance_0(), "NO_ORIENTATION"))
        JR.send(InGameFeatureChoiceGroups.jm_getExclusiveInstance_0(), "jm_add_2", JR.get(orientationData, "ORIENTATION_SENSOR_INPUT"), inGameExclusiveOrientationSensorVector)
}
JR.defineMethod(InGameFeatures.jclass, "jm_addToInGameMenu_0", InGameFeatures.jvm_addToInGameMenu_0)

InGameFeatures.jvm_isAny_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        touchFeatureFactory <- TouchFeatureFactory.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(touchFeatureFactory, "SHOW_SCREEN_BUTTONS")) || JR.send(features, "jm_isFeature_1", JR.get(touchFeatureFactory, "AUTO_HIDE_SHOW_SCREEN_BUTTONS")) || JR.send(features, "jm_isFeature_1", JR.get(touchFeatureFactory, "HIDE_SCREEN_BUTTONS"))) {
            return(TRUE)
        }
        exclusiveOrientationSensorVector <- JR.send(JR.send(GameFeatureChoiceGroups.jm_getExclusiveInstance_0(), "jm_get_0"), "jm_get_1", JR.get(OrientationData.jm_getInstance_0(), "ORIENTATION_SENSOR_INPUT"))
        if (!is.null(exclusiveOrientationSensorVector)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(InGameFeatures.jclass, "jm_isAny_0", InGameFeatures.jvm_isAny_0)



