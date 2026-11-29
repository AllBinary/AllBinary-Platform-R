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
# package org.allbinary.logic.system.security.licensing

AbeClientInformationData.jclass <- JR.newClass("AbeClientInformationData", function() JObject.jclass, function() list(),
    list(KEY = NULL, NAME = NULL, VERSION = NULL, SPECIALNAME = NULL, LICENSEID = NULL, LICENSE_TYPE = NULL, PREVIOUSLICENSEID = NULL, OSNAME = NULL, OSARCH = NULL, OSVERSION = NULL, OS = NULL, HARDWARE = NULL, LICENSESERVERS = NULL, NEWLICENSE = NULL, ISNEW = NULL, SPECIAL = NULL), FALSE)
AbeClientInformationData.jcell_instance <- NULL
AbeClientInformationData.jclinitDone <- FALSE
AbeClientInformationData.jclinit <- function() {
    if (!AbeClientInformationData.jclinitDone) {
        AbeClientInformationData.jclinitDone <<- TRUE
        AbeClientInformationData.jcell_instance <<- AbeClientInformationData.jnew_0()
    }
    invisible(NULL)
}
AbeClientInformationData.jstatic_instance <- function() { AbeClientInformationData.jclinit(); AbeClientInformationData.jcell_instance }
AbeClientInformationData.jsetstatic_instance <- function(jvalue) { AbeClientInformationData.jclinit(); AbeClientInformationData.jcell_instance <<- jvalue; invisible(jvalue) }

AbeClientInformationData.jfields <- function(this) {
    this$KEY <- "KEY"
    this$NAME <- "NAME"
    this$VERSION <- "VERSION"
    this$SPECIALNAME <- "SPECIALNAME"
    this$LICENSEID <- "LICENSEID"
    this$LICENSE_TYPE <- "LICENSETYPE"
    this$PREVIOUSLICENSEID <- "PREVIOUSLICENSEID"
    this$OSNAME <- "OSNAME"
    this$OSARCH <- "OSARCH"
    this$OSVERSION <- "OSVERSION"
    this$OS <- "OS"
    this$HARDWARE <- "HARDWARE"
    this$LICENSESERVERS <- "LICENSESERVERS"
    this$NEWLICENSE <- "NEWLICENSE"
    this$ISNEW <- "ISNEW"
    this$SPECIAL <- "SPECIAL"
    invisible(NULL)
}

AbeClientInformationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbeClientInformationData.jfields(this)
    invisible(this)
}
AbeClientInformationData.jnew_0 <- function() { this <- JR.newObject(AbeClientInformationData.jclass); AbeClientInformationData.jinit_0(this); this }

AbeClientInformationData.jm_getInstance_0 <- function() {
        return(AbeClientInformationData.jstatic_instance())
}



