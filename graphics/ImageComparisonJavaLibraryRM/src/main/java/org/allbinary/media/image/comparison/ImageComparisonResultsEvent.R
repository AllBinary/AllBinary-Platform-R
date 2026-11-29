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
# package org.allbinary.media.image.comparison

ImageComparisonResultsEvent.jclass <- JR.newClass("ImageComparisonResultsEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(imageComparisonResult = NULL), FALSE)
ImageComparisonResultsEvent.jclinitDone <- FALSE
ImageComparisonResultsEvent.jclinit <- function() {
    if (!ImageComparisonResultsEvent.jclinitDone) {
        ImageComparisonResultsEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageComparisonResultsEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ImageComparisonResultsEvent.jinit_2 <- function(this, anyType, imageComparisonInfo) {
        AllBinaryEventObject.jinit_1(this, anyType)
        ImageComparisonResultsEvent.jfields(this)
        JR.send(this, "jm_setImageComparisonResult_1", imageComparisonInfo)
    invisible(this)
}
ImageComparisonResultsEvent.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageComparisonResultsEvent.jclass); ImageComparisonResultsEvent.jinit_2(this, jp1, jp2); this }

ImageComparisonResultsEvent.jvm_getImageComparisonResult_0 <- function(this) {
        return(this$imageComparisonResult)
}
JR.defineMethod(ImageComparisonResultsEvent.jclass, "jm_getImageComparisonResult_0", ImageComparisonResultsEvent.jvm_getImageComparisonResult_0)

ImageComparisonResultsEvent.jvm_setImageComparisonResult_1 <- function(this, imageComparisonResult) {
        this$imageComparisonResult <- imageComparisonResult
}
JR.defineMethod(ImageComparisonResultsEvent.jclass, "jm_setImageComparisonResult_1", ImageComparisonResultsEvent.jvm_setImageComparisonResult_1)



