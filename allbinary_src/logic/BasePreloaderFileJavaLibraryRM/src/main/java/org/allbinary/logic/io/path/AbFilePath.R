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

AbFilePath.jclass <- JR.newClass("AbFilePath", function() AbPath.jclass, function() list(),
    list(), FALSE)
AbFilePath.jclinitDone <- FALSE
AbFilePath.jclinit <- function() {
    if (!AbFilePath.jclinitDone) {
        AbFilePath.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbFilePath.jfields <- function(this) {
    invisible(NULL)
}

AbFilePath.jinit_1 <- function(this, aPath) {
        AbPath.jinit_2(this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        AbFilePath.jfields(this)
        pathData <- AbPathData.jm_getInstance_0()
        abPathUtil <- PathUtil.jm_getInstance_0()
        this$schema <- JR.send(this, "jm_getSchema_1", aPath)
        JR.send(this, "jm_setName_1", JR.send(pathData, "jm_getNameFromPath_1", aPath))
        JR.send(this, "jm_setPath_1", JR.send(abPathUtil, "jm_adjust_1", JR.send(this, "jm_getPathFromPath_1", JR.toString(JR.send(abPathUtil, "jm_removeNameFromPath_1", aPath)))))
    invisible(this)
}
AbFilePath.jnew_1 <- function(jp1) { this <- JR.newObject(AbFilePath.jclass); AbFilePath.jinit_1(this, jp1); this }



