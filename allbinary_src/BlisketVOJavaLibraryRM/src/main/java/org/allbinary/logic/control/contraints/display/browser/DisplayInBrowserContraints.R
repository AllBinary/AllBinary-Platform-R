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
# package org.allbinary.logic.control.contraints.display.browser

DisplayInBrowserContraints.jclass <- JR.newClass("DisplayInBrowserContraints", function() JObject.jclass, function() list(DisplayInBrowserContraintsInterface.jclass),
    list(frameable = FALSE, mountable = FALSE, quickFrameable = FALSE, mountedLink = NULL), FALSE)
DisplayInBrowserContraints.jclinitDone <- FALSE
DisplayInBrowserContraints.jclinit <- function() {
    if (!DisplayInBrowserContraints.jclinitDone) {
        DisplayInBrowserContraints.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DisplayInBrowserContraints.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

DisplayInBrowserContraints.jinit_1 <- function(this, node) {
    JObject.jinit_0(this)
    DisplayInBrowserContraints.jfields(this)
    invisible(this)
}
DisplayInBrowserContraints.jnew_1 <- function(jp1) { this <- JR.newObject(DisplayInBrowserContraints.jclass); DisplayInBrowserContraints.jinit_1(this, jp1); this }

DisplayInBrowserContraints.jvm_isMountable_0 <- function(this) {
        return(this$mountable)
}
JR.defineMethod(DisplayInBrowserContraints.jclass, "jm_isMountable_0", DisplayInBrowserContraints.jvm_isMountable_0)

DisplayInBrowserContraints.jvm_setMountable_1 <- function(this, mountable) {
        this$mountable <- mountable
}
JR.defineMethod(DisplayInBrowserContraints.jclass, "jm_setMountable_1", DisplayInBrowserContraints.jvm_setMountable_1)

DisplayInBrowserContraints.jvm_isFrameable_0 <- function(this) {
        return(this$frameable)
}
JR.defineMethod(DisplayInBrowserContraints.jclass, "jm_isFrameable_0", DisplayInBrowserContraints.jvm_isFrameable_0)

DisplayInBrowserContraints.jvm_setFrameable_1 <- function(this, frameable) {
        this$frameable <- frameable
}
JR.defineMethod(DisplayInBrowserContraints.jclass, "jm_setFrameable_1", DisplayInBrowserContraints.jvm_setFrameable_1)

DisplayInBrowserContraints.jvm_isQuickFrameable_0 <- function(this) {
        return(this$quickFrameable)
}
JR.defineMethod(DisplayInBrowserContraints.jclass, "jm_isQuickFrameable_0", DisplayInBrowserContraints.jvm_isQuickFrameable_0)

DisplayInBrowserContraints.jvm_setQuickFrameable_1 <- function(this, quickFrameable) {
        this$quickFrameable <- quickFrameable
}
JR.defineMethod(DisplayInBrowserContraints.jclass, "jm_setQuickFrameable_1", DisplayInBrowserContraints.jvm_setQuickFrameable_1)

DisplayInBrowserContraints.jvm_getMountedLink_0 <- function(this) {
        return(this$mountedLink)
}
JR.defineMethod(DisplayInBrowserContraints.jclass, "jm_getMountedLink_0", DisplayInBrowserContraints.jvm_getMountedLink_0)

DisplayInBrowserContraints.jvm_setMountedLink_1 <- function(this, mountedLink) {
        this$mountedLink <- mountedLink
}
JR.defineMethod(DisplayInBrowserContraints.jclass, "jm_setMountedLink_1", DisplayInBrowserContraints.jvm_setMountedLink_1)



