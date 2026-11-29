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
# package taghelpers

ViewHelperFactory.jclass <- JR.newClass("ViewHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
ViewHelperFactory.jcell_CLASSNAME <- NULL
ViewHelperFactory.jcell_FACTORYNAME <- NULL
ViewHelperFactory.jclinitDone <- FALSE
ViewHelperFactory.jclinit <- function() {
    if (!ViewHelperFactory.jclinitDone) {
        ViewHelperFactory.jclinitDone <<- TRUE
        ViewHelperFactory.jcell_CLASSNAME <<- "taghelpers.ViewHelper"
        ViewHelperFactory.jcell_FACTORYNAME <<- "taghelpers.ViewHelperFactory"
    }
    invisible(NULL)
}
ViewHelperFactory.jstatic_CLASSNAME <- function() { ViewHelperFactory.jclinit(); ViewHelperFactory.jcell_CLASSNAME }
ViewHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { ViewHelperFactory.jclinit(); ViewHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
ViewHelperFactory.jstatic_FACTORYNAME <- function() { ViewHelperFactory.jclinit(); ViewHelperFactory.jcell_FACTORYNAME }
ViewHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { ViewHelperFactory.jclinit(); ViewHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

ViewHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

ViewHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ViewHelperFactory.jfields(this)
    invisible(this)
}
ViewHelperFactory.jnew_0 <- function() { this <- JR.newObject(ViewHelperFactory.jclass); ViewHelperFactory.jinit_0(this); this }

ViewHelperFactory.jvm_getInstance_2 <- function(this, propertiesHashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(ViewHelperFactory.jstatic_FACTORYNAME(), ViewHelperFactory.jstatic_CLASSNAME(), propertiesHashMap, pageContext))
}
JR.defineMethod(ViewHelperFactory.jclass, "jm_getInstance_2", ViewHelperFactory.jvm_getInstance_2)



