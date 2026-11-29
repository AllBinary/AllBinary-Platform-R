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
# package org.allbinary.logic.visual.transform.info

TransformInfoHttpStoreFactory.jclass <- JR.newClass("TransformInfoHttpStoreFactory", function() JObject.jclass, function() list(TransformInfoFactoryInterface.jclass),
    list(), FALSE)
TransformInfoHttpStoreFactory.jcell_instance <- NULL
TransformInfoHttpStoreFactory.jclinitDone <- FALSE
TransformInfoHttpStoreFactory.jclinit <- function() {
    if (!TransformInfoHttpStoreFactory.jclinitDone) {
        TransformInfoHttpStoreFactory.jclinitDone <<- TRUE
        TransformInfoHttpStoreFactory.jcell_instance <<- TransformInfoHttpStoreFactory.jnew_0()
    }
    invisible(NULL)
}
TransformInfoHttpStoreFactory.jstatic_instance <- function() { TransformInfoHttpStoreFactory.jclinit(); TransformInfoHttpStoreFactory.jcell_instance }
TransformInfoHttpStoreFactory.jsetstatic_instance <- function(jvalue) { TransformInfoHttpStoreFactory.jclinit(); TransformInfoHttpStoreFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoHttpStoreFactory.jfields <- function(this) {
    invisible(NULL)
}

TransformInfoHttpStoreFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoHttpStoreFactory.jfields(this)
    invisible(this)
}
TransformInfoHttpStoreFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoHttpStoreFactory.jclass); TransformInfoHttpStoreFactory.jinit_0(this); this }

TransformInfoHttpStoreFactory.jm_getInstance_0 <- function() {
        return(TransformInfoHttpStoreFactory.jstatic_instance())
}

TransformInfoHttpStoreFactory.jvm_getInstance_3 <- function(this, databaseHashMap, propertiesHashMap, pageContext) {
        return(TransformInfoHttpStore.jnew_3(databaseHashMap, propertiesHashMap, pageContext))
}
JR.defineMethod(TransformInfoHttpStoreFactory.jclass, "jm_getInstance_3", TransformInfoHttpStoreFactory.jvm_getInstance_3)



