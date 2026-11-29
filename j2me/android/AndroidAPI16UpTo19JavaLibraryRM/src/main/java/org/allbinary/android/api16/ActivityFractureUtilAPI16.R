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
# package org.allbinary.android.api16

ActivityFractureUtilAPI16.jclass <- JR.newClass("ActivityFractureUtilAPI16", function() ActivityFractureUtilAPI5.jclass, function() list(),
    list(), FALSE)
ActivityFractureUtilAPI16.jcell_instance16 <- NULL
ActivityFractureUtilAPI16.jclinitDone <- FALSE
ActivityFractureUtilAPI16.jclinit <- function() {
    if (!ActivityFractureUtilAPI16.jclinitDone) {
        ActivityFractureUtilAPI16.jclinitDone <<- TRUE
        ActivityFractureUtilAPI16.jcell_instance16 <<- ActivityFractureUtilAPI16.jnew_0()
    }
    invisible(NULL)
}
ActivityFractureUtilAPI16.jstatic_instance16 <- function() { ActivityFractureUtilAPI16.jclinit(); ActivityFractureUtilAPI16.jcell_instance16 }
ActivityFractureUtilAPI16.jsetstatic_instance16 <- function(jvalue) { ActivityFractureUtilAPI16.jclinit(); ActivityFractureUtilAPI16.jcell_instance16 <<- jvalue; invisible(jvalue) }

ActivityFractureUtilAPI16.jfields <- function(this) {
    invisible(NULL)
}
ActivityFractureUtilAPI16.jinit_0 <- function(this) {
    ActivityFractureUtilAPI5.jinit_0(this)
    ActivityFractureUtilAPI16.jfields(this)
    invisible(this)
}
ActivityFractureUtilAPI16.jnew_0 <- function() { this <- JR.newObject(ActivityFractureUtilAPI16.jclass); ActivityFractureUtilAPI16.jinit_0(this); this }

ActivityFractureUtilAPI16.jm_getInstance_0 <- function() {
        return(ActivityFractureUtilAPI16.jstatic_instance16())
}

ActivityFractureUtilAPI16.jvm_setFullScreen_1 <- function(this, activity) {
        decorView <- JR.send(JR.send(activity, "jm_getWindow_0"), "jm_getDecorView_0")
        visibility <- JR.bor(View.jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION(), View.jstatic_SYSTEM_UI_FLAG_FULLSCREEN())
        JR.send(decorView, "jm_setSystemUiVisibility_1", visibility)
}
JR.defineMethod(ActivityFractureUtilAPI16.jclass, "jm_setFullScreen_1", ActivityFractureUtilAPI16.jvm_setFullScreen_1)



