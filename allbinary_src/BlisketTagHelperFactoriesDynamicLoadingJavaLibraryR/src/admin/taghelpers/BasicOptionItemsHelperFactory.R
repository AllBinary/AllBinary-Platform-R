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

BasicOptionItemsHelperFactory.jclass <- JR.newClass("BasicOptionItemsHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
BasicOptionItemsHelperFactory.jcell_CLASSNAME <- NULL
BasicOptionItemsHelperFactory.jcell_FACTORYNAME <- NULL
BasicOptionItemsHelperFactory.jclinitDone <- FALSE
BasicOptionItemsHelperFactory.jclinit <- function() {
    if (!BasicOptionItemsHelperFactory.jclinitDone) {
        BasicOptionItemsHelperFactory.jclinitDone <<- TRUE
        BasicOptionItemsHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.BasicOptionItemsHelper"
        BasicOptionItemsHelperFactory.jcell_FACTORYNAME <<- "BasicOptionItemsHelperFactory"
    }
    invisible(NULL)
}
BasicOptionItemsHelperFactory.jstatic_CLASSNAME <- function() { BasicOptionItemsHelperFactory.jclinit(); BasicOptionItemsHelperFactory.jcell_CLASSNAME }
BasicOptionItemsHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { BasicOptionItemsHelperFactory.jclinit(); BasicOptionItemsHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
BasicOptionItemsHelperFactory.jstatic_FACTORYNAME <- function() { BasicOptionItemsHelperFactory.jclinit(); BasicOptionItemsHelperFactory.jcell_FACTORYNAME }
BasicOptionItemsHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { BasicOptionItemsHelperFactory.jclinit(); BasicOptionItemsHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

BasicOptionItemsHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

BasicOptionItemsHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicOptionItemsHelperFactory.jfields(this)
    invisible(this)
}
BasicOptionItemsHelperFactory.jnew_0 <- function() { this <- JR.newObject(BasicOptionItemsHelperFactory.jclass); BasicOptionItemsHelperFactory.jinit_0(this); this }

BasicOptionItemsHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(BasicOptionItemsHelperFactory.jstatic_FACTORYNAME(), BasicOptionItemsHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(BasicOptionItemsHelperFactory.jclass, "jm_getInstance_2", BasicOptionItemsHelperFactory.jvm_getInstance_2)



