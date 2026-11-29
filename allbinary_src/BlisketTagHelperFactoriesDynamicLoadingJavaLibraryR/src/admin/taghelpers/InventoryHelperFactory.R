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

InventoryHelperFactory.jclass <- JR.newClass("InventoryHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
InventoryHelperFactory.jcell_CLASSNAME <- NULL
InventoryHelperFactory.jcell_FACTORYNAME <- NULL
InventoryHelperFactory.jclinitDone <- FALSE
InventoryHelperFactory.jclinit <- function() {
    if (!InventoryHelperFactory.jclinitDone) {
        InventoryHelperFactory.jclinitDone <<- TRUE
        InventoryHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.InventoryHelper"
        InventoryHelperFactory.jcell_FACTORYNAME <<- "InventoryHelperFactory"
    }
    invisible(NULL)
}
InventoryHelperFactory.jstatic_CLASSNAME <- function() { InventoryHelperFactory.jclinit(); InventoryHelperFactory.jcell_CLASSNAME }
InventoryHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { InventoryHelperFactory.jclinit(); InventoryHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
InventoryHelperFactory.jstatic_FACTORYNAME <- function() { InventoryHelperFactory.jclinit(); InventoryHelperFactory.jcell_FACTORYNAME }
InventoryHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { InventoryHelperFactory.jclinit(); InventoryHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

InventoryHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

InventoryHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InventoryHelperFactory.jfields(this)
    invisible(this)
}
InventoryHelperFactory.jnew_0 <- function() { this <- JR.newObject(InventoryHelperFactory.jclass); InventoryHelperFactory.jinit_0(this); this }

InventoryHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(InventoryHelperFactory.jstatic_FACTORYNAME(), InventoryHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(InventoryHelperFactory.jclass, "jm_getInstance_2", InventoryHelperFactory.jvm_getInstance_2)



