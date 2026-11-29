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
# package org.allbinary.input.automation.module.generic

GenericProfileCaptureWorkerFactory.jclass <- JR.newClass("GenericProfileCaptureWorkerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericProfileCaptureWorkerFactory.jclinitDone <- FALSE
GenericProfileCaptureWorkerFactory.jclinit <- function() {
    if (!GenericProfileCaptureWorkerFactory.jclinitDone) {
        GenericProfileCaptureWorkerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericProfileCaptureWorkerFactory.jfields <- function(this) {
    invisible(NULL)
}

GenericProfileCaptureWorkerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericProfileCaptureWorkerFactory.jfields(this)
    invisible(this)
}
GenericProfileCaptureWorkerFactory.jnew_0 <- function() { this <- JR.newObject(GenericProfileCaptureWorkerFactory.jclass); GenericProfileCaptureWorkerFactory.jinit_0(this); this }

GenericProfileCaptureWorkerFactory.jm_getInstance_1 <- function(genericProfile) {
        vector <- JR.send(genericProfile, "jm_getGenericProfileDataWorkerTypeVector_0")
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            genericProfileDataWorkerType <- JR.send(vector, "jm_get_1", index)
            if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE())) {
                return(ScreenCaptureImagesWorker.jnew_0())
            } else if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE())) {
                return(SavedCaptureImagesWorker.jnew_1(genericProfileDataWorkerType))
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.throw(Exception.jnew_1("No CaptureWorkerInterface specified in GenericProfile"))
}



