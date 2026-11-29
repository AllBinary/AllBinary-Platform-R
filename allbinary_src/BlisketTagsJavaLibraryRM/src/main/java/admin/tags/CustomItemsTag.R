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

CustomItemsTag.jclass <- JR.newClass("CustomItemsTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
CustomItemsTag.jclinitDone <- FALSE
CustomItemsTag.jclinit <- function() {
    if (!CustomItemsTag.jclinitDone) {
        CustomItemsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomItemsTag.jfields <- function(this) {
    invisible(NULL)
}

CustomItemsTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    CustomItemsTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", CustomItemsHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", CustomItemsRequestHelperFactory.jnew_0())
    invisible(this)
}
CustomItemsTag.jnew_0 <- function() { this <- JR.newObject(CustomItemsTag.jclass); CustomItemsTag.jinit_0(this); this }



