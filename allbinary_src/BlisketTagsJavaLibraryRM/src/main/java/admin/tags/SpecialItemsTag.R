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

SpecialItemsTag.jclass <- JR.newClass("SpecialItemsTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
SpecialItemsTag.jclinitDone <- FALSE
SpecialItemsTag.jclinit <- function() {
    if (!SpecialItemsTag.jclinitDone) {
        SpecialItemsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialItemsTag.jfields <- function(this) {
    invisible(NULL)
}

SpecialItemsTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    SpecialItemsTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", SpecialItemsHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", SpecialItemsRequestHelperFactory.jnew_0())
    invisible(this)
}
SpecialItemsTag.jnew_0 <- function() { this <- JR.newObject(SpecialItemsTag.jclass); SpecialItemsTag.jinit_0(this); this }



