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
# package org.allbinary.input.media.image.capture

CapturedImageWorkerResultsEvent.jclass <- JR.newClass("CapturedImageWorkerResultsEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(frame = NULL, bufferedImage = NULL), FALSE)
CapturedImageWorkerResultsEvent.jclinitDone <- FALSE
CapturedImageWorkerResultsEvent.jclinit <- function() {
    if (!CapturedImageWorkerResultsEvent.jclinitDone) {
        CapturedImageWorkerResultsEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CapturedImageWorkerResultsEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CapturedImageWorkerResultsEvent.jinit_3 <- function(this, anyType, frame, bufferedImage) {
        AllBinaryEventObject.jinit_1(this, anyType)
        CapturedImageWorkerResultsEvent.jfields(this)
        this$frame <- frame
        JR.send(this, "jm_setBufferedImage_1", bufferedImage)
    invisible(this)
}
CapturedImageWorkerResultsEvent.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CapturedImageWorkerResultsEvent.jclass); CapturedImageWorkerResultsEvent.jinit_3(this, jp1, jp2, jp3); this }

CapturedImageWorkerResultsEvent.jvm_getBufferedImage_0 <- function(this) {
        return(this$bufferedImage)
}
JR.defineMethod(CapturedImageWorkerResultsEvent.jclass, "jm_getBufferedImage_0", CapturedImageWorkerResultsEvent.jvm_getBufferedImage_0)

CapturedImageWorkerResultsEvent.jvm_setBufferedImage_1 <- function(this, bufferedImage) {
        this$bufferedImage <- bufferedImage
}
JR.defineMethod(CapturedImageWorkerResultsEvent.jclass, "jm_setBufferedImage_1", CapturedImageWorkerResultsEvent.jvm_setBufferedImage_1)

CapturedImageWorkerResultsEvent.jvm_getFrame_0 <- function(this) {
        return(this$frame)
}
JR.defineMethod(CapturedImageWorkerResultsEvent.jclass, "jm_getFrame_0", CapturedImageWorkerResultsEvent.jvm_getFrame_0)



