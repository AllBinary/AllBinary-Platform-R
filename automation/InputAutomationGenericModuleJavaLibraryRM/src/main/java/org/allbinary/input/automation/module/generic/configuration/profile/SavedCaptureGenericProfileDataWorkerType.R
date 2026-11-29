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
# package org.allbinary.input.automation.module.generic.configuration.profile

SavedCaptureGenericProfileDataWorkerType.jclass <- JR.newClass("SavedCaptureGenericProfileDataWorkerType", function() GenericProfileDataWorkerType.jclass, function() list(),
    list(path = NULL, lastFrame = 0), FALSE)
SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE <- NULL
SavedCaptureGenericProfileDataWorkerType.jclinitDone <- FALSE
SavedCaptureGenericProfileDataWorkerType.jclinit <- function() {
    if (!SavedCaptureGenericProfileDataWorkerType.jclinitDone) {
        SavedCaptureGenericProfileDataWorkerType.jclinitDone <<- TRUE
        SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE <<- SavedCaptureGenericProfileDataWorkerType.jnew_3(JR.concat("Saved ", JR.str(JR.send(InputImageType.jstatic_CAPTURE(), "jm_getName_0"))), "c:\\share\\captures\\2\\", 100)
    }
    invisible(NULL)
}
SavedCaptureGenericProfileDataWorkerType.jstatic_SAVED_CAPTURE <- function() { SavedCaptureGenericProfileDataWorkerType.jclinit(); SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE }
SavedCaptureGenericProfileDataWorkerType.jsetstatic_SAVED_CAPTURE <- function(jvalue) { SavedCaptureGenericProfileDataWorkerType.jclinit(); SavedCaptureGenericProfileDataWorkerType.jcell_SAVED_CAPTURE <<- jvalue; invisible(jvalue) }

SavedCaptureGenericProfileDataWorkerType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SavedCaptureGenericProfileDataWorkerType.jinit_3 <- function(this, name, path, lastFrame) {
        GenericProfileDataWorkerType.jinit_1(this, name)
        SavedCaptureGenericProfileDataWorkerType.jfields(this)
        JR.send(this, "jm_setPath_1", path)
        JR.send(this, "jm_setLastFrame_1", lastFrame)
    invisible(this)
}
SavedCaptureGenericProfileDataWorkerType.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(SavedCaptureGenericProfileDataWorkerType.jclass); SavedCaptureGenericProfileDataWorkerType.jinit_3(this, jp1, jp2, jp3); this }

SavedCaptureGenericProfileDataWorkerType.jvm_getPath_0 <- function(this) {
        return(this$path)
}
JR.defineMethod(SavedCaptureGenericProfileDataWorkerType.jclass, "jm_getPath_0", SavedCaptureGenericProfileDataWorkerType.jvm_getPath_0)

SavedCaptureGenericProfileDataWorkerType.jvm_setPath_1 <- function(this, path) {
        this$path <- path
}
JR.defineMethod(SavedCaptureGenericProfileDataWorkerType.jclass, "jm_setPath_1", SavedCaptureGenericProfileDataWorkerType.jvm_setPath_1)

SavedCaptureGenericProfileDataWorkerType.jvm_getLastFrame_0 <- function(this) {
        return(this$lastFrame)
}
JR.defineMethod(SavedCaptureGenericProfileDataWorkerType.jclass, "jm_getLastFrame_0", SavedCaptureGenericProfileDataWorkerType.jvm_getLastFrame_0)

SavedCaptureGenericProfileDataWorkerType.jvm_setLastFrame_1 <- function(this, lastFrame) {
        this$lastFrame <- lastFrame
}
JR.defineMethod(SavedCaptureGenericProfileDataWorkerType.jclass, "jm_setLastFrame_1", SavedCaptureGenericProfileDataWorkerType.jvm_setLastFrame_1)



