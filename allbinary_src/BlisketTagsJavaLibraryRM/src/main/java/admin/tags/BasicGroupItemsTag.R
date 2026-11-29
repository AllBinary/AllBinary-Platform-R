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

BasicGroupItemsTag.jclass <- JR.newClass("BasicGroupItemsTag", function() TableTag.jclass, function() list(),
    list(propertiesHashMap = NULL), FALSE)
BasicGroupItemsTag.jclinitDone <- FALSE
BasicGroupItemsTag.jclinit <- function() {
    if (!BasicGroupItemsTag.jclinitDone) {
        BasicGroupItemsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicGroupItemsTag.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BasicGroupItemsTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    BasicGroupItemsTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", BasicGroupItemsHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", BasicGroupItemsRequestHelperFactory.jnew_0())
    invisible(this)
}
BasicGroupItemsTag.jnew_0 <- function() { this <- JR.newObject(BasicGroupItemsTag.jclass); BasicGroupItemsTag.jinit_0(this); this }



