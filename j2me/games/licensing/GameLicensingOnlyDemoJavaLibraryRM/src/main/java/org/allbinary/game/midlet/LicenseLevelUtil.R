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
# package org.allbinary.game.midlet

LicenseLevelUtil.jclass <- JR.newClass("LicenseLevelUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
LicenseLevelUtil.jcell_instance <- NULL
LicenseLevelUtil.jclinitDone <- FALSE
LicenseLevelUtil.jclinit <- function() {
    if (!LicenseLevelUtil.jclinitDone) {
        LicenseLevelUtil.jclinitDone <<- TRUE
        LicenseLevelUtil.jcell_instance <<- LicenseLevelUtil.jnew_0()
    }
    invisible(NULL)
}
LicenseLevelUtil.jstatic_instance <- function() { LicenseLevelUtil.jclinit(); LicenseLevelUtil.jcell_instance }
LicenseLevelUtil.jsetstatic_instance <- function(jvalue) { LicenseLevelUtil.jclinit(); LicenseLevelUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LicenseLevelUtil.jfields <- function(this) {
    invisible(NULL)
}
LicenseLevelUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseLevelUtil.jfields(this)
    invisible(this)
}
LicenseLevelUtil.jnew_0 <- function() { this <- JR.newObject(LicenseLevelUtil.jclass); LicenseLevelUtil.jinit_0(this); this }

LicenseLevelUtil.jm_getInstance_0 <- function() {
        return(LicenseLevelUtil.jstatic_instance())
}

LicenseLevelUtil.jvm_getMaxLevel_2 <- function(this, maxLevel, demoLevel) {
        return(demoLevel)
}
JR.defineMethod(LicenseLevelUtil.jclass, "jm_getMaxLevel_2", LicenseLevelUtil.jvm_getMaxLevel_2)



