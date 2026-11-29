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
# package org.allbinary.logic.io.path

#Used to correct user input for paths
AbPathData.jclass <- JR.newClass("AbPathData", function() JObject.jclass, function() list(),
    list(EXTENSION_SEP = NULL, SEPARATORCHAR = 0, SEPARATOR = NULL), FALSE)
AbPathData.jcell_instance <- NULL
AbPathData.jclinitDone <- FALSE
AbPathData.jclinit <- function() {
    if (!AbPathData.jclinitDone) {
        AbPathData.jclinitDone <<- TRUE
        AbPathData.jcell_instance <<- AbPathData.jnew_0()
    }
    invisible(NULL)
}
AbPathData.jstatic_instance <- function() { AbPathData.jclinit(); AbPathData.jcell_instance }
AbPathData.jsetstatic_instance <- function(jvalue) { AbPathData.jclinit(); AbPathData.jcell_instance <<- jvalue; invisible(jvalue) }

AbPathData.jfields <- function(this) {
    this$EXTENSION_SEP <- JR.get(CommonSeps.jm_getInstance_0(), "PERIOD")
    this$SEPARATORCHAR <- utf8ToInt("/")
    this$SEPARATOR <- JR.get(CommonSeps.jm_getInstance_0(), "FORWARD_SLASH")
    invisible(NULL)
}

AbPathData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbPathData.jfields(this)
    invisible(this)
}
AbPathData.jnew_0 <- function() { this <- JR.newObject(AbPathData.jclass); AbPathData.jinit_0(this); this }

AbPathData.jm_getInstance_0 <- function() {
        return(AbPathData.jstatic_instance())
}

AbPathData.jvm_getExtensionIndex_1 <- function(this, filePath) {
        indexOfFileExtensionDelmiter <- JR.lastIndexOf(filePath, this$EXTENSION_SEP)
        indexOfLatDelimiter <- JR.lastIndexOf(filePath, this$SEPARATORCHAR)
        if (indexOfFileExtensionDelmiter < 0) {
            return(JR.i32(-1))
        }
        if (indexOfFileExtensionDelmiter < indexOfLatDelimiter) {
            return(JR.i32(-1))
        }
        return(indexOfFileExtensionDelmiter)
}
JR.defineMethod(AbPathData.jclass, "jm_getExtensionIndex_1", AbPathData.jvm_getExtensionIndex_1)

AbPathData.jvm_getExtensionWithDot_1 <- function(this, filePath) {
        indexOfFileExtensionDelmiter <- JR.send(this, "jm_getExtensionIndex_1", filePath)
        extension <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        if (indexOfFileExtensionDelmiter >= 0) {
            extension <- JR.substring(filePath, indexOfFileExtensionDelmiter)
        }
        return(extension)
}
JR.defineMethod(AbPathData.jclass, "jm_getExtensionWithDot_1", AbPathData.jvm_getExtensionWithDot_1)

AbPathData.jvm_getExtension_1 <- function(this, filePath) {
        indexOfFileExtensionDelmiter <- JR.send(this, "jm_getExtensionIndex_1", filePath)
        extension <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        if (indexOfFileExtensionDelmiter >= 0) {
            extension <- JR.substring(filePath, JR.i32(indexOfFileExtensionDelmiter + 1))
        }
        return(extension)
}
JR.defineMethod(AbPathData.jclass, "jm_getExtension_1", AbPathData.jvm_getExtension_1)

AbPathData.jvm_getNameFromPath_1 <- function(this, path) {
        endIndex <- JR.lastIndexOf(path, this$SEPARATORCHAR)
        if (endIndex < 0) {
            endIndex <- JR.lastIndexOf(path, JR.get(FilePathData.jm_getInstance_0(), "SEPARATORCHAR"))
        }
        if (endIndex < 0) {
            return(path)
        }
        if (JR.length(path) == JR.i32(endIndex + 1)) {
            categoryName <- JR.substring(path, 0, endIndex)
            return(JR.send(this, "jm_getNameFromPath_1", categoryName))
        } else {
            categoryName <- JR.substring(path, JR.i32(endIndex + 1))
            return(categoryName)
        }
}
JR.defineMethod(AbPathData.jclass, "jm_getNameFromPath_1", AbPathData.jvm_getNameFromPath_1)

AbPathData.jvm_removeNameFromPath_1 <- function(this, path) {
        endIndex <- JR.lastIndexOf(path, this$SEPARATORCHAR)
        if (endIndex < 0) {
            endIndex <- JR.lastIndexOf(path, JR.get(FilePathData.jm_getInstance_0(), "SEPARATORCHAR"))
        }
        if (endIndex < 0) {
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
        if (JR.length(path) == JR.i32(endIndex + 1)) {
            return(JR.send(this, "jm_removeNameFromPath_1", JR.substring(path, 0, JR.i32(endIndex - 1))))
        } else {
            pathWithoutName <- JR.substring(path, 0, endIndex)
            return(pathWithoutName)
        }
}
JR.defineMethod(AbPathData.jclass, "jm_removeNameFromPath_1", AbPathData.jvm_removeNameFromPath_1)



