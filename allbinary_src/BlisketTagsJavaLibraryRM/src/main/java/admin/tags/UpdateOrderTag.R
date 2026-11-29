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

UpdateOrderTag.jclass <- JR.newClass("UpdateOrderTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
UpdateOrderTag.jclinitDone <- FALSE
UpdateOrderTag.jclinit <- function() {
    if (!UpdateOrderTag.jclinitDone) {
        UpdateOrderTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpdateOrderTag.jfields <- function(this) {
    invisible(NULL)
}

UpdateOrderTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    UpdateOrderTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", UpdateOrderHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", UpdateOrderHelperFactory.jnew_0())
    invisible(this)
}
UpdateOrderTag.jnew_0 <- function() { this <- JR.newObject(UpdateOrderTag.jclass); UpdateOrderTag.jinit_0(this); this }



