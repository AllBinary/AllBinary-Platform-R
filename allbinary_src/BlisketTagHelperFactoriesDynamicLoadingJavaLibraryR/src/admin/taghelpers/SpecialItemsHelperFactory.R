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

SpecialItemsHelperFactory.jclass <- JR.newClass("SpecialItemsHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
SpecialItemsHelperFactory.jcell_CLASSNAME <- NULL
SpecialItemsHelperFactory.jcell_FACTORYNAME <- NULL
SpecialItemsHelperFactory.jclinitDone <- FALSE
SpecialItemsHelperFactory.jclinit <- function() {
    if (!SpecialItemsHelperFactory.jclinitDone) {
        SpecialItemsHelperFactory.jclinitDone <<- TRUE
        SpecialItemsHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.SpecialItemsHelper"
        SpecialItemsHelperFactory.jcell_FACTORYNAME <<- "SpecialItemsHelperFactory"
    }
    invisible(NULL)
}
SpecialItemsHelperFactory.jstatic_CLASSNAME <- function() { SpecialItemsHelperFactory.jclinit(); SpecialItemsHelperFactory.jcell_CLASSNAME }
SpecialItemsHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { SpecialItemsHelperFactory.jclinit(); SpecialItemsHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
SpecialItemsHelperFactory.jstatic_FACTORYNAME <- function() { SpecialItemsHelperFactory.jclinit(); SpecialItemsHelperFactory.jcell_FACTORYNAME }
SpecialItemsHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { SpecialItemsHelperFactory.jclinit(); SpecialItemsHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

SpecialItemsHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

SpecialItemsHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SpecialItemsHelperFactory.jfields(this)
    invisible(this)
}
SpecialItemsHelperFactory.jnew_0 <- function() { this <- JR.newObject(SpecialItemsHelperFactory.jclass); SpecialItemsHelperFactory.jinit_0(this); this }

SpecialItemsHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(SpecialItemsHelperFactory.jstatic_FACTORYNAME(), SpecialItemsHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(SpecialItemsHelperFactory.jclass, "jm_getInstance_2", SpecialItemsHelperFactory.jvm_getInstance_2)



