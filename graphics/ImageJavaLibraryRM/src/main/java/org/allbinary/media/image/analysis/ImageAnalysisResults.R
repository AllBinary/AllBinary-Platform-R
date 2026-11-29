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
# package org.allbinary.media.image.analysis

ImageAnalysisResults.jclass <- JR.newClass("ImageAnalysisResults", function() JObject.jclass, function() list(),
    list(imageColorRangeResults = NULL, imageColorResults = NULL, averageAmbientLevel = 0), FALSE)
ImageAnalysisResults.jclinitDone <- FALSE
ImageAnalysisResults.jclinit <- function() {
    if (!ImageAnalysisResults.jclinitDone) {
        ImageAnalysisResults.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageAnalysisResults.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageAnalysisResults.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageAnalysisResults.jfields(this)
        this$imageColorRangeResults <- ImageColorRangeResults.jnew_0()
        this$imageColorResults <- ImageColorResults.jnew_0()
    invisible(this)
}
ImageAnalysisResults.jnew_0 <- function() { this <- JR.newObject(ImageAnalysisResults.jclass); ImageAnalysisResults.jinit_0(this); this }

ImageAnalysisResults.jvm_getImageColorRangeResults_0 <- function(this) {
        return(this$imageColorRangeResults)
}
JR.defineMethod(ImageAnalysisResults.jclass, "jm_getImageColorRangeResults_0", ImageAnalysisResults.jvm_getImageColorRangeResults_0)

ImageAnalysisResults.jvm_setImageColorRangeResults_1 <- function(this, imageColorRangeResults) {
        this$imageColorRangeResults <- imageColorRangeResults
}
JR.defineMethod(ImageAnalysisResults.jclass, "jm_setImageColorRangeResults_1", ImageAnalysisResults.jvm_setImageColorRangeResults_1)

ImageAnalysisResults.jvm_getAverageAmbientLevel_0 <- function(this) {
        return(this$averageAmbientLevel)
}
JR.defineMethod(ImageAnalysisResults.jclass, "jm_getAverageAmbientLevel_0", ImageAnalysisResults.jvm_getAverageAmbientLevel_0)

ImageAnalysisResults.jvm_setAverageAmbientLevel_1 <- function(this, averageAmbientLevel) {
        this$averageAmbientLevel <- averageAmbientLevel
}
JR.defineMethod(ImageAnalysisResults.jclass, "jm_setAverageAmbientLevel_1", ImageAnalysisResults.jvm_setAverageAmbientLevel_1)

ImageAnalysisResults.jvm_getImageColorResults_0 <- function(this) {
        return(this$imageColorResults)
}
JR.defineMethod(ImageAnalysisResults.jclass, "jm_getImageColorResults_0", ImageAnalysisResults.jvm_getImageColorResults_0)

ImageAnalysisResults.jvm_setImageColorResults_1 <- function(this, imageColorResults) {
        this$imageColorResults <- imageColorResults
}
JR.defineMethod(ImageAnalysisResults.jclass, "jm_setImageColorResults_1", ImageAnalysisResults.jvm_setImageColorResults_1)



