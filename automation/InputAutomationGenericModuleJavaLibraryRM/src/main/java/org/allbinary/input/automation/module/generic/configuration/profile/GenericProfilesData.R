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

GenericProfilesData.jclass <- JR.newClass("GenericProfilesData", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericProfilesData.jcell_NAME <- NULL
GenericProfilesData.jclinitDone <- FALSE
GenericProfilesData.jclinit <- function() {
    if (!GenericProfilesData.jclinitDone) {
        GenericProfilesData.jclinitDone <<- TRUE
        GenericProfilesData.jcell_NAME <<- "GENERIC_PROFILES_NAME"
    }
    invisible(NULL)
}
GenericProfilesData.jstatic_NAME <- function() { GenericProfilesData.jclinit(); GenericProfilesData.jcell_NAME }
GenericProfilesData.jsetstatic_NAME <- function(jvalue) { GenericProfilesData.jclinit(); GenericProfilesData.jcell_NAME <<- jvalue; invisible(jvalue) }

GenericProfilesData.jfields <- function(this) {
    invisible(NULL)
}

GenericProfilesData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericProfilesData.jfields(this)
    invisible(this)
}
GenericProfilesData.jnew_0 <- function() { this <- JR.newObject(GenericProfilesData.jclass); GenericProfilesData.jinit_0(this); this }



