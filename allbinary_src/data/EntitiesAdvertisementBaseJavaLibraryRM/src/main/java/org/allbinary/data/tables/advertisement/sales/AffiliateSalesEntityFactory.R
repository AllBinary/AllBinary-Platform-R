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
# package org.allbinary.data.tables.advertisement.sales

AffiliateSalesEntityFactory.jclass <- JR.newClass("AffiliateSalesEntityFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
AffiliateSalesEntityFactory.jcell_CLASSNAME <- NULL
AffiliateSalesEntityFactory.jclinitDone <- FALSE
AffiliateSalesEntityFactory.jclinit <- function() {
    if (!AffiliateSalesEntityFactory.jclinitDone) {
        AffiliateSalesEntityFactory.jclinitDone <<- TRUE
        AffiliateSalesEntityFactory.jcell_CLASSNAME <<- "org.allbinary.data.tables.AffiliatesSalesEntity"
    }
    invisible(NULL)
}
AffiliateSalesEntityFactory.jstatic_CLASSNAME <- function() { AffiliateSalesEntityFactory.jclinit(); AffiliateSalesEntityFactory.jcell_CLASSNAME }
AffiliateSalesEntityFactory.jsetstatic_CLASSNAME <- function(jvalue) { AffiliateSalesEntityFactory.jclinit(); AffiliateSalesEntityFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }

AffiliateSalesEntityFactory.jfields <- function(this) {
    invisible(NULL)
}

AffiliateSalesEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AffiliateSalesEntityFactory.jfields(this)
    invisible(this)
}
AffiliateSalesEntityFactory.jnew_0 <- function() { this <- JR.newObject(AffiliateSalesEntityFactory.jclass); AffiliateSalesEntityFactory.jinit_0(this); this }

AffiliateSalesEntityFactory.jm_getInstance_0 <- function() {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            return(AffiliateSalesEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "AffiliateEntityFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



