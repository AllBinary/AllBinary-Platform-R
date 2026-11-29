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
# package org.allbinary.android.input.motion.button

TouchButtonAndroidResources.jclass <- JR.newClass("TouchButtonAndroidResources", function() Init.jclass, function() list(),
    list(), FALSE)
TouchButtonAndroidResources.jclinitDone <- FALSE
TouchButtonAndroidResources.jclinit <- function() {
    if (!TouchButtonAndroidResources.jclinitDone) {
        TouchButtonAndroidResources.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonAndroidResources.jfields <- function(this) {
    invisible(NULL)
}
TouchButtonAndroidResources.jinit_0 <- function(this) {
    Init.jinit_0(this)
    TouchButtonAndroidResources.jfields(this)
    invisible(this)
}
TouchButtonAndroidResources.jnew_0 <- function() { this <- JR.newObject(TouchButtonAndroidResources.jclass); TouchButtonAndroidResources.jinit_0(this); this }

TouchButtonAndroidResources.jvm_init_0 <- function(this) {
        resourceUtil <- ResourceUtil.jm_getInstance_0()
        androidResources <- AndroidResources.jm_getInstance_0()
        RESOURCE_STRING_ARRAY <- JR.arrayOf(list(), TouchButtonBlankResource.jm_getInstance_0(), TouchButtonGenericActionResource.jm_getInstance_0(), TouchButtonStartResource.jm_getInstance_0(), TouchButtonUpResource.jm_getInstance_0(), TouchButtonDownResource.jm_getInstance_0(), TouchButtonTurnLeftResource.jm_getInstance_0(), TouchButtonTurnRightResource.jm_getInstance_0(), TouchButtonStrafeLeftResource.jm_getInstance_0(), TouchButtonStrafeRightResource.jm_getInstance_0())
        RESOURCE_ARRAY <- JR.newArray(0, JR.alength(RESOURCE_STRING_ARRAY))
        if (JR.get(CommonButtons.jm_getInstance_0(), "STANDARD_BUTTON_SIZE") == 128) {
            JR.aset(RESOURCE_ARRAY, 0, JR.get(JR.get(androidResources, "raw"), "touch_button_128_by_128"))
            JR.aset(RESOURCE_ARRAY, 1, JR.get(JR.get(androidResources, "raw"), "touch_button_generic_action_128_by_128"))
            JR.aset(RESOURCE_ARRAY, 2, JR.get(JR.get(androidResources, "raw"), "touch_button_start_128_by_128"))
            JR.aset(RESOURCE_ARRAY, 3, JR.get(JR.get(androidResources, "raw"), "touch_button_up_arrow_128_by_128"))
            JR.aset(RESOURCE_ARRAY, 4, JR.get(JR.get(androidResources, "raw"), "touch_button_down_arrow_128_by_128"))
            JR.aset(RESOURCE_ARRAY, 5, JR.get(JR.get(androidResources, "raw"), "touch_button_turn_left_arrow_128_by_128"))
            JR.aset(RESOURCE_ARRAY, 6, JR.get(JR.get(androidResources, "raw"), "touch_button_turn_right_arrow_128_by_128"))
            JR.aset(RESOURCE_ARRAY, 7, JR.get(JR.get(androidResources, "raw"), "touch_button_strafe_left_arrow_128_by_128"))
            JR.aset(RESOURCE_ARRAY, 8, JR.get(JR.get(androidResources, "raw"), "touch_button_strafe_right_arrow_128_by_128"))
            if (JR.send(JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0"), "jm_isOverScan_0")) {
                JR.send(resourceUtil, "jm_addResource_2", JR.get(JR.aget(RESOURCE_STRING_ARRAY, 2), "HINT"), Integer.jm_valueOf_1(JR.get(JR.get(androidResources, "raw"), "ouya_o")))
            }
        } else {
            JR.aset(RESOURCE_ARRAY, 0, JR.get(JR.get(androidResources, "raw"), "touch_button_64_by_64"))
            JR.aset(RESOURCE_ARRAY, 1, JR.get(JR.get(androidResources, "raw"), "touch_button_generic_action_64_by_64"))
            JR.aset(RESOURCE_ARRAY, 2, JR.get(JR.get(androidResources, "raw"), "touch_button_start_64_by_64"))
            JR.aset(RESOURCE_ARRAY, 3, JR.get(JR.get(androidResources, "raw"), "touch_button_up_arrow_64_by_64"))
            JR.aset(RESOURCE_ARRAY, 4, JR.get(JR.get(androidResources, "raw"), "touch_button_down_arrow_64_by_64"))
            JR.aset(RESOURCE_ARRAY, 5, JR.get(JR.get(androidResources, "raw"), "touch_button_turn_left_arrow_64_by_64"))
            JR.aset(RESOURCE_ARRAY, 6, JR.get(JR.get(androidResources, "raw"), "touch_button_turn_right_arrow_64_by_64"))
            JR.aset(RESOURCE_ARRAY, 7, JR.get(JR.get(androidResources, "raw"), "touch_button_strafe_left_arrow_64_by_64"))
            JR.aset(RESOURCE_ARRAY, 8, JR.get(JR.get(androidResources, "raw"), "touch_button_strafe_right_arrow_64_by_64"))
        }
        {
            index <- 0
            while (index < JR.alength(RESOURCE_ARRAY)) {
            JR.send(resourceUtil, "jm_addResource_2", JR.get(JR.aget(RESOURCE_STRING_ARRAY, index), "RESOURCE"), Integer.jm_valueOf_1(JR.aget(RESOURCE_ARRAY, index)))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(TouchButtonAndroidResources.jclass, "jm_init_0", TouchButtonAndroidResources.jvm_init_0)



