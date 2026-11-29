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
# package tags.transform.info

TransformInfoTableTag.jclass <- JR.newClass("TransformInfoTableTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
TransformInfoTableTag.jclinitDone <- FALSE
TransformInfoTableTag.jclinit <- function() {
    if (!TransformInfoTableTag.jclinitDone) {
        TransformInfoTableTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoTableTag.jfields <- function(this) {
    invisible(NULL)
}

TransformInfoTableTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    TransformInfoTableTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", TransformInfoHelperFactory.jnew_0())
    invisible(this)
}
TransformInfoTableTag.jnew_0 <- function() { this <- JR.newObject(TransformInfoTableTag.jclass); TransformInfoTableTag.jinit_0(this); this }



