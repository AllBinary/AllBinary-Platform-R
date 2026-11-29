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
# package org.allbinary.logic.io.file.path

#Used to correct user input for paths
AbPathUtilOld.jclass <- JR.newClass("AbPathUtilOld", function() JObject.jclass, function() list(),
    list(logUtil = NULL, abPathData = NULL, filePathData = NULL), FALSE)
AbPathUtilOld.jcell_instance <- NULL
AbPathUtilOld.jcell_MIN <- 0
AbPathUtilOld.jclinitDone <- FALSE
AbPathUtilOld.jclinit <- function() {
    if (!AbPathUtilOld.jclinitDone) {
        AbPathUtilOld.jclinitDone <<- TRUE
        AbPathUtilOld.jcell_instance <<- AbPathUtilOld.jnew_0()
        AbPathUtilOld.jcell_MIN <<- 4
    }
    invisible(NULL)
}
AbPathUtilOld.jstatic_instance <- function() { AbPathUtilOld.jclinit(); AbPathUtilOld.jcell_instance }
AbPathUtilOld.jsetstatic_instance <- function(jvalue) { AbPathUtilOld.jclinit(); AbPathUtilOld.jcell_instance <<- jvalue; invisible(jvalue) }
AbPathUtilOld.jstatic_MIN <- function() { AbPathUtilOld.jclinit(); AbPathUtilOld.jcell_MIN }
AbPathUtilOld.jsetstatic_MIN <- function(jvalue) { AbPathUtilOld.jclinit(); AbPathUtilOld.jcell_MIN <<- jvalue; invisible(jvalue) }

AbPathUtilOld.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abPathData <- AbPathData.jm_getInstance_0()
    this$filePathData <- FilePathData.jm_getInstance_0()
    invisible(NULL)
}

AbPathUtilOld.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbPathUtilOld.jfields(this)
    invisible(this)
}
AbPathUtilOld.jnew_0 <- function() { this <- JR.newObject(AbPathUtilOld.jclass); AbPathUtilOld.jinit_0(this); this }

AbPathUtilOld.jm_getInstance_0 <- function() {
        return(AbPathUtilOld.jstatic_instance())
}

AbPathUtilOld.jvm_getExtension_1 <- function(this, jp1) {
}
JR.defineMethod(AbPathUtilOld.jclass, "jm_getExtension_1", AbPathUtilOld.jvm_getExtension_1)

AbPathUtilOld.jvm_getWithoutExtension_1 <- function(this, jp1) {
}
JR.defineMethod(AbPathUtilOld.jclass, "jm_getWithoutExtension_1", AbPathUtilOld.jvm_getWithoutExtension_1)

AbPathUtilOld.jvm_isValid_1 <- function(this, path) {
        if (JR.send(this, "jm_isValidStart_1", path)) {
            if (JR.send(this, "jm_isValidEnd_1", path)) {
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(AbPathUtilOld.jclass, "jm_isValid_1", AbPathUtilOld.jvm_isValid_1)

AbPathUtilOld.jvm_isValidStart_1 <- function(this, path) {
        if (JR.charAt(path, 0) == JR.get(this$abPathData, "SEPARATORCHAR")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(AbPathUtilOld.jclass, "jm_isValidStart_1", AbPathUtilOld.jvm_isValidStart_1)

AbPathUtilOld.jvm_isValidEnd_1 <- function(this, path) {
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", path)) {
            return(FALSE)
        }
        if (JR.charAt(path, JR.i32(JR.length(path) - 1)) == JR.get(this$abPathData, "SEPARATORCHAR")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(AbPathUtilOld.jclass, "jm_isValidEnd_1", AbPathUtilOld.jvm_isValidEnd_1)

AbPathUtilOld.jvm_adjustStart_1 <- function(this, path) {
        if (!JR.send(this, "jm_isValidStart_1", path)) {
            path <- JR.concat(JR.str(JR.get(this$abPathData, "SEPARATOR")), JR.str(path))
        }
        return(path)
}
JR.defineMethod(AbPathUtilOld.jclass, "jm_adjustStart_1", AbPathUtilOld.jvm_adjustStart_1)

AbPathUtilOld.jvm_adjustEnd_1 <- function(this, path) {
        if (!JR.send(this, "jm_isValidEnd_1", path)) {
            path <- JR.concat(JR.str(path), JR.str(JR.get(this$abPathData, "SEPARATOR")))
        }
        return(path)
}
JR.defineMethod(AbPathUtilOld.jclass, "jm_adjustEnd_1", AbPathUtilOld.jvm_adjustEnd_1)

AbPathUtilOld.jvm_adjust_1 <- function(this, path) {
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", path)) {
            return(JR.get(this$abPathData, "SEPARATOR"))
        }
        if (JR.indexOf(path, "\\") >= 0) {
            path <- JR.replace(path, 92, JR.get(this$abPathData, "SEPARATORCHAR"))
        }
        return(path)
}
JR.defineMethod(AbPathUtilOld.jclass, "jm_adjust_1", AbPathUtilOld.jvm_adjust_1)

AbPathUtilOld.jvm_getNameFromPath_1 <- function(this, categoryPath) {
        endIndex <- JR.lastIndexOf(categoryPath, JR.get(this$abPathData, "SEPARATOR"))
        if (endIndex < 0) {
            endIndex <- JR.lastIndexOf(categoryPath, JR.get(this$filePathData, "SEPARATORCHAR"))
        }
        if (endIndex < 0) {
            return(categoryPath)
        }
        if (JR.length(categoryPath) == JR.i32(endIndex + 1)) {
            categoryName <- JR.substring(categoryPath, 0, endIndex)
            return(JR.send(this, "jm_getNameFromPath_1", categoryName))
        } else {
            categoryName <- JR.substring(categoryPath, JR.i32(endIndex + 1))
            return(categoryName)
        }
}
JR.defineMethod(AbPathUtilOld.jclass, "jm_getNameFromPath_1", AbPathUtilOld.jvm_getNameFromPath_1)

AbPathUtilOld.jvm_removeNameFromPath_1 <- function(this, categoryPath) {
        endIndex <- JR.lastIndexOf(categoryPath, JR.get(this$abPathData, "SEPARATOR"))
        if (endIndex < 0) {
            endIndex <- JR.lastIndexOf(categoryPath, JR.get(this$filePathData, "SEPARATORCHAR"))
        }
        if (endIndex < 0) {
            return(AbPath.jm_createAbPath_0())
        }
        if (JR.length(categoryPath) == JR.i32(endIndex + 1)) {
            return(JR.send(this, "jm_removeNameFromPath_1", JR.substring(categoryPath, 0, JR.i32(endIndex - 1))))
        } else {
            categoryName <- JR.substring(categoryPath, 0, endIndex)
            return(AbPath.jnew_2(categoryName, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
        }
}
JR.defineMethod(AbPathUtilOld.jclass, "jm_removeNameFromPath_1", AbPathUtilOld.jvm_removeNameFromPath_1)



