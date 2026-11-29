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

BasicOptionItemsTag.jclass <- JR.newClass("BasicOptionItemsTag", function() TableTag.jclass, function() list(),
    list(propertiesHashMap = NULL), FALSE)
BasicOptionItemsTag.jclinitDone <- FALSE
BasicOptionItemsTag.jclinit <- function() {
    if (!BasicOptionItemsTag.jclinitDone) {
        BasicOptionItemsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicOptionItemsTag.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BasicOptionItemsTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    BasicOptionItemsTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", BasicOptionItemsHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", BasicOptionItemsRequestHelperFactory.jnew_0())
    invisible(this)
}
BasicOptionItemsTag.jnew_0 <- function() { this <- JR.newObject(BasicOptionItemsTag.jclass); BasicOptionItemsTag.jinit_0(this); this }



