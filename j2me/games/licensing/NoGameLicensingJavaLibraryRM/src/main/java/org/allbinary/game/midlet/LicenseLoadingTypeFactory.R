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

LicenseLoadingTypeFactory.jclass <- JR.newClass("LicenseLoadingTypeFactory", function() JObject.jclass, function() list(),
    list(INITIAL_LOADING = NULL, GAME_START = NULL, LOGIN = NULL, OTHER = NULL), FALSE)
LicenseLoadingTypeFactory.jcell_instance <- NULL
LicenseLoadingTypeFactory.jclinitDone <- FALSE
LicenseLoadingTypeFactory.jclinit <- function() {
    if (!LicenseLoadingTypeFactory.jclinitDone) {
        LicenseLoadingTypeFactory.jclinitDone <<- TRUE
        LicenseLoadingTypeFactory.jcell_instance <<- LicenseLoadingTypeFactory.jnew_0()
    }
    invisible(NULL)
}
LicenseLoadingTypeFactory.jstatic_instance <- function() { LicenseLoadingTypeFactory.jclinit(); LicenseLoadingTypeFactory.jcell_instance }
LicenseLoadingTypeFactory.jsetstatic_instance <- function(jvalue) { LicenseLoadingTypeFactory.jclinit(); LicenseLoadingTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LicenseLoadingTypeFactory.jfields <- function(this) {
    this$INITIAL_LOADING <- LicenseLoadingType.jnew_1("Initial Loading")
    this$GAME_START <- LicenseLoadingType.jnew_1("Game Start")
    this$LOGIN <- LicenseLoadingType.jnew_1("Login")
    this$OTHER <- LicenseLoadingType.jnew_1("Other/Usually The First Non Demo Level")
    invisible(NULL)
}
LicenseLoadingTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseLoadingTypeFactory.jfields(this)
    invisible(this)
}
LicenseLoadingTypeFactory.jnew_0 <- function() { this <- JR.newObject(LicenseLoadingTypeFactory.jclass); LicenseLoadingTypeFactory.jinit_0(this); this }

LicenseLoadingTypeFactory.jm_getIntance_0 <- function() {
        return(LicenseLoadingTypeFactory.jstatic_instance())
}



