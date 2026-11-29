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
# package org.allbinary.android.api19

ActivityFractureUtilAPI19.jclass <- JR.newClass("ActivityFractureUtilAPI19", function() ActivityFractureUtilAPI5.jclass, function() list(),
    list(), FALSE)
ActivityFractureUtilAPI19.jcell_instance19 <- NULL
ActivityFractureUtilAPI19.jclinitDone <- FALSE
ActivityFractureUtilAPI19.jclinit <- function() {
    if (!ActivityFractureUtilAPI19.jclinitDone) {
        ActivityFractureUtilAPI19.jclinitDone <<- TRUE
        ActivityFractureUtilAPI19.jcell_instance19 <<- ActivityFractureUtilAPI19.jnew_0()
    }
    invisible(NULL)
}
ActivityFractureUtilAPI19.jstatic_instance19 <- function() { ActivityFractureUtilAPI19.jclinit(); ActivityFractureUtilAPI19.jcell_instance19 }
ActivityFractureUtilAPI19.jsetstatic_instance19 <- function(jvalue) { ActivityFractureUtilAPI19.jclinit(); ActivityFractureUtilAPI19.jcell_instance19 <<- jvalue; invisible(jvalue) }

ActivityFractureUtilAPI19.jfields <- function(this) {
    invisible(NULL)
}
ActivityFractureUtilAPI19.jinit_0 <- function(this) {
    ActivityFractureUtilAPI5.jinit_0(this)
    ActivityFractureUtilAPI19.jfields(this)
    invisible(this)
}
ActivityFractureUtilAPI19.jnew_0 <- function() { this <- JR.newObject(ActivityFractureUtilAPI19.jclass); ActivityFractureUtilAPI19.jinit_0(this); this }

ActivityFractureUtilAPI19.jm_getInstance_0 <- function() {
        return(ActivityFractureUtilAPI19.jstatic_instance19())
}

ActivityFractureUtilAPI19.jvm_setFullScreen_1 <- function(this, activity) {
        decorView <- JR.send(JR.send(activity, "jm_getWindow_0"), "jm_getDecorView_0")
        visibility <- JR.bor(JR.bor(View.jstatic_SYSTEM_UI_FLAG_IMMERSIVE_STICKY(), View.jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION()), View.jstatic_SYSTEM_UI_FLAG_FULLSCREEN())
        JR.send(decorView, "jm_setSystemUiVisibility_1", visibility)
}
JR.defineMethod(ActivityFractureUtilAPI19.jclass, "jm_setFullScreen_1", ActivityFractureUtilAPI19.jvm_setFullScreen_1)



