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
# package org.allbinary.business.context.configuration

ContextConfigurationData.jclass <- JR.newClass("ContextConfigurationData", function() JObject.jclass, function() list(),
    list(NAME = NULL, UNCRYPTED_EXTENSION = NULL, ENCRYPTED_EXTENSION = NULL), FALSE)
ContextConfigurationData.jcell_instance <- NULL
ContextConfigurationData.jclinitDone <- FALSE
ContextConfigurationData.jclinit <- function() {
    if (!ContextConfigurationData.jclinitDone) {
        ContextConfigurationData.jclinitDone <<- TRUE
        ContextConfigurationData.jcell_instance <<- ContextConfigurationData.jnew_0()
    }
    invisible(NULL)
}
ContextConfigurationData.jstatic_instance <- function() { ContextConfigurationData.jclinit(); ContextConfigurationData.jcell_instance }
ContextConfigurationData.jsetstatic_instance <- function(jvalue) { ContextConfigurationData.jclinit(); ContextConfigurationData.jcell_instance <<- jvalue; invisible(jvalue) }

ContextConfigurationData.jfields <- function(this) {
    this$NAME <- "CONTEXT_CONFIGURATION_NAME"
    this$UNCRYPTED_EXTENSION <- JR.get(CommonDataFileStrings.jm_getInstance_0(), "UNCRYPTED_EXTENSION")
    this$ENCRYPTED_EXTENSION <- JR.get(CommonDataFileStrings.jm_getInstance_0(), "ENCRYPTED_EXTENSION")
    invisible(NULL)
}

ContextConfigurationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ContextConfigurationData.jfields(this)
    invisible(this)
}
ContextConfigurationData.jnew_0 <- function() { this <- JR.newObject(ContextConfigurationData.jclass); ContextConfigurationData.jinit_0(this); this }

ContextConfigurationData.jm_getInstance_0 <- function() {
        return(ContextConfigurationData.jstatic_instance())
}



