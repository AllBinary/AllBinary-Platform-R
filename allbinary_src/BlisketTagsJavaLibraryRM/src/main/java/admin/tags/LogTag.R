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

LogTag.jclass <- JR.newClass("LogTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
LogTag.jclinitDone <- FALSE
LogTag.jclinit <- function() {
    if (!LogTag.jclinitDone) {
        LogTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LogTag.jfields <- function(this) {
    invisible(NULL)
}

LogTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    LogTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", LogHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", LogHelperFactory.jnew_0())
    invisible(this)
}
LogTag.jnew_0 <- function() { this <- JR.newObject(LogTag.jclass); LogTag.jinit_0(this); this }



