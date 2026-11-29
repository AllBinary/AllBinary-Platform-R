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

StaticPagesRequestHelperFactory.jclass <- JR.newClass("StaticPagesRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
StaticPagesRequestHelperFactory.jcell_CLASSNAME <- NULL
StaticPagesRequestHelperFactory.jcell_FACTORYNAME <- NULL
StaticPagesRequestHelperFactory.jclinitDone <- FALSE
StaticPagesRequestHelperFactory.jclinit <- function() {
    if (!StaticPagesRequestHelperFactory.jclinitDone) {
        StaticPagesRequestHelperFactory.jclinitDone <<- TRUE
        StaticPagesRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.StaticPagesRequestHelper"
        StaticPagesRequestHelperFactory.jcell_FACTORYNAME <<- "StaticPagesRequestHelperFactory"
    }
    invisible(NULL)
}
StaticPagesRequestHelperFactory.jstatic_CLASSNAME <- function() { StaticPagesRequestHelperFactory.jclinit(); StaticPagesRequestHelperFactory.jcell_CLASSNAME }
StaticPagesRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { StaticPagesRequestHelperFactory.jclinit(); StaticPagesRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
StaticPagesRequestHelperFactory.jstatic_FACTORYNAME <- function() { StaticPagesRequestHelperFactory.jclinit(); StaticPagesRequestHelperFactory.jcell_FACTORYNAME }
StaticPagesRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { StaticPagesRequestHelperFactory.jclinit(); StaticPagesRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

StaticPagesRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

StaticPagesRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StaticPagesRequestHelperFactory.jfields(this)
    invisible(this)
}
StaticPagesRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(StaticPagesRequestHelperFactory.jclass); StaticPagesRequestHelperFactory.jinit_0(this); this }

StaticPagesRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(StaticPagesRequestHelperFactory.jstatic_FACTORYNAME(), StaticPagesRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(StaticPagesRequestHelperFactory.jclass, "jm_getInstance_2", StaticPagesRequestHelperFactory.jvm_getInstance_2)



