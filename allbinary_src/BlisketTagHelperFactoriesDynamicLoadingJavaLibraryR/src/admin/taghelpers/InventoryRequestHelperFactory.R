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

InventoryRequestHelperFactory.jclass <- JR.newClass("InventoryRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
InventoryRequestHelperFactory.jcell_CLASSNAME <- NULL
InventoryRequestHelperFactory.jcell_FACTORYNAME <- NULL
InventoryRequestHelperFactory.jclinitDone <- FALSE
InventoryRequestHelperFactory.jclinit <- function() {
    if (!InventoryRequestHelperFactory.jclinitDone) {
        InventoryRequestHelperFactory.jclinitDone <<- TRUE
        InventoryRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.InventoryRequestHelper"
        InventoryRequestHelperFactory.jcell_FACTORYNAME <<- "InventoryRequestHelperFactory"
    }
    invisible(NULL)
}
InventoryRequestHelperFactory.jstatic_CLASSNAME <- function() { InventoryRequestHelperFactory.jclinit(); InventoryRequestHelperFactory.jcell_CLASSNAME }
InventoryRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { InventoryRequestHelperFactory.jclinit(); InventoryRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
InventoryRequestHelperFactory.jstatic_FACTORYNAME <- function() { InventoryRequestHelperFactory.jclinit(); InventoryRequestHelperFactory.jcell_FACTORYNAME }
InventoryRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { InventoryRequestHelperFactory.jclinit(); InventoryRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

InventoryRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

InventoryRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InventoryRequestHelperFactory.jfields(this)
    invisible(this)
}
InventoryRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(InventoryRequestHelperFactory.jclass); InventoryRequestHelperFactory.jinit_0(this); this }

InventoryRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(InventoryRequestHelperFactory.jstatic_FACTORYNAME(), InventoryRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(InventoryRequestHelperFactory.jclass, "jm_getInstance_2", InventoryRequestHelperFactory.jvm_getInstance_2)



