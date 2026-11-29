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

UpdateOrderHelperFactory.jclass <- JR.newClass("UpdateOrderHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
UpdateOrderHelperFactory.jcell_CLASSNAME <- NULL
UpdateOrderHelperFactory.jcell_FACTORYNAME <- NULL
UpdateOrderHelperFactory.jclinitDone <- FALSE
UpdateOrderHelperFactory.jclinit <- function() {
    if (!UpdateOrderHelperFactory.jclinitDone) {
        UpdateOrderHelperFactory.jclinitDone <<- TRUE
        UpdateOrderHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.UpdateOrderHelper"
        UpdateOrderHelperFactory.jcell_FACTORYNAME <<- "UpdateOrderHelperFactory"
    }
    invisible(NULL)
}
UpdateOrderHelperFactory.jstatic_CLASSNAME <- function() { UpdateOrderHelperFactory.jclinit(); UpdateOrderHelperFactory.jcell_CLASSNAME }
UpdateOrderHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { UpdateOrderHelperFactory.jclinit(); UpdateOrderHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
UpdateOrderHelperFactory.jstatic_FACTORYNAME <- function() { UpdateOrderHelperFactory.jclinit(); UpdateOrderHelperFactory.jcell_FACTORYNAME }
UpdateOrderHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { UpdateOrderHelperFactory.jclinit(); UpdateOrderHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

UpdateOrderHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

UpdateOrderHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UpdateOrderHelperFactory.jfields(this)
    invisible(this)
}
UpdateOrderHelperFactory.jnew_0 <- function() { this <- JR.newObject(UpdateOrderHelperFactory.jclass); UpdateOrderHelperFactory.jinit_0(this); this }

UpdateOrderHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(UpdateOrderHelperFactory.jstatic_FACTORYNAME(), UpdateOrderHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(UpdateOrderHelperFactory.jclass, "jm_getInstance_2", UpdateOrderHelperFactory.jvm_getInstance_2)



