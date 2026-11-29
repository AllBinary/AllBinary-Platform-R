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

OrderItemsHelperFactory.jclass <- JR.newClass("OrderItemsHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
OrderItemsHelperFactory.jcell_CLASSNAME <- NULL
OrderItemsHelperFactory.jcell_FACTORYNAME <- NULL
OrderItemsHelperFactory.jclinitDone <- FALSE
OrderItemsHelperFactory.jclinit <- function() {
    if (!OrderItemsHelperFactory.jclinitDone) {
        OrderItemsHelperFactory.jclinitDone <<- TRUE
        OrderItemsHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.OrderItemsHelper"
        OrderItemsHelperFactory.jcell_FACTORYNAME <<- "OrderItemsHelperFactory"
    }
    invisible(NULL)
}
OrderItemsHelperFactory.jstatic_CLASSNAME <- function() { OrderItemsHelperFactory.jclinit(); OrderItemsHelperFactory.jcell_CLASSNAME }
OrderItemsHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { OrderItemsHelperFactory.jclinit(); OrderItemsHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
OrderItemsHelperFactory.jstatic_FACTORYNAME <- function() { OrderItemsHelperFactory.jclinit(); OrderItemsHelperFactory.jcell_FACTORYNAME }
OrderItemsHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { OrderItemsHelperFactory.jclinit(); OrderItemsHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

OrderItemsHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

OrderItemsHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderItemsHelperFactory.jfields(this)
    invisible(this)
}
OrderItemsHelperFactory.jnew_0 <- function() { this <- JR.newObject(OrderItemsHelperFactory.jclass); OrderItemsHelperFactory.jinit_0(this); this }

OrderItemsHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(OrderItemsHelperFactory.jstatic_FACTORYNAME(), OrderItemsHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(OrderItemsHelperFactory.jclass, "jm_getInstance_2", OrderItemsHelperFactory.jvm_getInstance_2)



