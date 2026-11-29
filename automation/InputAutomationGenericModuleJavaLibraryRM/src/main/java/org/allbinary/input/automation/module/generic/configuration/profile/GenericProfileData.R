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
# package org.allbinary.input.automation.module.generic.configuration.profile

GenericProfileData.jclass <- JR.newClass("GenericProfileData", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericProfileData.jcell_NAME <- NULL
GenericProfileData.jclinitDone <- FALSE
GenericProfileData.jclinit <- function() {
    if (!GenericProfileData.jclinitDone) {
        GenericProfileData.jclinitDone <<- TRUE
        GenericProfileData.jcell_NAME <<- "GENERIC_PROFILE_NAME"
    }
    invisible(NULL)
}
GenericProfileData.jstatic_NAME <- function() { GenericProfileData.jclinit(); GenericProfileData.jcell_NAME }
GenericProfileData.jsetstatic_NAME <- function(jvalue) { GenericProfileData.jclinit(); GenericProfileData.jcell_NAME <<- jvalue; invisible(jvalue) }

GenericProfileData.jfields <- function(this) {
    invisible(NULL)
}

GenericProfileData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericProfileData.jfields(this)
    invisible(this)
}
GenericProfileData.jnew_0 <- function() { this <- JR.newObject(GenericProfileData.jclass); GenericProfileData.jinit_0(this); this }



