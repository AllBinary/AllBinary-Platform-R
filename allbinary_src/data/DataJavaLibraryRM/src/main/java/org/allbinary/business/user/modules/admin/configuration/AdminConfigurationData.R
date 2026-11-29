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
# package org.allbinary.business.user.modules.admin.configuration

AdminConfigurationData.jclass <- JR.newClass("AdminConfigurationData", function() JObject.jclass, function() list(),
    list(), FALSE)
AdminConfigurationData.jcell_CONTEXTNAME <- NULL
AdminConfigurationData.jclinitDone <- FALSE
AdminConfigurationData.jclinit <- function() {
    if (!AdminConfigurationData.jclinitDone) {
        AdminConfigurationData.jclinitDone <<- TRUE
        AdminConfigurationData.jcell_CONTEXTNAME <<- "Admin"
    }
    invisible(NULL)
}
AdminConfigurationData.jstatic_CONTEXTNAME <- function() { AdminConfigurationData.jclinit(); AdminConfigurationData.jcell_CONTEXTNAME }
AdminConfigurationData.jsetstatic_CONTEXTNAME <- function(jvalue) { AdminConfigurationData.jclinit(); AdminConfigurationData.jcell_CONTEXTNAME <<- jvalue; invisible(jvalue) }

AdminConfigurationData.jfields <- function(this) {
    invisible(NULL)
}
AdminConfigurationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdminConfigurationData.jfields(this)
    invisible(this)
}
AdminConfigurationData.jnew_0 <- function() { this <- JR.newObject(AdminConfigurationData.jclass); AdminConfigurationData.jinit_0(this); this }



