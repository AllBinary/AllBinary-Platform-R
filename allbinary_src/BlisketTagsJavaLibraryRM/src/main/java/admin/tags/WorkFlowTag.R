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

WorkFlowTag.jclass <- JR.newClass("WorkFlowTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
WorkFlowTag.jclinitDone <- FALSE
WorkFlowTag.jclinit <- function() {
    if (!WorkFlowTag.jclinitDone) {
        WorkFlowTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkFlowTag.jfields <- function(this) {
    invisible(NULL)
}

WorkFlowTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    WorkFlowTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", WorkFlowHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", WorkFlowHelperFactory.jnew_0())
    invisible(this)
}
WorkFlowTag.jnew_0 <- function() { this <- JR.newObject(WorkFlowTag.jclass); WorkFlowTag.jinit_0(this); this }



