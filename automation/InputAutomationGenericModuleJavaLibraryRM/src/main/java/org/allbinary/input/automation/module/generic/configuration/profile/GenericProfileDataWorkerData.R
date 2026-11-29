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

GenericProfileDataWorkerData.jclass <- JR.newClass("GenericProfileDataWorkerData", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericProfileDataWorkerData.jcell_NAME <- NULL
GenericProfileDataWorkerData.jclinitDone <- FALSE
GenericProfileDataWorkerData.jclinit <- function() {
    if (!GenericProfileDataWorkerData.jclinitDone) {
        GenericProfileDataWorkerData.jclinitDone <<- TRUE
        GenericProfileDataWorkerData.jcell_NAME <<- "GENERIC_PROFILE_DATA_WORKER_NAME"
    }
    invisible(NULL)
}
GenericProfileDataWorkerData.jstatic_NAME <- function() { GenericProfileDataWorkerData.jclinit(); GenericProfileDataWorkerData.jcell_NAME }
GenericProfileDataWorkerData.jsetstatic_NAME <- function(jvalue) { GenericProfileDataWorkerData.jclinit(); GenericProfileDataWorkerData.jcell_NAME <<- jvalue; invisible(jvalue) }

GenericProfileDataWorkerData.jfields <- function(this) {
    invisible(NULL)
}

GenericProfileDataWorkerData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericProfileDataWorkerData.jfields(this)
    invisible(this)
}
GenericProfileDataWorkerData.jnew_0 <- function() { this <- JR.newObject(GenericProfileDataWorkerData.jclass); GenericProfileDataWorkerData.jinit_0(this); this }



