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

InitTag.jclass <- JR.newClass("InitTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
InitTag.jclinitDone <- FALSE
InitTag.jclinit <- function() {
    if (!InitTag.jclinitDone) {
        InitTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InitTag.jfields <- function(this) {
    invisible(NULL)
}

InitTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    InitTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", InitHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", InitHelperFactory.jnew_0())
    invisible(this)
}
InitTag.jnew_0 <- function() { this <- JR.newObject(InitTag.jclass); InitTag.jinit_0(this); this }



