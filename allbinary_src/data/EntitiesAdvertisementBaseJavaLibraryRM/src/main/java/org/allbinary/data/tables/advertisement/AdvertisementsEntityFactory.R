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
# package org.allbinary.data.tables.advertisement

AdvertisementsEntityFactory.jclass <- JR.newClass("AdvertisementsEntityFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
AdvertisementsEntityFactory.jcell_CLASSNAME <- NULL
AdvertisementsEntityFactory.jclinitDone <- FALSE
AdvertisementsEntityFactory.jclinit <- function() {
    if (!AdvertisementsEntityFactory.jclinitDone) {
        AdvertisementsEntityFactory.jclinitDone <<- TRUE
        AdvertisementsEntityFactory.jcell_CLASSNAME <<- "org.allbinary.data.tables.AdvertisementEntity"
    }
    invisible(NULL)
}
AdvertisementsEntityFactory.jstatic_CLASSNAME <- function() { AdvertisementsEntityFactory.jclinit(); AdvertisementsEntityFactory.jcell_CLASSNAME }
AdvertisementsEntityFactory.jsetstatic_CLASSNAME <- function(jvalue) { AdvertisementsEntityFactory.jclinit(); AdvertisementsEntityFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }

AdvertisementsEntityFactory.jfields <- function(this) {
    invisible(NULL)
}

AdvertisementsEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvertisementsEntityFactory.jfields(this)
    invisible(this)
}
AdvertisementsEntityFactory.jnew_0 <- function() { this <- JR.newObject(AdvertisementsEntityFactory.jclass); AdvertisementsEntityFactory.jinit_0(this); this }

AdvertisementsEntityFactory.jm_getInstance_0 <- function() {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            return(AdvertisementsEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "AdvertisementEntityFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



