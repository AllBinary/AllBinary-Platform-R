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

BasicTextEmailHelperFactory.jclass <- JR.newClass("BasicTextEmailHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
BasicTextEmailHelperFactory.jcell_CLASSNAME <- NULL
BasicTextEmailHelperFactory.jcell_FACTORYNAME <- NULL
BasicTextEmailHelperFactory.jclinitDone <- FALSE
BasicTextEmailHelperFactory.jclinit <- function() {
    if (!BasicTextEmailHelperFactory.jclinitDone) {
        BasicTextEmailHelperFactory.jclinitDone <<- TRUE
        BasicTextEmailHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.BasicTextEmailHelper"
        BasicTextEmailHelperFactory.jcell_FACTORYNAME <<- "BasicTextEmailHelperFactory"
    }
    invisible(NULL)
}
BasicTextEmailHelperFactory.jstatic_CLASSNAME <- function() { BasicTextEmailHelperFactory.jclinit(); BasicTextEmailHelperFactory.jcell_CLASSNAME }
BasicTextEmailHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { BasicTextEmailHelperFactory.jclinit(); BasicTextEmailHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
BasicTextEmailHelperFactory.jstatic_FACTORYNAME <- function() { BasicTextEmailHelperFactory.jclinit(); BasicTextEmailHelperFactory.jcell_FACTORYNAME }
BasicTextEmailHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { BasicTextEmailHelperFactory.jclinit(); BasicTextEmailHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

BasicTextEmailHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

BasicTextEmailHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicTextEmailHelperFactory.jfields(this)
    invisible(this)
}
BasicTextEmailHelperFactory.jnew_0 <- function() { this <- JR.newObject(BasicTextEmailHelperFactory.jclass); BasicTextEmailHelperFactory.jinit_0(this); this }

BasicTextEmailHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(BasicTextEmailHelperFactory.jstatic_FACTORYNAME(), BasicTextEmailHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(BasicTextEmailHelperFactory.jclass, "jm_getInstance_2", BasicTextEmailHelperFactory.jvm_getInstance_2)



