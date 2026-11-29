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
# package org.allbinary.input.automation.robot

TempInputRobotNames.jclass <- JR.newClass("TempInputRobotNames", function() JObject.jclass, function() list(),
    list(), FALSE)
TempInputRobotNames.jcell_LOW_NAME <- NULL
TempInputRobotNames.jcell_SYS_NAME <- NULL
TempInputRobotNames.jcell_DX_NAME <- NULL
TempInputRobotNames.jclinitDone <- FALSE
TempInputRobotNames.jclinit <- function() {
    if (!TempInputRobotNames.jclinitDone) {
        TempInputRobotNames.jclinitDone <<- TRUE
        TempInputRobotNames.jcell_LOW_NAME <<- "Low Level"
        TempInputRobotNames.jcell_SYS_NAME <<- "System Drivers"
        TempInputRobotNames.jcell_DX_NAME <<- "DirectX"
    }
    invisible(NULL)
}
TempInputRobotNames.jstatic_LOW_NAME <- function() { TempInputRobotNames.jclinit(); TempInputRobotNames.jcell_LOW_NAME }
TempInputRobotNames.jsetstatic_LOW_NAME <- function(jvalue) { TempInputRobotNames.jclinit(); TempInputRobotNames.jcell_LOW_NAME <<- jvalue; invisible(jvalue) }
TempInputRobotNames.jstatic_SYS_NAME <- function() { TempInputRobotNames.jclinit(); TempInputRobotNames.jcell_SYS_NAME }
TempInputRobotNames.jsetstatic_SYS_NAME <- function(jvalue) { TempInputRobotNames.jclinit(); TempInputRobotNames.jcell_SYS_NAME <<- jvalue; invisible(jvalue) }
TempInputRobotNames.jstatic_DX_NAME <- function() { TempInputRobotNames.jclinit(); TempInputRobotNames.jcell_DX_NAME }
TempInputRobotNames.jsetstatic_DX_NAME <- function(jvalue) { TempInputRobotNames.jclinit(); TempInputRobotNames.jcell_DX_NAME <<- jvalue; invisible(jvalue) }

TempInputRobotNames.jfields <- function(this) {
    invisible(NULL)
}

TempInputRobotNames.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TempInputRobotNames.jfields(this)
    invisible(this)
}
TempInputRobotNames.jnew_0 <- function() { this <- JR.newObject(TempInputRobotNames.jclass); TempInputRobotNames.jinit_0(this); this }



