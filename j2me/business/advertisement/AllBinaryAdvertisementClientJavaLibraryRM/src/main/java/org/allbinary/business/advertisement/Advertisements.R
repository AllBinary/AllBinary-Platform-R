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

Advertisements.jclass <- JR.newClass("Advertisements", function() JObject.jclass, function() list(),
    list(bannerList = NULL, pageList = NULL, myRandomFactory = NULL), FALSE)
Advertisements.jclinitDone <- FALSE
Advertisements.jclinit <- function() {
    if (!Advertisements.jclinitDone) {
        Advertisements.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Advertisements.jfields <- function(this) {
    this$bannerList <- BasicArrayListD.jnew_0()
    this$pageList <- BasicArrayListD.jnew_0()
    this$myRandomFactory <- MyRandomFactory.jm_getInstance_0()
    invisible(NULL)
}
Advertisements.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Advertisements.jfields(this)
    invisible(this)
}
Advertisements.jnew_0 <- function() { this <- JR.newObject(Advertisements.jclass); Advertisements.jinit_0(this); this }

Advertisements.jvm_addPage_1 <- function(this, advertisementProcessorInterface) {
        if (!JR.send(this$pageList, "jm_contains_1", advertisementProcessorInterface)) {
            JR.send(this$pageList, "jm_add_1", advertisementProcessorInterface)
        }
}
JR.defineMethod(Advertisements.jclass, "jm_addPage_1", Advertisements.jvm_addPage_1)

Advertisements.jvm_startRandomPage_0 <- function(this) {
        size <- JR.send(this$pageList, "jm_size_0")
        if (size > 0) {
            random <- JR.send(this$myRandomFactory, "jm_getAbsoluteNextInt_1", size)
            advertisementProcessorInterface <- JR.aget(JR.get(this$pageList, "objectArray"), random)
            JR.send(advertisementProcessorInterface, "jm_start_0")
        }
}
JR.defineMethod(Advertisements.jclass, "jm_startRandomPage_0", Advertisements.jvm_startRandomPage_0)

Advertisements.jvm_processRandomPage_0 <- function(this) {
        if (JR.send(LockedUtil.jm_getInstance_0(), "jm_isLocked_0")) {
            size <- JR.send(this$pageList, "jm_size_0")
            if (size > 0) {
                random <- JR.send(this$myRandomFactory, "jm_getAbsoluteNextInt_1", size)
                advertisementProcessorInterface <- JR.aget(JR.get(this$pageList, "objectArray"), random)
                JR.send(advertisementProcessorInterface, "jm_process_0")
            }
        }
}
JR.defineMethod(Advertisements.jclass, "jm_processRandomPage_0", Advertisements.jvm_processRandomPage_0)

Advertisements.jvm_stopAllPage_0 <- function(this) {
        {
            index <- JR.send(this$pageList, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            advertisementProcessorInterface <- JR.aget(JR.get(this$pageList, "objectArray"), index)
            JR.send(advertisementProcessorInterface, "jm_stop_0")
            }
        }
}
JR.defineMethod(Advertisements.jclass, "jm_stopAllPage_0", Advertisements.jvm_stopAllPage_0)

Advertisements.jvm_addBanner_1 <- function(this, advertisementProcessorInterface) {
        if (!JR.send(this$bannerList, "jm_contains_1", advertisementProcessorInterface)) {
            JR.send(this$bannerList, "jm_add_1", advertisementProcessorInterface)
        }
}
JR.defineMethod(Advertisements.jclass, "jm_addBanner_1", Advertisements.jvm_addBanner_1)

Advertisements.jvm_startAll_0 <- function(this) {
        {
            index <- JR.send(this$bannerList, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            advertisementProcessorInterface <- JR.aget(JR.get(this$bannerList, "objectArray"), index)
            JR.send(advertisementProcessorInterface, "jm_start_0")
            }
        }
}
JR.defineMethod(Advertisements.jclass, "jm_startAll_0", Advertisements.jvm_startAll_0)

Advertisements.jvm_stopAllBanner_0 <- function(this) {
        {
            index <- JR.send(this$bannerList, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            advertisementProcessorInterface <- JR.aget(JR.get(this$bannerList, "objectArray"), index)
            JR.send(advertisementProcessorInterface, "jm_stop_0")
            }
        }
}
JR.defineMethod(Advertisements.jclass, "jm_stopAllBanner_0", Advertisements.jvm_stopAllBanner_0)

Advertisements.jvm_getBanner_1 <- function(this, index) {
        advertisementProcessorInterface <- JR.aget(JR.get(this$bannerList, "objectArray"), index)
        return(advertisementProcessorInterface)
}
JR.defineMethod(Advertisements.jclass, "jm_getBanner_1", Advertisements.jvm_getBanner_1)

Advertisements.jvm_stopAll_0 <- function(this) {
        JR.send(this, "jm_stopAllBanner_0")
        JR.send(this, "jm_stopAllPage_0")
}
JR.defineMethod(Advertisements.jclass, "jm_stopAll_0", Advertisements.jvm_stopAll_0)



