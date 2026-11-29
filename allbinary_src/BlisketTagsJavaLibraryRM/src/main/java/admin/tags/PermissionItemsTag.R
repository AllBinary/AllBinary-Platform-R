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

PermissionItemsTag.jclass <- JR.newClass("PermissionItemsTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
PermissionItemsTag.jclinitDone <- FALSE
PermissionItemsTag.jclinit <- function() {
    if (!PermissionItemsTag.jclinitDone) {
        PermissionItemsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PermissionItemsTag.jfields <- function(this) {
    invisible(NULL)
}

PermissionItemsTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    PermissionItemsTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", PermissionItemsHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", PermissionItemsRequestHelperFactory.jnew_0())
    invisible(this)
}
PermissionItemsTag.jnew_0 <- function() { this <- JR.newObject(PermissionItemsTag.jclass); PermissionItemsTag.jinit_0(this); this }



