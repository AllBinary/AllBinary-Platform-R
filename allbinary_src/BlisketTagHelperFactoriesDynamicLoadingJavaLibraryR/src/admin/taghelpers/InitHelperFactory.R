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
# package admin.taghelpers

InitHelperFactory.jclass <- JR.newClass("InitHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
InitHelperFactory.jcell_CLASSNAME <- NULL
InitHelperFactory.jcell_FACTORYNAME <- NULL
InitHelperFactory.jclinitDone <- FALSE
InitHelperFactory.jclinit <- function() {
    if (!InitHelperFactory.jclinitDone) {
        InitHelperFactory.jclinitDone <<- TRUE
        InitHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.InitHelper"
        InitHelperFactory.jcell_FACTORYNAME <<- "InitHelperFactory"
    }
    invisible(NULL)
}
InitHelperFactory.jstatic_CLASSNAME <- function() { InitHelperFactory.jclinit(); InitHelperFactory.jcell_CLASSNAME }
InitHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { InitHelperFactory.jclinit(); InitHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
InitHelperFactory.jstatic_FACTORYNAME <- function() { InitHelperFactory.jclinit(); InitHelperFactory.jcell_FACTORYNAME }
InitHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { InitHelperFactory.jclinit(); InitHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

InitHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

InitHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InitHelperFactory.jfields(this)
    invisible(this)
}
InitHelperFactory.jnew_0 <- function() { this <- JR.newObject(InitHelperFactory.jclass); InitHelperFactory.jinit_0(this); this }

InitHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(InitHelperFactory.jstatic_FACTORYNAME(), InitHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(InitHelperFactory.jclass, "jm_getInstance_2", InitHelperFactory.jvm_getInstance_2)



