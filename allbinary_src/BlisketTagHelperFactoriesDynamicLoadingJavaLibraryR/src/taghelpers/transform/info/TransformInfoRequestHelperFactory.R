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
# package taghelpers.transform.info

TransformInfoRequestHelperFactory.jclass <- JR.newClass("TransformInfoRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
TransformInfoRequestHelperFactory.jcell_CLASSNAME <- NULL
TransformInfoRequestHelperFactory.jcell_FACTORYNAME <- NULL
TransformInfoRequestHelperFactory.jclinitDone <- FALSE
TransformInfoRequestHelperFactory.jclinit <- function() {
    if (!TransformInfoRequestHelperFactory.jclinitDone) {
        TransformInfoRequestHelperFactory.jclinitDone <<- TRUE
        TransformInfoRequestHelperFactory.jcell_CLASSNAME <<- "taghelpers.transform.info.TransformInfoRequestHelper"
        TransformInfoRequestHelperFactory.jcell_FACTORYNAME <<- "TransformInfoRequestHelperFactory"
    }
    invisible(NULL)
}
TransformInfoRequestHelperFactory.jstatic_CLASSNAME <- function() { TransformInfoRequestHelperFactory.jclinit(); TransformInfoRequestHelperFactory.jcell_CLASSNAME }
TransformInfoRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { TransformInfoRequestHelperFactory.jclinit(); TransformInfoRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
TransformInfoRequestHelperFactory.jstatic_FACTORYNAME <- function() { TransformInfoRequestHelperFactory.jclinit(); TransformInfoRequestHelperFactory.jcell_FACTORYNAME }
TransformInfoRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { TransformInfoRequestHelperFactory.jclinit(); TransformInfoRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

TransformInfoRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

TransformInfoRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoRequestHelperFactory.jfields(this)
    invisible(this)
}
TransformInfoRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoRequestHelperFactory.jclass); TransformInfoRequestHelperFactory.jinit_0(this); this }

TransformInfoRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(TransformInfoRequestHelperFactory.jstatic_FACTORYNAME(), TransformInfoRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(TransformInfoRequestHelperFactory.jclass, "jm_getInstance_2", TransformInfoRequestHelperFactory.jvm_getInstance_2)



