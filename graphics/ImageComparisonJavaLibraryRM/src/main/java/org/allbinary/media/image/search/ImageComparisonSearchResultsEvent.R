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
# package org.allbinary.media.image.search

ImageComparisonSearchResultsEvent.jclass <- JR.newClass("ImageComparisonSearchResultsEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(imageComparisonSearch = NULL), FALSE)
ImageComparisonSearchResultsEvent.jclinitDone <- FALSE
ImageComparisonSearchResultsEvent.jclinit <- function() {
    if (!ImageComparisonSearchResultsEvent.jclinitDone) {
        ImageComparisonSearchResultsEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageComparisonSearchResultsEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ImageComparisonSearchResultsEvent.jinit_2 <- function(this, anyType, imageComparisonSearch) {
        AllBinaryEventObject.jinit_1(this, anyType)
        ImageComparisonSearchResultsEvent.jfields(this)
        JR.send(this, "jm_setImageComparisonSearch_1", imageComparisonSearch)
    invisible(this)
}
ImageComparisonSearchResultsEvent.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageComparisonSearchResultsEvent.jclass); ImageComparisonSearchResultsEvent.jinit_2(this, jp1, jp2); this }

ImageComparisonSearchResultsEvent.jvm_getImageComparisonSearch_0 <- function(this) {
        return(this$imageComparisonSearch)
}
JR.defineMethod(ImageComparisonSearchResultsEvent.jclass, "jm_getImageComparisonSearch_0", ImageComparisonSearchResultsEvent.jvm_getImageComparisonSearch_0)

ImageComparisonSearchResultsEvent.jvm_setImageComparisonSearch_1 <- function(this, imageComparisonSearch) {
        this$imageComparisonSearch <- imageComparisonSearch
}
JR.defineMethod(ImageComparisonSearchResultsEvent.jclass, "jm_setImageComparisonSearch_1", ImageComparisonSearchResultsEvent.jvm_setImageComparisonSearch_1)



