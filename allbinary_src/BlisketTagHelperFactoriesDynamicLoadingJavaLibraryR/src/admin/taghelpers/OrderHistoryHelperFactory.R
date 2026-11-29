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

OrderHistoryHelperFactory.jclass <- JR.newClass("OrderHistoryHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
OrderHistoryHelperFactory.jcell_CLASSNAME <- NULL
OrderHistoryHelperFactory.jcell_FACTORYNAME <- NULL
OrderHistoryHelperFactory.jclinitDone <- FALSE
OrderHistoryHelperFactory.jclinit <- function() {
    if (!OrderHistoryHelperFactory.jclinitDone) {
        OrderHistoryHelperFactory.jclinitDone <<- TRUE
        OrderHistoryHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.OrderHistoryHelper"
        OrderHistoryHelperFactory.jcell_FACTORYNAME <<- "OrderHistoryHelperFactory"
    }
    invisible(NULL)
}
OrderHistoryHelperFactory.jstatic_CLASSNAME <- function() { OrderHistoryHelperFactory.jclinit(); OrderHistoryHelperFactory.jcell_CLASSNAME }
OrderHistoryHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { OrderHistoryHelperFactory.jclinit(); OrderHistoryHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
OrderHistoryHelperFactory.jstatic_FACTORYNAME <- function() { OrderHistoryHelperFactory.jclinit(); OrderHistoryHelperFactory.jcell_FACTORYNAME }
OrderHistoryHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { OrderHistoryHelperFactory.jclinit(); OrderHistoryHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

OrderHistoryHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

OrderHistoryHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderHistoryHelperFactory.jfields(this)
    invisible(this)
}
OrderHistoryHelperFactory.jnew_0 <- function() { this <- JR.newObject(OrderHistoryHelperFactory.jclass); OrderHistoryHelperFactory.jinit_0(this); this }

OrderHistoryHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(OrderHistoryHelperFactory.jstatic_FACTORYNAME(), OrderHistoryHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(OrderHistoryHelperFactory.jclass, "jm_getInstance_2", OrderHistoryHelperFactory.jvm_getInstance_2)



