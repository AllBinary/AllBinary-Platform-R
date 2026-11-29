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

AdminConfigurationHelperFactory.jclass <- JR.newClass("AdminConfigurationHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
AdminConfigurationHelperFactory.jcell_CLASSNAME <- NULL
AdminConfigurationHelperFactory.jcell_FACTORYNAME <- NULL
AdminConfigurationHelperFactory.jclinitDone <- FALSE
AdminConfigurationHelperFactory.jclinit <- function() {
    if (!AdminConfigurationHelperFactory.jclinitDone) {
        AdminConfigurationHelperFactory.jclinitDone <<- TRUE
        AdminConfigurationHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.AdminConfigurationHelper"
        AdminConfigurationHelperFactory.jcell_FACTORYNAME <<- "AdminConfigurationHelperFactory"
    }
    invisible(NULL)
}
AdminConfigurationHelperFactory.jstatic_CLASSNAME <- function() { AdminConfigurationHelperFactory.jclinit(); AdminConfigurationHelperFactory.jcell_CLASSNAME }
AdminConfigurationHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { AdminConfigurationHelperFactory.jclinit(); AdminConfigurationHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
AdminConfigurationHelperFactory.jstatic_FACTORYNAME <- function() { AdminConfigurationHelperFactory.jclinit(); AdminConfigurationHelperFactory.jcell_FACTORYNAME }
AdminConfigurationHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { AdminConfigurationHelperFactory.jclinit(); AdminConfigurationHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

AdminConfigurationHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

AdminConfigurationHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdminConfigurationHelperFactory.jfields(this)
    invisible(this)
}
AdminConfigurationHelperFactory.jnew_0 <- function() { this <- JR.newObject(AdminConfigurationHelperFactory.jclass); AdminConfigurationHelperFactory.jinit_0(this); this }

AdminConfigurationHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(AdminConfigurationHelperFactory.jstatic_FACTORYNAME(), AdminConfigurationHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(AdminConfigurationHelperFactory.jclass, "jm_getInstance_2", AdminConfigurationHelperFactory.jvm_getInstance_2)



