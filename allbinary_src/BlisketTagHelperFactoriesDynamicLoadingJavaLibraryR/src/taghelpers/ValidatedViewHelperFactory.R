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

ValidatedViewHelperFactory.jclass <- JR.newClass("ValidatedViewHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
ValidatedViewHelperFactory.jcell_CLASSNAME <- NULL
ValidatedViewHelperFactory.jcell_FACTORYNAME <- NULL
ValidatedViewHelperFactory.jclinitDone <- FALSE
ValidatedViewHelperFactory.jclinit <- function() {
    if (!ValidatedViewHelperFactory.jclinitDone) {
        ValidatedViewHelperFactory.jclinitDone <<- TRUE
        ValidatedViewHelperFactory.jcell_CLASSNAME <<- "taghelpers.ValidationViewHelper"
        ValidatedViewHelperFactory.jcell_FACTORYNAME <<- "taghelpers.ValidationViewHelperFactory"
    }
    invisible(NULL)
}
ValidatedViewHelperFactory.jstatic_CLASSNAME <- function() { ValidatedViewHelperFactory.jclinit(); ValidatedViewHelperFactory.jcell_CLASSNAME }
ValidatedViewHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { ValidatedViewHelperFactory.jclinit(); ValidatedViewHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
ValidatedViewHelperFactory.jstatic_FACTORYNAME <- function() { ValidatedViewHelperFactory.jclinit(); ValidatedViewHelperFactory.jcell_FACTORYNAME }
ValidatedViewHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { ValidatedViewHelperFactory.jclinit(); ValidatedViewHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

ValidatedViewHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

ValidatedViewHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ValidatedViewHelperFactory.jfields(this)
    invisible(this)
}
ValidatedViewHelperFactory.jnew_0 <- function() { this <- JR.newObject(ValidatedViewHelperFactory.jclass); ValidatedViewHelperFactory.jinit_0(this); this }

ValidatedViewHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(ValidatedViewHelperFactory.jstatic_FACTORYNAME(), ValidatedViewHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(ValidatedViewHelperFactory.jclass, "jm_getInstance_2", ValidatedViewHelperFactory.jvm_getInstance_2)



