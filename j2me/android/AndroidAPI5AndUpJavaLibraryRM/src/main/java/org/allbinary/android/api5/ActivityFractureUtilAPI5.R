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
# package org.allbinary.android.api5

ActivityFractureUtilAPI5.jclass <- JR.newClass("ActivityFractureUtilAPI5", function() ActivityFractureUtilAPI1.jclass, function() list(),
    list(FEATURE_TOUCHSCREEN_MULTITOUCH = NULL, FEATURE_TOUCHSCREEN = NULL, FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = NULL), FALSE)
ActivityFractureUtilAPI5.jcell_instance5 <- NULL
ActivityFractureUtilAPI5.jclinitDone <- FALSE
ActivityFractureUtilAPI5.jclinit <- function() {
    if (!ActivityFractureUtilAPI5.jclinitDone) {
        ActivityFractureUtilAPI5.jclinitDone <<- TRUE
        ActivityFractureUtilAPI5.jcell_instance5 <<- ActivityFractureUtilAPI5.jnew_0()
    }
    invisible(NULL)
}
ActivityFractureUtilAPI5.jstatic_instance5 <- function() { ActivityFractureUtilAPI5.jclinit(); ActivityFractureUtilAPI5.jcell_instance5 }
ActivityFractureUtilAPI5.jsetstatic_instance5 <- function(jvalue) { ActivityFractureUtilAPI5.jclinit(); ActivityFractureUtilAPI5.jcell_instance5 <<- jvalue; invisible(jvalue) }

ActivityFractureUtilAPI5.jfields <- function(this) {
    this$FEATURE_TOUCHSCREEN_MULTITOUCH <- "android.hardware.touchscreen.multitouch"
    this$FEATURE_TOUCHSCREEN <- "android.hardware.touchscreen"
    this$FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT <- "android.hardware.touchscreen.multitouch.distinct"
    invisible(NULL)
}
ActivityFractureUtilAPI5.jinit_0 <- function(this) {
    ActivityFractureUtilAPI1.jinit_0(this)
    ActivityFractureUtilAPI5.jfields(this)
    invisible(this)
}
ActivityFractureUtilAPI5.jnew_0 <- function() { this <- JR.newObject(ActivityFractureUtilAPI5.jclass); ActivityFractureUtilAPI5.jinit_0(this); this }

ActivityFractureUtilAPI5.jm_getInstance_0 <- function() {
        return(ActivityFractureUtilAPI5.jstatic_instance5())
}

ActivityFractureUtilAPI5.jvm_process_1 <- function(this, activity) {
        touchScreenFactory <- TouchScreenFactory.jm_getInstance_0()
        touchScreenTypeFactory <- TouchScreenTypeFactory.jm_getInstance_0()
        JR.send(touchScreenFactory, "jm_setTouch_1", JR.send(this, "jm_isTouch_1", activity))
        JR.send(touchScreenFactory, "jm_setMultiTouch_1", JR.send(this, "jm_isMultiTouch_1", activity))
        JR.send(touchScreenFactory, "jm_setMultiTouchDistinct_1", JR.send(this, "jm_isMultiTouchDistinct_1", activity))
        JR.send(touchScreenTypeFactory, "jm_update_1", activity)
        commonStrings <- CommonStrings.jm_getInstance_0()
        PreLogUtil.jm_put_3(JR.toString(touchScreenFactory), this, JR.get(commonStrings, "PROCESS"))
}
JR.defineMethod(ActivityFractureUtilAPI5.jclass, "jm_process_1", ActivityFractureUtilAPI5.jvm_process_1)

ActivityFractureUtilAPI5.jvm_isTouch_1 <- function(this, activity) {
        return(JR.send(this, "jm_isFeature_2", activity, this$FEATURE_TOUCHSCREEN))
}
JR.defineMethod(ActivityFractureUtilAPI5.jclass, "jm_isTouch_1", ActivityFractureUtilAPI5.jvm_isTouch_1)

ActivityFractureUtilAPI5.jvm_isMultiTouch_1 <- function(this, activity) {
        return(JR.send(this, "jm_isFeature_2", activity, this$FEATURE_TOUCHSCREEN_MULTITOUCH))
}
JR.defineMethod(ActivityFractureUtilAPI5.jclass, "jm_isMultiTouch_1", ActivityFractureUtilAPI5.jvm_isMultiTouch_1)

ActivityFractureUtilAPI5.jvm_isMultiTouchDistinct_1 <- function(this, activity) {
        return(JR.send(this, "jm_isFeature_2", activity, this$FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT))
}
JR.defineMethod(ActivityFractureUtilAPI5.jclass, "jm_isMultiTouchDistinct_1", ActivityFractureUtilAPI5.jvm_isMultiTouchDistinct_1)

ActivityFractureUtilAPI5.jvm_isFeature_2 <- function(this, activity, property) {
        return(JR.send(JR.send(activity, "jm_getPackageManager_0"), "jm_hasSystemFeature_1", property))
}
JR.defineMethod(ActivityFractureUtilAPI5.jclass, "jm_isFeature_2", ActivityFractureUtilAPI5.jvm_isFeature_2)



