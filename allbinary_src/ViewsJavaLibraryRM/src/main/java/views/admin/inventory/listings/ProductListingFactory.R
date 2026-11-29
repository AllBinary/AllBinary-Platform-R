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
# package views.admin.inventory.listings

ProductListingFactory.jclass <- JR.newClass("ProductListingFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ProductListingFactory.jclinitDone <- FALSE
ProductListingFactory.jclinit <- function() {
    if (!ProductListingFactory.jclinitDone) {
        ProductListingFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProductListingFactory.jfields <- function(this) {
    invisible(NULL)
}

ProductListingFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ProductListingFactory.jfields(this)
    invisible(this)
}
ProductListingFactory.jnew_0 <- function() { this <- JR.newObject(ProductListingFactory.jclass); ProductListingFactory.jinit_0(this); this }

ProductListingFactory.jm_getInstance_1 <- function(searchRequest) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            return(ProductListing.jnew_1(searchRequest))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "ProductListingFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



