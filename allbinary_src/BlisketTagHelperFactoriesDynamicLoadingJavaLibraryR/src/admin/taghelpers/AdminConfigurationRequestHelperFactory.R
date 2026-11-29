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
# package admin.taghelpers

AdminConfigurationRequestHelperFactory.jclass <- JR.newClass("AdminConfigurationRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
AdminConfigurationRequestHelperFactory.jcell_CLASSNAME <- NULL
AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME <- NULL
AdminConfigurationRequestHelperFactory.jclinitDone <- FALSE
AdminConfigurationRequestHelperFactory.jclinit <- function() {
    if (!AdminConfigurationRequestHelperFactory.jclinitDone) {
        AdminConfigurationRequestHelperFactory.jclinitDone <<- TRUE
        AdminConfigurationRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.AdminConfigurationRequestHelper"
        AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME <<- "AdminConfigurationRequestHelperFactory"
    }
    invisible(NULL)
}
AdminConfigurationRequestHelperFactory.jstatic_CLASSNAME <- function() { AdminConfigurationRequestHelperFactory.jclinit(); AdminConfigurationRequestHelperFactory.jcell_CLASSNAME }
AdminConfigurationRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { AdminConfigurationRequestHelperFactory.jclinit(); AdminConfigurationRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
AdminConfigurationRequestHelperFactory.jstatic_FACTORYNAME <- function() { AdminConfigurationRequestHelperFactory.jclinit(); AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME }
AdminConfigurationRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { AdminConfigurationRequestHelperFactory.jclinit(); AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

AdminConfigurationRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

AdminConfigurationRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdminConfigurationRequestHelperFactory.jfields(this)
    invisible(this)
}
AdminConfigurationRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(AdminConfigurationRequestHelperFactory.jclass); AdminConfigurationRequestHelperFactory.jinit_0(this); this }

AdminConfigurationRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(AdminConfigurationRequestHelperFactory.jstatic_FACTORYNAME(), AdminConfigurationRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(AdminConfigurationRequestHelperFactory.jclass, "jm_getInstance_2", AdminConfigurationRequestHelperFactory.jvm_getInstance_2)



