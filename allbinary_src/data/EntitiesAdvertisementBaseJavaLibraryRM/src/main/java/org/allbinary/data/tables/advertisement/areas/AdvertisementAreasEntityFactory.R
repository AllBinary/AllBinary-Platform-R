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
# package org.allbinary.data.tables.advertisement.areas

AdvertisementAreasEntityFactory.jclass <- JR.newClass("AdvertisementAreasEntityFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
AdvertisementAreasEntityFactory.jcell_CLASSNAME <- NULL
AdvertisementAreasEntityFactory.jclinitDone <- FALSE
AdvertisementAreasEntityFactory.jclinit <- function() {
    if (!AdvertisementAreasEntityFactory.jclinitDone) {
        AdvertisementAreasEntityFactory.jclinitDone <<- TRUE
        AdvertisementAreasEntityFactory.jcell_CLASSNAME <<- "org.allbinary.data.tables.AdvertisementEntity"
    }
    invisible(NULL)
}
AdvertisementAreasEntityFactory.jstatic_CLASSNAME <- function() { AdvertisementAreasEntityFactory.jclinit(); AdvertisementAreasEntityFactory.jcell_CLASSNAME }
AdvertisementAreasEntityFactory.jsetstatic_CLASSNAME <- function(jvalue) { AdvertisementAreasEntityFactory.jclinit(); AdvertisementAreasEntityFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }

AdvertisementAreasEntityFactory.jfields <- function(this) {
    invisible(NULL)
}

AdvertisementAreasEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvertisementAreasEntityFactory.jfields(this)
    invisible(this)
}
AdvertisementAreasEntityFactory.jnew_0 <- function() { this <- JR.newObject(AdvertisementAreasEntityFactory.jclass); AdvertisementAreasEntityFactory.jinit_0(this); this }

AdvertisementAreasEntityFactory.jm_getInstance_0 <- function() {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            return(AdvertisementAreasEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "AdvertisementAreasEntityFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



