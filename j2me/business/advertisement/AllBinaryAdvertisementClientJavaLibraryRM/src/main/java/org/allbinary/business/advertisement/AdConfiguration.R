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
# package org.allbinary.business.advertisement

AdConfiguration.jclass <- JR.newClass("AdConfiguration", function() JObject.jclass, function() list(),
    list(INNERACTIVE = NULL, LEADBOLT = NULL, ADMOB = NULL), FALSE)
AdConfiguration.jclinitDone <- FALSE
AdConfiguration.jclinit <- function() {
    if (!AdConfiguration.jclinitDone) {
        AdConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdConfiguration.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdConfiguration.jinit_1 <- function(this, advertIdArray) {
    JObject.jinit_0(this)
    AdConfiguration.jfields(this)
        this$INNERACTIVE <- JR.aget(advertIdArray, 0)
        this$ADMOB <- JR.aget(advertIdArray, 1)
        this$LEADBOLT <- JR.aget(advertIdArray, 2)
    invisible(this)
}
AdConfiguration.jnew_1 <- function(jp1) { this <- JR.newObject(AdConfiguration.jclass); AdConfiguration.jinit_1(this, jp1); this }

AdConfiguration.jvm_getValidAdSpots_0 <- function(this) {
        return(JR.newArray(NULL, 0))
}
JR.defineMethod(AdConfiguration.jclass, "jm_getValidAdSpots_0", AdConfiguration.jvm_getValidAdSpots_0)

AdConfiguration.jvm_process_1 <- function(this, gameState) {
}
JR.defineMethod(AdConfiguration.jclass, "jm_process_1", AdConfiguration.jvm_process_1)

AdConfiguration.jvm_processDemo_1 <- function(this, state) {
}
JR.defineMethod(AdConfiguration.jclass, "jm_processDemo_1", AdConfiguration.jvm_processDemo_1)

AdConfiguration.jvm_setShowAds_0 <- function(this) {
}
JR.defineMethod(AdConfiguration.jclass, "jm_setShowAds_0", AdConfiguration.jvm_setShowAds_0)

AdConfiguration.jvm_setToggleAds_1 <- function(this, showAds) {
}
JR.defineMethod(AdConfiguration.jclass, "jm_setToggleAds_1", AdConfiguration.jvm_setToggleAds_1)

AdConfiguration.jvm_isShowAds_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(AdConfiguration.jclass, "jm_isShowAds_0", AdConfiguration.jvm_isShowAds_0)



