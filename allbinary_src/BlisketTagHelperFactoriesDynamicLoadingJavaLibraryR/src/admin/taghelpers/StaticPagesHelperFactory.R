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

StaticPagesHelperFactory.jclass <- JR.newClass("StaticPagesHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
StaticPagesHelperFactory.jcell_CLASSNAME <- NULL
StaticPagesHelperFactory.jcell_FACTORYNAME <- NULL
StaticPagesHelperFactory.jclinitDone <- FALSE
StaticPagesHelperFactory.jclinit <- function() {
    if (!StaticPagesHelperFactory.jclinitDone) {
        StaticPagesHelperFactory.jclinitDone <<- TRUE
        StaticPagesHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.StaticPagesHelper"
        StaticPagesHelperFactory.jcell_FACTORYNAME <<- "StaticPagesHelperFactory"
    }
    invisible(NULL)
}
StaticPagesHelperFactory.jstatic_CLASSNAME <- function() { StaticPagesHelperFactory.jclinit(); StaticPagesHelperFactory.jcell_CLASSNAME }
StaticPagesHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { StaticPagesHelperFactory.jclinit(); StaticPagesHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
StaticPagesHelperFactory.jstatic_FACTORYNAME <- function() { StaticPagesHelperFactory.jclinit(); StaticPagesHelperFactory.jcell_FACTORYNAME }
StaticPagesHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { StaticPagesHelperFactory.jclinit(); StaticPagesHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

StaticPagesHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

StaticPagesHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StaticPagesHelperFactory.jfields(this)
    invisible(this)
}
StaticPagesHelperFactory.jnew_0 <- function() { this <- JR.newObject(StaticPagesHelperFactory.jclass); StaticPagesHelperFactory.jinit_0(this); this }

StaticPagesHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(StaticPagesHelperFactory.jstatic_FACTORYNAME(), StaticPagesHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(StaticPagesHelperFactory.jclass, "jm_getInstance_2", StaticPagesHelperFactory.jvm_getInstance_2)



