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
PathUtil.jclass <- JR.newClass("PathUtil", function() JObject.jclass, function() list(),
    list(abPathData = NULL, filePathData = NULL), FALSE)
PathUtil.jcell_instance <- NULL
PathUtil.jclinitDone <- FALSE
PathUtil.jclinit <- function() {
    if (!PathUtil.jclinitDone) {
        PathUtil.jclinitDone <<- TRUE
        PathUtil.jcell_instance <<- PathUtil.jnew_0()
    }
    invisible(NULL)
}
PathUtil.jstatic_instance <- function() { PathUtil.jclinit(); PathUtil.jcell_instance }
PathUtil.jsetstatic_instance <- function(jvalue) { PathUtil.jclinit(); PathUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PathUtil.jfields <- function(this) {
    this$abPathData <- AbPathData.jm_getInstance_0()
    this$filePathData <- FilePathData.jm_getInstance_0()
    invisible(NULL)
}

PathUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PathUtil.jfields(this)
    invisible(this)
}
PathUtil.jnew_0 <- function() { this <- JR.newObject(PathUtil.jclass); PathUtil.jinit_0(this); this }

PathUtil.jm_getInstance_0 <- function() {
        return(PathUtil.jstatic_instance())
}

PathUtil.jvm_getExtensionWithAbFilePath_1 <- function(this, abFilePath) {
        return(JR.send(this$abPathData, "jm_getExtension_1", JR.toString(abFilePath)))
}
JR.defineMethod(PathUtil.jclass, "jm_getExtensionWithAbFilePath_1", PathUtil.jvm_getExtensionWithAbFilePath_1)

PathUtil.jvm_getExtensionWithAbPath_1 <- function(this, abPath) {
        return(JR.send(this$abPathData, "jm_getExtension_1", JR.toString(abPath)))
}
JR.defineMethod(PathUtil.jclass, "jm_getExtensionWithAbPath_1", PathUtil.jvm_getExtensionWithAbPath_1)

PathUtil.jvm_getWithoutExtensionWithAbFilePath_1 <- function(this, abFilePath) {
        return(JR.send(this, "jm_getWithoutExtension_1", JR.toString(abFilePath)))
}
JR.defineMethod(PathUtil.jclass, "jm_getWithoutExtensionWithAbFilePath_1", PathUtil.jvm_getWithoutExtensionWithAbFilePath_1)

PathUtil.jvm_getWithoutExtensionWithAbPath_1 <- function(this, abPath) {
        return(JR.send(this, "jm_getWithoutExtension_1", JR.toString(abPath)))
}
JR.defineMethod(PathUtil.jclass, "jm_getWithoutExtensionWithAbPath_1", PathUtil.jvm_getWithoutExtensionWithAbPath_1)

PathUtil.jvm_getWithoutExtension_1 <- function(this, filePath) {
        indexOfFileExtensionDelmiter <- JR.send(this$abPathData, "jm_getExtensionIndex_1", filePath)
        pathWithoutExtension <- filePath
        if (indexOfFileExtensionDelmiter >= 0) {
            pathWithoutExtension <- JR.substring(filePath, 0, indexOfFileExtensionDelmiter)
        }
        return(pathWithoutExtension)
}
JR.defineMethod(PathUtil.jclass, "jm_getWithoutExtension_1", PathUtil.jvm_getWithoutExtension_1)

PathUtil.jvm_isValid_1 <- function(this, path) {
        if (JR.send(this, "jm_isValidStart_1", path)) {
            if (JR.send(this, "jm_isValidEnd_1", path)) {
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(PathUtil.jclass, "jm_isValid_1", PathUtil.jvm_isValid_1)

PathUtil.jvm_isValidStart_1 <- function(this, path) {
        if (JR.same(JR.charAt(path, 0), JR.get(this$abPathData, "SEPARATORCHAR")) || JR.same(JR.charAt(path, 0), utf8ToInt("."))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(PathUtil.jclass, "jm_isValidStart_1", PathUtil.jvm_isValidStart_1)

PathUtil.jvm_isValidEnd_1 <- function(this, path) {
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", path)) {
            return(FALSE)
        }
        if (JR.same(JR.charAt(path, JR.i32(JR.length(path) - 1)), JR.get(this$abPathData, "SEPARATORCHAR"))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(PathUtil.jclass, "jm_isValidEnd_1", PathUtil.jvm_isValidEnd_1)

PathUtil.jvm_adjustStart_1 <- function(this, path) {
        if (!JR.send(this, "jm_isValidStart_1", path)) {
            path <- JR.concat(JR.str(JR.get(this$abPathData, "SEPARATOR")), JR.str(path))
        }
        return(path)
}
JR.defineMethod(PathUtil.jclass, "jm_adjustStart_1", PathUtil.jvm_adjustStart_1)

PathUtil.jvm_adjustEnd_1 <- function(this, path) {
        if (!JR.send(this, "jm_isValidEnd_1", path)) {
            path <- JR.concat(JR.str(path), JR.str(JR.get(this$abPathData, "SEPARATOR")))
        }
        return(path)
}
JR.defineMethod(PathUtil.jclass, "jm_adjustEnd_1", PathUtil.jvm_adjustEnd_1)

PathUtil.jvm_adjust_1 <- function(this, path) {
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", path)) {
            return(JR.get(this$abPathData, "SEPARATOR"))
        }
        if (JR.indexOf(path, "\\") >= 0) {
            path <- JR.replace(path, 92, JR.get(this$abPathData, "SEPARATORCHAR"))
        }
        return(path)
}
JR.defineMethod(PathUtil.jclass, "jm_adjust_1", PathUtil.jvm_adjust_1)

PathUtil.jvm_removeNameFromPath_1 <- function(this, path) {
        endIndex <- JR.lastIndexOf(path, JR.get(this$abPathData, "SEPARATOR"))
        if (endIndex < 0) {
            endIndex <- JR.lastIndexOf(path, JR.get(this$filePathData, "SEPARATORCHAR"))
        }
        if (endIndex < 0) {
            return(AbPath.jm_createAbPath_0())
        }
        if (JR.length(path) == JR.i32(endIndex + 1)) {
            return(JR.send(this, "jm_removeNameFromPath_1", JR.substring(path, 0, JR.i32(endIndex - 1))))
        } else {
            pathWithoutName <- JR.substring(path, 0, endIndex)
            return(AbPath.jnew_2(pathWithoutName, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
        }
}
JR.defineMethod(PathUtil.jclass, "jm_removeNameFromPath_1", PathUtil.jvm_removeNameFromPath_1)



