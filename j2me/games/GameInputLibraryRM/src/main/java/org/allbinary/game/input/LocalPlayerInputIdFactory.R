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
# package org.allbinary.game.input

LocalPlayerInputIdFactory.jclass <- JR.newClass("LocalPlayerInputIdFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, MAX_NUMBER_OF_PLAYERS = 0, MAX_FAST_DEVICEID = 0, deviceIdToplayerId = NULL, playerIdToDeviceId = NULL, playersInPlay = NULL, totalDevicesMapped = 0), FALSE)
LocalPlayerInputIdFactory.jcell_instance <- NULL
LocalPlayerInputIdFactory.jclinitDone <- FALSE
LocalPlayerInputIdFactory.jclinit <- function() {
    if (!LocalPlayerInputIdFactory.jclinitDone) {
        LocalPlayerInputIdFactory.jclinitDone <<- TRUE
        LocalPlayerInputIdFactory.jcell_instance <<- LocalPlayerInputIdFactory.jnew_0()
    }
    invisible(NULL)
}
LocalPlayerInputIdFactory.jstatic_instance <- function() { LocalPlayerInputIdFactory.jclinit(); LocalPlayerInputIdFactory.jcell_instance }
LocalPlayerInputIdFactory.jsetstatic_instance <- function(jvalue) { LocalPlayerInputIdFactory.jclinit(); LocalPlayerInputIdFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LocalPlayerInputIdFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$MAX_NUMBER_OF_PLAYERS <- 6
    this$MAX_FAST_DEVICEID <- 65
    this$deviceIdToplayerId <- JR.newArray(0, this$MAX_FAST_DEVICEID)
    this$playerIdToDeviceId <- JR.newArray(0, this$MAX_NUMBER_OF_PLAYERS)
    this$playersInPlay <- JR.newArray(FALSE, this$MAX_NUMBER_OF_PLAYERS)
    this$totalDevicesMapped <- 0
    invisible(NULL)
}

LocalPlayerInputIdFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LocalPlayerInputIdFactory.jfields(this)
        {
            index <- JR.i32(JR.alength(this$deviceIdToplayerId) - 1)
            while (index >= 0) {
            JR.aset(this$deviceIdToplayerId, index, JR.i32(-1))
                index <- JR.i32(index - 1)
            }
        }
    invisible(this)
}
LocalPlayerInputIdFactory.jnew_0 <- function() { this <- JR.newObject(LocalPlayerInputIdFactory.jclass); LocalPlayerInputIdFactory.jinit_0(this); this }

LocalPlayerInputIdFactory.jm_getInstance_0 <- function() {
        return(LocalPlayerInputIdFactory.jstatic_instance())
}

LocalPlayerInputIdFactory.jvm_getDeviceId_1 <- function(this, playerInputId) {
        return(JR.aget(this$playerIdToDeviceId, playerInputId))
}
JR.defineMethod(LocalPlayerInputIdFactory.jclass, "jm_getDeviceId_1", LocalPlayerInputIdFactory.jvm_getDeviceId_1)

LocalPlayerInputIdFactory.jvm_getPlayerForDevice_1 <- function(this, deviceId) {
        index <- 0
        if (deviceId < this$MAX_FAST_DEVICEID) {
            playerInputId <- JR.aget(this$deviceIdToplayerId, deviceId)
            if (playerInputId != JR.i32(-1)) {
                return(playerInputId)
            }
        } else {
            {
                index <- JR.i32(this$totalDevicesMapped - 1)
                while (index >= 0) {
                if (JR.aget(this$playerIdToDeviceId, index) == deviceId) {
                    return(index)
                }
                    index <- JR.i32(index - 1)
                }
            }
        }
        index <- this$totalDevicesMapped
        if (deviceId < this$MAX_FAST_DEVICEID) {
            JR.aset(this$deviceIdToplayerId, deviceId, index)
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Added DeviceId: "), "jm_appendint_1", deviceId), "jm_append_1", " beyond fast Id list")), this, "getPlayerForDevice")
        }
        JR.aset(this$playerIdToDeviceId, index, deviceId)
        JR.send(AnalogLocationInputFactory.jm_getInstance_0(), "jm_addPlayer_1", this$totalDevicesMapped)
        this$totalDevicesMapped <- JR.i32(this$totalDevicesMapped + 1)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Added DeviceId: "), "jm_appendint_1", deviceId), "jm_append_1", " at: "), "jm_appendint_1", index), "jm_append_1", " Total: "), "jm_appendint_1", this$totalDevicesMapped)), this, "getPlayerForDevice")
        return(index)
}
JR.defineMethod(LocalPlayerInputIdFactory.jclass, "jm_getPlayerForDevice_1", LocalPlayerInputIdFactory.jvm_getPlayerForDevice_1)

LocalPlayerInputIdFactory.jvm_getTotalDevicesInPlay_0 <- function(this) {
        total <- 0
        {
            index <- JR.i32(this$totalDevicesMapped - 1)
            while (index >= 0) {
            if (JR.aget(this$playersInPlay, index) == TRUE) {
                total <- JR.i32(total + 1)
            }
                index <- JR.i32(index - 1)
            }
        }
        return(total)
}
JR.defineMethod(LocalPlayerInputIdFactory.jclass, "jm_getTotalDevicesInPlay_0", LocalPlayerInputIdFactory.jvm_getTotalDevicesInPlay_0)

LocalPlayerInputIdFactory.jvm_isPlayerInPlay_1 <- function(this, playerInputId) {
        return(JR.aget(this$playersInPlay, playerInputId))
}
JR.defineMethod(LocalPlayerInputIdFactory.jclass, "jm_isPlayerInPlay_1", LocalPlayerInputIdFactory.jvm_isPlayerInPlay_1)

LocalPlayerInputIdFactory.jvm_setPlayerInPlay_1 <- function(this, playerInputId) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Setting PlayerInPlay with playerInputId: "), "jm_appendint_1", playerInputId)), this, "setPlayerInPlay")
        JR.aset(this$playersInPlay, playerInputId, TRUE)
}
JR.defineMethod(LocalPlayerInputIdFactory.jclass, "jm_setPlayerInPlay_1", LocalPlayerInputIdFactory.jvm_setPlayerInPlay_1)

LocalPlayerInputIdFactory.jvm_setPlayerOutOfPlay_1 <- function(this, playerInputId) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Setting PlayerOutOfPlay with playerInputId: "), "jm_appendint_1", playerInputId)), this, "setPlayerOutOfPlay")
        JR.aset(this$playersInPlay, playerInputId, FALSE)
}
JR.defineMethod(LocalPlayerInputIdFactory.jclass, "jm_setPlayerOutOfPlay_1", LocalPlayerInputIdFactory.jvm_setPlayerOutOfPlay_1)

LocalPlayerInputIdFactory.jvm_getPlayersInPlay_0 <- function(this) {
        return(this$playersInPlay)
}
JR.defineMethod(LocalPlayerInputIdFactory.jclass, "jm_getPlayersInPlay_0", LocalPlayerInputIdFactory.jvm_getPlayersInPlay_0)



