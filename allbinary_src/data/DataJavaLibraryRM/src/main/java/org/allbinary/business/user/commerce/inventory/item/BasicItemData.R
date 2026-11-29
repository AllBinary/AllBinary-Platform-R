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
# package org.allbinary.business.user.commerce.inventory.item

BasicItemData.jclass <- JR.newClass("BasicItemData", function() JObject.jclass, function() list(),
    list(ITEM = NULL, TOTAL = NULL, ID = NULL, NUMBER = NULL, INBASKETS = NULL, WEIGHT = NULL, NEWORUSED = NULL, SUMMARY = NULL, DISTRIBUTOR = NULL, IDUSEDBYDISTRIBUTOR = NULL, PRODUCEDBY = NULL, PRODUCTIONDATE = NULL, STARTPRODUCTIONDATE = NULL, DESCRIPTION = NULL, KEYWORDS = NULL, CATEGORY = NULL, TYPE = NULL, IMAGE = NULL, SMALLIMAGE = NULL, MEDIUMIMAGE = NULL, LARGEIMAGE = NULL, PRICE = NULL, COMMENT = NULL, CUSTOMS = NULL, DOWNLOADS = NULL, GROUPS = NULL, OPTIONS = NULL, PERMISSIONS = NULL, SPECIALS = NULL), FALSE)
BasicItemData.jcell_instance <- NULL
BasicItemData.jclinitDone <- FALSE
BasicItemData.jclinit <- function() {
    if (!BasicItemData.jclinitDone) {
        BasicItemData.jclinitDone <<- TRUE
        BasicItemData.jcell_instance <<- BasicItemData.jnew_0()
    }
    invisible(NULL)
}
BasicItemData.jstatic_instance <- function() { BasicItemData.jclinit(); BasicItemData.jcell_instance }
BasicItemData.jsetstatic_instance <- function(jvalue) { BasicItemData.jclinit(); BasicItemData.jcell_instance <<- jvalue; invisible(jvalue) }

BasicItemData.jfields <- function(this) {
    this$ITEM <- "BASICITEM"
    this$TOTAL <- "BASICITEM_TOTAL"
    this$ID <- "BASICITEM_ID"
    this$NUMBER <- "BASICITEM_NUMBER"
    this$INBASKETS <- "BASICITEM_IN_BASKETS"
    this$WEIGHT <- "BASICITEM_WEIGHT"
    this$NEWORUSED <- "BASICITEM_NEW_OR_USED"
    this$SUMMARY <- "BASICITEM_SUMMARY"
    this$DISTRIBUTOR <- "BASICITEM_DISTRIBUTOR"
    this$IDUSEDBYDISTRIBUTOR <- "BASICITEM_IDUSEDBYDISTRIBUTOR"
    this$PRODUCEDBY <- "BASICITEM_PRODUCEDBY"
    this$PRODUCTIONDATE <- "BASICITEM_PRODUCTIONDATE"
    this$STARTPRODUCTIONDATE <- "BASICITEM_STARTPRODUCTIONDATE"
    this$DESCRIPTION <- "BASICITEM_DESCRIPTION"
    this$KEYWORDS <- "BASICITEM_KEYWORDS"
    this$CATEGORY <- "BASICITEM_CATEGORY"
    this$TYPE <- "BASICITEM_TYPE"
    this$IMAGE <- "BASICITEM_IMG"
    this$SMALLIMAGE <- "BASICITEM_SMALL_IMG"
    this$MEDIUMIMAGE <- "BASICITEM_MEDIUM_IMG"
    this$LARGEIMAGE <- "BASICITEM_LARGE_IMG"
    this$PRICE <- "BASICITEM_PRICE"
    this$COMMENT <- "BASICITEM_COMMENT"
    this$CUSTOMS <- "BASICITEM_CUSTOMS"
    this$DOWNLOADS <- "BASICITEM_DOWNLOADS"
    this$GROUPS <- "BASICITEM_GROUPS"
    this$OPTIONS <- "BASICITEM_OPTIONS"
    this$PERMISSIONS <- "BASICITEM_PERMISSIONS"
    this$SPECIALS <- "BASICITEM_SPECIALS"
    invisible(NULL)
}
BasicItemData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicItemData.jfields(this)
    invisible(this)
}
BasicItemData.jnew_0 <- function() { this <- JR.newObject(BasicItemData.jclass); BasicItemData.jinit_0(this); this }

BasicItemData.jm_getInstance_0 <- function() {
        return(BasicItemData.jstatic_instance())
}



