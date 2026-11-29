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

QuoteRequestHelperFactory.jclass <- JR.newClass("QuoteRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
QuoteRequestHelperFactory.jcell_CLASSNAME <- NULL
QuoteRequestHelperFactory.jcell_FACTORYNAME <- NULL
QuoteRequestHelperFactory.jclinitDone <- FALSE
QuoteRequestHelperFactory.jclinit <- function() {
    if (!QuoteRequestHelperFactory.jclinitDone) {
        QuoteRequestHelperFactory.jclinitDone <<- TRUE
        QuoteRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.QuoteRequestHelper"
        QuoteRequestHelperFactory.jcell_FACTORYNAME <<- "QuodeRequestHelperFactory"
    }
    invisible(NULL)
}
QuoteRequestHelperFactory.jstatic_CLASSNAME <- function() { QuoteRequestHelperFactory.jclinit(); QuoteRequestHelperFactory.jcell_CLASSNAME }
QuoteRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { QuoteRequestHelperFactory.jclinit(); QuoteRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
QuoteRequestHelperFactory.jstatic_FACTORYNAME <- function() { QuoteRequestHelperFactory.jclinit(); QuoteRequestHelperFactory.jcell_FACTORYNAME }
QuoteRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { QuoteRequestHelperFactory.jclinit(); QuoteRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

QuoteRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

QuoteRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    QuoteRequestHelperFactory.jfields(this)
    invisible(this)
}
QuoteRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(QuoteRequestHelperFactory.jclass); QuoteRequestHelperFactory.jinit_0(this); this }

QuoteRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(QuoteRequestHelperFactory.jstatic_FACTORYNAME(), QuoteRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(QuoteRequestHelperFactory.jclass, "jm_getInstance_2", QuoteRequestHelperFactory.jvm_getInstance_2)



