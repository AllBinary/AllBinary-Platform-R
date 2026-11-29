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
# package views.generic.advertisement.area

AdvertisementAreaView.jclass <- JR.newClass("AdvertisementAreaView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, advertisementAreaName = NULL), FALSE)
AdvertisementAreaView.jclinitDone <- FALSE
AdvertisementAreaView.jclinit <- function() {
    if (!AdvertisementAreaView.jclinitDone) {
        AdvertisementAreaView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementAreaView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

AdvertisementAreaView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        AdvertisementAreaView.jfields(this)
        this$advertisementAreaName <- JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_get_1", JR.get(AdvertisementAreaData.jm_getInstance_0(), "NAME"))
    invisible(this)
}
AdvertisementAreaView.jnew_1 <- function(jp1) { this <- JR.newObject(AdvertisementAreaView.jclass); AdvertisementAreaView.jinit_1(this, jp1); this }

AdvertisementAreaView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            advertisementAreasEntityInterface <- AdvertisementAreasEntityFactory.jm_getInstance_0()
            advertisementAreaInterface <- JR.send(advertisementAreasEntityInterface, "jm_get_2", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0"), this$advertisementAreaName)
            return(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XSLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AdvertisementAreaView.jclass, "jm_toXmlNode_1", AdvertisementAreaView.jvm_toXmlNode_1)

AdvertisementAreaView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(AdvertisementAreaView.jclass, "jm_addDomNodeInterfaces_0", AdvertisementAreaView.jvm_addDomNodeInterfaces_0)

AdvertisementAreaView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(AdvertisementAreaView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AdvertisementAreaView.jclass, "jm_view_0", AdvertisementAreaView.jvm_view_0)



