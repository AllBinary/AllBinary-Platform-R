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

OrderHelperFactory.jclass <- JR.newClass("OrderHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
OrderHelperFactory.jcell_CLASSNAME <- NULL
OrderHelperFactory.jcell_FACTORYNAME <- NULL
OrderHelperFactory.jclinitDone <- FALSE
OrderHelperFactory.jclinit <- function() {
    if (!OrderHelperFactory.jclinitDone) {
        OrderHelperFactory.jclinitDone <<- TRUE
        OrderHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.OrderHelper"
        OrderHelperFactory.jcell_FACTORYNAME <<- "OrderHelperFactory"
    }
    invisible(NULL)
}
OrderHelperFactory.jstatic_CLASSNAME <- function() { OrderHelperFactory.jclinit(); OrderHelperFactory.jcell_CLASSNAME }
OrderHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { OrderHelperFactory.jclinit(); OrderHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
OrderHelperFactory.jstatic_FACTORYNAME <- function() { OrderHelperFactory.jclinit(); OrderHelperFactory.jcell_FACTORYNAME }
OrderHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { OrderHelperFactory.jclinit(); OrderHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

OrderHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

OrderHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderHelperFactory.jfields(this)
    invisible(this)
}
OrderHelperFactory.jnew_0 <- function() { this <- JR.newObject(OrderHelperFactory.jclass); OrderHelperFactory.jinit_0(this); this }

OrderHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(OrderHelperFactory.jstatic_FACTORYNAME(), OrderHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(OrderHelperFactory.jclass, "jm_getInstance_2", OrderHelperFactory.jvm_getInstance_2)



