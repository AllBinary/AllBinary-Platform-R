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
# package org.allbinary.android.api1

ActivityFractureUtilAPI1.jclass <- JR.newClass("ActivityFractureUtilAPI1", function() ActivityFractureUtil.jclass, function() list(),
    list(), FALSE)
ActivityFractureUtilAPI1.jcell_instance <- NULL
ActivityFractureUtilAPI1.jclinitDone <- FALSE
ActivityFractureUtilAPI1.jclinit <- function() {
    if (!ActivityFractureUtilAPI1.jclinitDone) {
        ActivityFractureUtilAPI1.jclinitDone <<- TRUE
        ActivityFractureUtilAPI1.jcell_instance <<- ActivityFractureUtilAPI1.jnew_0()
    }
    invisible(NULL)
}
ActivityFractureUtilAPI1.jstatic_instance <- function() { ActivityFractureUtilAPI1.jclinit(); ActivityFractureUtilAPI1.jcell_instance }
ActivityFractureUtilAPI1.jsetstatic_instance <- function(jvalue) { ActivityFractureUtilAPI1.jclinit(); ActivityFractureUtilAPI1.jcell_instance <<- jvalue; invisible(jvalue) }

ActivityFractureUtilAPI1.jfields <- function(this) {
    invisible(NULL)
}
ActivityFractureUtilAPI1.jinit_0 <- function(this) {
    ActivityFractureUtil.jinit_0(this)
    ActivityFractureUtilAPI1.jfields(this)
    invisible(this)
}
ActivityFractureUtilAPI1.jnew_0 <- function() { this <- JR.newObject(ActivityFractureUtilAPI1.jclass); ActivityFractureUtilAPI1.jinit_0(this); this }

ActivityFractureUtilAPI1.jm_getInstance_0 <- function() {
        return(ActivityFractureUtilAPI1.jstatic_instance())
}

ActivityFractureUtilAPI1.jvm_process_1 <- function(this, activity) {
}
JR.defineMethod(ActivityFractureUtilAPI1.jclass, "jm_process_1", ActivityFractureUtilAPI1.jvm_process_1)

ActivityFractureUtilAPI1.jvm_setFullScreen_1 <- function(this, activity) {
        JR.send(JR.send(activity, "jm_getWindow_0"), "jm_setFlags_2", JR.get(WindowManager.jstatic_LayoutParams(), "FLAG_FULLSCREEN"), JR.get(WindowManager.jstatic_LayoutParams(), "FLAG_FULLSCREEN"))
}
JR.defineMethod(ActivityFractureUtilAPI1.jclass, "jm_setFullScreen_1", ActivityFractureUtilAPI1.jvm_setFullScreen_1)



