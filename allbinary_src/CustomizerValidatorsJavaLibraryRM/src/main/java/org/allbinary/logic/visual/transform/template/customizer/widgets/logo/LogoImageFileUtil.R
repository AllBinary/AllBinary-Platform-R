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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

LogoImageFileUtil.jclass <- JR.newClass("LogoImageFileUtil", function() JObject.jclass, function() list(),
    list(directory = NULL, fileName = NULL, imageFileAbPath = NULL), FALSE)
LogoImageFileUtil.jclinitDone <- FALSE
LogoImageFileUtil.jclinit <- function() {
    if (!LogoImageFileUtil.jclinitDone) {
        LogoImageFileUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LogoImageFileUtil.jfields <- function(this) {
    this$directory <- Directory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LogoImageFileUtil.jinit_2 <- function(this, imageAbPath, imageFile) {
    JObject.jinit_0(this)
    LogoImageFileUtil.jfields(this)
        this$fileName <- imageFile
        this$imageFileAbPath <- imageAbPath
    invisible(this)
}
LogoImageFileUtil.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(LogoImageFileUtil.jclass); LogoImageFileUtil.jinit_2(this, jp1, jp2); this }

LogoImageFileUtil.jvm_saveFiles_1 <- function(this, fileItem) {
        if (is.null(this$fileName)) {
            JR.throw(Exception.jnew_1("Image File Name Was Null"))
        }
        if (!JR.send(this$directory, "jm_create_1", this$imageFileAbPath)) {
            JR.throw(Exception.jnew_1("Unable to save file to non creatable directory"))
        }
        originalImageFile <- AbFile.jm_createAbFile_1(JR.concat(JR.str(JR.toString(this$imageFileAbPath)), JR.str(this$fileName)))
        JR.send(originalImageFile, "jm_createNewFile_0")
        JR.send(FileUtil.jm_getInstance_0(), "jm_write_2", ByteArrayInputStream.jnew_1(JR.send(fileItem, "jm_get_0")), originalImageFile)
}
JR.defineMethod(LogoImageFileUtil.jclass, "jm_saveFiles_1", LogoImageFileUtil.jvm_saveFiles_1)



