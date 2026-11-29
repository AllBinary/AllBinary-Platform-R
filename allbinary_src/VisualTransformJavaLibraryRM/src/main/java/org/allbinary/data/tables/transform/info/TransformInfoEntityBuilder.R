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
# package org.allbinary.data.tables.transform.info

TransformInfoEntityBuilder.jclass <- JR.newClass("TransformInfoEntityBuilder", function() JObject.jclass, function() list(),
    list(), FALSE)
TransformInfoEntityBuilder.jclinitDone <- FALSE
TransformInfoEntityBuilder.jclinit <- function() {
    if (!TransformInfoEntityBuilder.jclinitDone) {
        TransformInfoEntityBuilder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoEntityBuilder.jfields <- function(this) {
    invisible(NULL)
}
TransformInfoEntityBuilder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoEntityBuilder.jfields(this)
    invisible(this)
}
TransformInfoEntityBuilder.jnew_0 <- function() { this <- JR.newObject(TransformInfoEntityBuilder.jclass); TransformInfoEntityBuilder.jinit_0(this); this }

TransformInfoEntityBuilder.jm_getInstance_0 <- function() {
        return(TransformInfoEntityFactory.jm_getInstance_3(TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0(), TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0(), TransformInfoHttpStoreFactory.jm_getInstance_0()))
}



