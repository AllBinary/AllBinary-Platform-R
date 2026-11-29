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
# package admin.tags

AdminConfigurationTag.jclass <- JR.newClass("AdminConfigurationTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
AdminConfigurationTag.jclinitDone <- FALSE
AdminConfigurationTag.jclinit <- function() {
    if (!AdminConfigurationTag.jclinitDone) {
        AdminConfigurationTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdminConfigurationTag.jfields <- function(this) {
    invisible(NULL)
}

AdminConfigurationTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    AdminConfigurationTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", AdminConfigurationHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", AdminConfigurationRequestHelperFactory.jnew_0())
    invisible(this)
}
AdminConfigurationTag.jnew_0 <- function() { this <- JR.newObject(AdminConfigurationTag.jclass); AdminConfigurationTag.jinit_0(this); this }



