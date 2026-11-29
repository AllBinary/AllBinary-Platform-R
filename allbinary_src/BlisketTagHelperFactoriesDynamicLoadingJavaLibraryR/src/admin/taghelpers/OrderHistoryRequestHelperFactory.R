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

OrderHistoryRequestHelperFactory.jclass <- JR.newClass("OrderHistoryRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
OrderHistoryRequestHelperFactory.jcell_CLASSNAME <- NULL
OrderHistoryRequestHelperFactory.jcell_FACTORYNAME <- NULL
OrderHistoryRequestHelperFactory.jclinitDone <- FALSE
OrderHistoryRequestHelperFactory.jclinit <- function() {
    if (!OrderHistoryRequestHelperFactory.jclinitDone) {
        OrderHistoryRequestHelperFactory.jclinitDone <<- TRUE
        OrderHistoryRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.OrderHistoryRequestHelper"
        OrderHistoryRequestHelperFactory.jcell_FACTORYNAME <<- "OrderHistoryRequestHelperFactory"
    }
    invisible(NULL)
}
OrderHistoryRequestHelperFactory.jstatic_CLASSNAME <- function() { OrderHistoryRequestHelperFactory.jclinit(); OrderHistoryRequestHelperFactory.jcell_CLASSNAME }
OrderHistoryRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { OrderHistoryRequestHelperFactory.jclinit(); OrderHistoryRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
OrderHistoryRequestHelperFactory.jstatic_FACTORYNAME <- function() { OrderHistoryRequestHelperFactory.jclinit(); OrderHistoryRequestHelperFactory.jcell_FACTORYNAME }
OrderHistoryRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { OrderHistoryRequestHelperFactory.jclinit(); OrderHistoryRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

OrderHistoryRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

OrderHistoryRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderHistoryRequestHelperFactory.jfields(this)
    invisible(this)
}
OrderHistoryRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(OrderHistoryRequestHelperFactory.jclass); OrderHistoryRequestHelperFactory.jinit_0(this); this }

OrderHistoryRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(OrderHistoryRequestHelperFactory.jstatic_FACTORYNAME(), OrderHistoryRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(OrderHistoryRequestHelperFactory.jclass, "jm_getInstance_2", OrderHistoryRequestHelperFactory.jvm_getInstance_2)



