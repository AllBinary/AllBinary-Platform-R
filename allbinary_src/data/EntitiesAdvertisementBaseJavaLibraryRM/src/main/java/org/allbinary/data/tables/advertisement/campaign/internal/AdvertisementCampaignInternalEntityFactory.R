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
# package org.allbinary.data.tables.advertisement.campaign.internal

AdvertisementCampaignInternalEntityFactory.jclass <- JR.newClass("AdvertisementCampaignInternalEntityFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
AdvertisementCampaignInternalEntityFactory.jcell_CLASSNAME <- NULL
AdvertisementCampaignInternalEntityFactory.jclinitDone <- FALSE
AdvertisementCampaignInternalEntityFactory.jclinit <- function() {
    if (!AdvertisementCampaignInternalEntityFactory.jclinitDone) {
        AdvertisementCampaignInternalEntityFactory.jclinitDone <<- TRUE
        AdvertisementCampaignInternalEntityFactory.jcell_CLASSNAME <<- "org.allbinary.data.tables.AdvertisementCampaignEntity"
    }
    invisible(NULL)
}
AdvertisementCampaignInternalEntityFactory.jstatic_CLASSNAME <- function() { AdvertisementCampaignInternalEntityFactory.jclinit(); AdvertisementCampaignInternalEntityFactory.jcell_CLASSNAME }
AdvertisementCampaignInternalEntityFactory.jsetstatic_CLASSNAME <- function(jvalue) { AdvertisementCampaignInternalEntityFactory.jclinit(); AdvertisementCampaignInternalEntityFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }

AdvertisementCampaignInternalEntityFactory.jfields <- function(this) {
    invisible(NULL)
}

AdvertisementCampaignInternalEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvertisementCampaignInternalEntityFactory.jfields(this)
    invisible(this)
}
AdvertisementCampaignInternalEntityFactory.jnew_0 <- function() { this <- JR.newObject(AdvertisementCampaignInternalEntityFactory.jclass); AdvertisementCampaignInternalEntityFactory.jinit_0(this); this }

AdvertisementCampaignInternalEntityFactory.jm_getInstance_0 <- function() {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            return(AdvertisementCampaignInternalEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "AdvertisementCampaignEntityFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



