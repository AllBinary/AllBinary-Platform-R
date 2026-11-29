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
# package org.allbinary.android.api30

ActivityFractureUtilAPI30.jclass <- JR.newClass("ActivityFractureUtilAPI30", function() ActivityFractureUtilAPI5.jclass, function() list(),
    list(), FALSE)
ActivityFractureUtilAPI30.jcell_instance30 <- NULL
ActivityFractureUtilAPI30.jclinitDone <- FALSE
ActivityFractureUtilAPI30.jclinit <- function() {
    if (!ActivityFractureUtilAPI30.jclinitDone) {
        ActivityFractureUtilAPI30.jclinitDone <<- TRUE
        ActivityFractureUtilAPI30.jcell_instance30 <<- ActivityFractureUtilAPI30.jnew_0()
    }
    invisible(NULL)
}
ActivityFractureUtilAPI30.jstatic_instance30 <- function() { ActivityFractureUtilAPI30.jclinit(); ActivityFractureUtilAPI30.jcell_instance30 }
ActivityFractureUtilAPI30.jsetstatic_instance30 <- function(jvalue) { ActivityFractureUtilAPI30.jclinit(); ActivityFractureUtilAPI30.jcell_instance30 <<- jvalue; invisible(jvalue) }

ActivityFractureUtilAPI30.jfields <- function(this) {
    invisible(NULL)
}
ActivityFractureUtilAPI30.jinit_0 <- function(this) {
    ActivityFractureUtilAPI5.jinit_0(this)
    ActivityFractureUtilAPI30.jfields(this)
    invisible(this)
}
ActivityFractureUtilAPI30.jnew_0 <- function() { this <- JR.newObject(ActivityFractureUtilAPI30.jclass); ActivityFractureUtilAPI30.jinit_0(this); this }

ActivityFractureUtilAPI30.jm_getInstance_0 <- function() {
        return(ActivityFractureUtilAPI30.jstatic_instance30())
}

ActivityFractureUtilAPI30.jvm_setFullScreen_1 <- function(this, activity) {
        window <- JR.send(activity, "jm_getWindow_0")
        windowInsetsController <- WindowCompat.jm_getInsetsController_2(window, JR.send(window, "jm_getDecorView_0"))
        JR.send(windowInsetsController, "jm_hide_1", JR.send(WindowInsetsCompat.jstatic_Type(), "jm_systemBars_0"))
        JR.send(windowInsetsController, "jm_setSystemBarsBehavior_1", WindowInsetsControllerCompat.jstatic_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE())
}
JR.defineMethod(ActivityFractureUtilAPI30.jclass, "jm_setFullScreen_1", ActivityFractureUtilAPI30.jvm_setFullScreen_1)



