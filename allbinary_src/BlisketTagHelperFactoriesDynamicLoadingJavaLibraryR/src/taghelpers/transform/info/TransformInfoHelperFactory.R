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

TransformInfoHelperFactory.jclass <- JR.newClass("TransformInfoHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
TransformInfoHelperFactory.jcell_CLASSNAME <- NULL
TransformInfoHelperFactory.jcell_FACTORYNAME <- NULL
TransformInfoHelperFactory.jclinitDone <- FALSE
TransformInfoHelperFactory.jclinit <- function() {
    if (!TransformInfoHelperFactory.jclinitDone) {
        TransformInfoHelperFactory.jclinitDone <<- TRUE
        TransformInfoHelperFactory.jcell_CLASSNAME <<- "taghelpers.transform.info.TransformInfoHelper"
        TransformInfoHelperFactory.jcell_FACTORYNAME <<- "TransformInfoHelperFactory"
    }
    invisible(NULL)
}
TransformInfoHelperFactory.jstatic_CLASSNAME <- function() { TransformInfoHelperFactory.jclinit(); TransformInfoHelperFactory.jcell_CLASSNAME }
TransformInfoHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { TransformInfoHelperFactory.jclinit(); TransformInfoHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
TransformInfoHelperFactory.jstatic_FACTORYNAME <- function() { TransformInfoHelperFactory.jclinit(); TransformInfoHelperFactory.jcell_FACTORYNAME }
TransformInfoHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { TransformInfoHelperFactory.jclinit(); TransformInfoHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

TransformInfoHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

TransformInfoHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoHelperFactory.jfields(this)
    invisible(this)
}
TransformInfoHelperFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoHelperFactory.jclass); TransformInfoHelperFactory.jinit_0(this); this }

TransformInfoHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(TransformInfoHelperFactory.jstatic_FACTORYNAME(), TransformInfoHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(TransformInfoHelperFactory.jclass, "jm_getInstance_2", TransformInfoHelperFactory.jvm_getInstance_2)



