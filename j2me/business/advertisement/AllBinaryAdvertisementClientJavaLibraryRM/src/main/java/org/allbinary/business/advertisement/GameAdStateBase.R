# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

GameAdStateBase.jclass <- JR.newClass("GameAdStateBase", function() JObject.jclass, function() list(),
    list(adConfigurationP = NULL, advertisementsP = NULL, okayToShowAdsP = FALSE), FALSE)
GameAdStateBase.jclinitDone <- FALSE
GameAdStateBase.jclinit <- function() {
    if (!GameAdStateBase.jclinitDone) {
        GameAdStateBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameAdStateBase.jfields <- function(this) {
    invisible(NULL)
    this$advertisementsP <- Advertisements.jnew_0()
    invisible(NULL)
    invisible(NULL)
}

GameAdStateBase.jinit_1 <- function(this, adConfiguration) {
    JObject.jinit_0(this)
    GameAdStateBase.jfields(this)
        this$adConfigurationP <- adConfiguration
    invisible(this)
}
GameAdStateBase.jnew_1 <- function(jp1) { this <- JR.newObject(GameAdStateBase.jclass); GameAdStateBase.jinit_1(this, jp1); this }

GameAdStateBase.jvm_initViewArray_1 <- function(this, viewArray) {
}
JR.defineMethod(GameAdStateBase.jclass, "jm_initViewArray_1", GameAdStateBase.jvm_initViewArray_1)

GameAdStateBase.jvm_onStart_1 <- function(this, anyType) {
        JR.send(this, "jm_init_0")
}
JR.defineMethod(GameAdStateBase.jclass, "jm_onStart_1", GameAdStateBase.jvm_onStart_1)

GameAdStateBase.jvm_init_0 <- function(this) {
}
JR.defineMethod(GameAdStateBase.jclass, "jm_init_0", GameAdStateBase.jvm_init_0)

GameAdStateBase.jvm_isShowingAtLocation_1 <- function(this, location) {
        return(FALSE)
}
JR.defineMethod(GameAdStateBase.jclass, "jm_isShowingAtLocation_1", GameAdStateBase.jvm_isShowingAtLocation_1)

GameAdStateBase.jvm_isShowingAt_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(GameAdStateBase.jclass, "jm_isShowingAt_0", GameAdStateBase.jvm_isShowingAt_0)

GameAdStateBase.jvm_show_0 <- function(this) {
}
JR.defineMethod(GameAdStateBase.jclass, "jm_show_0", GameAdStateBase.jvm_show_0)

GameAdStateBase.jvm_hide_0 <- function(this) {
}
JR.defineMethod(GameAdStateBase.jclass, "jm_hide_0", GameAdStateBase.jvm_hide_0)

GameAdStateBase.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(GameAdStateBase.jclass, "jm_onEvent_1", GameAdStateBase.jvm_onEvent_1)

GameAdStateBase.jvm_processAdState_2 <- function(this, gameState, gameType) {
}
JR.defineMethod(GameAdStateBase.jclass, "jm_processAdState_2", GameAdStateBase.jvm_processAdState_2)

GameAdStateBase.jvm_processPageAdState_0 <- function(this) {
}
JR.defineMethod(GameAdStateBase.jclass, "jm_processPageAdState_0", GameAdStateBase.jvm_processPageAdState_0)

GameAdStateBase.jvm_playingAdState_0 <- function(this) {
}
JR.defineMethod(GameAdStateBase.jclass, "jm_playingAdState_0", GameAdStateBase.jvm_playingAdState_0)

GameAdStateBase.jvm_playingAdStateWH_2 <- function(this, width, height) {
}
JR.defineMethod(GameAdStateBase.jclass, "jm_playingAdStateWH_2", GameAdStateBase.jvm_playingAdStateWH_2)

GameAdStateBase.jvm_notPlayingAdState_0 <- function(this) {
}
JR.defineMethod(GameAdStateBase.jclass, "jm_notPlayingAdState_0", GameAdStateBase.jvm_notPlayingAdState_0)

GameAdStateBase.jvm_setGameIsReady_1 <- function(this, gameIsReady) {
}
JR.defineMethod(GameAdStateBase.jclass, "jm_setGameIsReady_1", GameAdStateBase.jvm_setGameIsReady_1)

GameAdStateBase.jvm_isGameIsReady_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(GameAdStateBase.jclass, "jm_isGameIsReady_0", GameAdStateBase.jvm_isGameIsReady_0)

GameAdStateBase.jvm_getAdvertisements_0 <- function(this) {
        return(this$advertisementsP)
}
JR.defineMethod(GameAdStateBase.jclass, "jm_getAdvertisements_0", GameAdStateBase.jvm_getAdvertisements_0)

GameAdStateBase.jvm_getAdConfiguration_0 <- function(this) {
        return(this$adConfigurationP)
}
JR.defineMethod(GameAdStateBase.jclass, "jm_getAdConfiguration_0", GameAdStateBase.jvm_getAdConfiguration_0)

GameAdStateBase.jvm_isOkayToShowPageAd_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(GameAdStateBase.jclass, "jm_isOkayToShowPageAd_0", GameAdStateBase.jvm_isOkayToShowPageAd_0)

GameAdStateBase.jvm_setOkayToShowAds_1 <- function(this, okayToShowAds) {
        this$okayToShowAdsP <- okayToShowAds
}
JR.defineMethod(GameAdStateBase.jclass, "jm_setOkayToShowAds_1", GameAdStateBase.jvm_setOkayToShowAds_1)

GameAdStateBase.jvm_isOkayToShowAds_0 <- function(this) {
        return(this$okayToShowAdsP)
}
JR.defineMethod(GameAdStateBase.jclass, "jm_isOkayToShowAds_0", GameAdStateBase.jvm_isOkayToShowAds_0)

GameAdStateBase.jvm_isEnabled_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(GameAdStateBase.jclass, "jm_isEnabled_0", GameAdStateBase.jvm_isEnabled_0)



