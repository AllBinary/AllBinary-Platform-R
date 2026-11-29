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

LogHelperFactory.jclass <- JR.newClass("LogHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
LogHelperFactory.jcell_CLASSNAME <- NULL
LogHelperFactory.jcell_FACTORYNAME <- NULL
LogHelperFactory.jclinitDone <- FALSE
LogHelperFactory.jclinit <- function() {
    if (!LogHelperFactory.jclinitDone) {
        LogHelperFactory.jclinitDone <<- TRUE
        LogHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.LogHelper"
        LogHelperFactory.jcell_FACTORYNAME <<- "LogelperFactory"
    }
    invisible(NULL)
}
LogHelperFactory.jstatic_CLASSNAME <- function() { LogHelperFactory.jclinit(); LogHelperFactory.jcell_CLASSNAME }
LogHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { LogHelperFactory.jclinit(); LogHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
LogHelperFactory.jstatic_FACTORYNAME <- function() { LogHelperFactory.jclinit(); LogHelperFactory.jcell_FACTORYNAME }
LogHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { LogHelperFactory.jclinit(); LogHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

LogHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

LogHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogHelperFactory.jfields(this)
    invisible(this)
}
LogHelperFactory.jnew_0 <- function() { this <- JR.newObject(LogHelperFactory.jclass); LogHelperFactory.jinit_0(this); this }

LogHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(LogHelperFactory.jstatic_FACTORYNAME(), LogHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(LogHelperFactory.jclass, "jm_getInstance_2", LogHelperFactory.jvm_getInstance_2)



