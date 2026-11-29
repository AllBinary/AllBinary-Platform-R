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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

ImageActionScriptOutputProcessor.jclass <- JR.newClass("ImageActionScriptOutputProcessor", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ImageActionScriptOutputProcessor.jclinitDone <- FALSE
ImageActionScriptOutputProcessor.jclinit <- function() {
    if (!ImageActionScriptOutputProcessor.jclinitDone) {
        ImageActionScriptOutputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageActionScriptOutputProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ImageActionScriptOutputProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageActionScriptOutputProcessor.jfields(this)
    invisible(this)
}
ImageActionScriptOutputProcessor.jnew_0 <- function() { this <- JR.newObject(ImageActionScriptOutputProcessor.jclass); ImageActionScriptOutputProcessor.jinit_0(this); this }

ImageActionScriptOutputProcessor.jm_process_2 <- function(imageActionScriptOutputInterface, frame) {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(logUtil, "jm_putF_3", JR.concat("Start - Processing at: ", JR.str(JR.toString(imageActionScriptOutputInterface))), "ImageActionScriptOutputProcessor", JR.get(commonStrings, "PROCESS"))
        imageTypes <- JR.send(imageActionScriptOutputInterface, "jm_getImageTypes_0")
        vector <- JR.send(imageTypes, "jm_getVector_0")
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            imageType <- JR.send(vector, "jm_get_1", index)
            imageIOInterface <- InputImageIOInterfaceFactory.jm_getInstance_1(imageType)
            JR.send(imageIOInterface, "jm_save_1", frame)
                index <- JR.i32(index + 1)
            }
        }
}



