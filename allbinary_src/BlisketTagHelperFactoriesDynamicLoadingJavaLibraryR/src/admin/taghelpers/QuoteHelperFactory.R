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

QuoteHelperFactory.jclass <- JR.newClass("QuoteHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
QuoteHelperFactory.jcell_CLASSNAME <- NULL
QuoteHelperFactory.jcell_FACTORYNAME <- NULL
QuoteHelperFactory.jclinitDone <- FALSE
QuoteHelperFactory.jclinit <- function() {
    if (!QuoteHelperFactory.jclinitDone) {
        QuoteHelperFactory.jclinitDone <<- TRUE
        QuoteHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.QuoteHelper"
        QuoteHelperFactory.jcell_FACTORYNAME <<- "QuoteHelperFactory"
    }
    invisible(NULL)
}
QuoteHelperFactory.jstatic_CLASSNAME <- function() { QuoteHelperFactory.jclinit(); QuoteHelperFactory.jcell_CLASSNAME }
QuoteHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { QuoteHelperFactory.jclinit(); QuoteHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
QuoteHelperFactory.jstatic_FACTORYNAME <- function() { QuoteHelperFactory.jclinit(); QuoteHelperFactory.jcell_FACTORYNAME }
QuoteHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { QuoteHelperFactory.jclinit(); QuoteHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

QuoteHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

QuoteHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    QuoteHelperFactory.jfields(this)
    invisible(this)
}
QuoteHelperFactory.jnew_0 <- function() { this <- JR.newObject(QuoteHelperFactory.jclass); QuoteHelperFactory.jinit_0(this); this }

QuoteHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(QuoteHelperFactory.jstatic_FACTORYNAME(), QuoteHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(QuoteHelperFactory.jclass, "jm_getInstance_2", QuoteHelperFactory.jvm_getInstance_2)



