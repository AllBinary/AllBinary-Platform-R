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
# package org.allbinary.game.part

MakeCountedPartsSingletonArrayFactory.jclass <- JR.newClass("MakeCountedPartsSingletonArrayFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, list = NULL), FALSE)
MakeCountedPartsSingletonArrayFactory.jcell_instance <- NULL
MakeCountedPartsSingletonArrayFactory.jclinitDone <- FALSE
MakeCountedPartsSingletonArrayFactory.jclinit <- function() {
    if (!MakeCountedPartsSingletonArrayFactory.jclinitDone) {
        MakeCountedPartsSingletonArrayFactory.jclinitDone <<- TRUE
        MakeCountedPartsSingletonArrayFactory.jcell_instance <<- MakeCountedPartsSingletonArrayFactory.jnew_0()
    }
    invisible(NULL)
}
MakeCountedPartsSingletonArrayFactory.jstatic_instance <- function() { MakeCountedPartsSingletonArrayFactory.jclinit(); MakeCountedPartsSingletonArrayFactory.jcell_instance }
MakeCountedPartsSingletonArrayFactory.jsetstatic_instance <- function(jvalue) { MakeCountedPartsSingletonArrayFactory.jclinit(); MakeCountedPartsSingletonArrayFactory.jcell_instance <<- jvalue; invisible(jvalue) }

MakeCountedPartsSingletonArrayFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$list <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    invisible(NULL)
}
MakeCountedPartsSingletonArrayFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MakeCountedPartsSingletonArrayFactory.jfields(this)
    invisible(this)
}
MakeCountedPartsSingletonArrayFactory.jnew_0 <- function() { this <- JR.newObject(MakeCountedPartsSingletonArrayFactory.jclass); MakeCountedPartsSingletonArrayFactory.jinit_0(this); this }

MakeCountedPartsSingletonArrayFactory.jm_getInstance_0 <- function() {
        return(MakeCountedPartsSingletonArrayFactory.jstatic_instance())
}

MakeCountedPartsSingletonArrayFactory.jvm_getUpdated_1 <- function(this, partInterfaceArray) {
        this$list <- BasicArrayListD.jnew_0()
        {
            index <- 0
            while (index < JR.alength(partInterfaceArray)) {
            JR.send(this$list, "jm_add_1", JR.aget(partInterfaceArray, index))
                index <- JR.i32(index + 1)
            }
        }
        countedBasicArrayList <- JR.send(CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance_0(), "jm_getList_0")
        layerInterfaceFactoryInterface <- NULL
        size <- JR.send(countedBasicArrayList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            layerInterfaceFactoryInterface <- JR.aget(JR.get(countedBasicArrayList, "objectArray"), index)
            JR.send(this$list, "jm_add_1", CountedLayerInterfaceFactoryPart.jnew_2(0, layerInterfaceFactoryInterface))
                index <- JR.i32(index + 1)
            }
        }
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Total Parts: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$list, "jm_size_0"))
        JR.send(stringBuffer, "jm_append_1", " Counted: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(countedBasicArrayList, "jm_size_0"))
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(commonStrings, "GET_INSTANCE"))
        newPartInterfaceArray <- JR.newArray(NULL, JR.send(this$list, "jm_size_0"))
        newSize <- JR.alength(newPartInterfaceArray)
        {
            index <- 0
            while (index < newSize) {
            JR.aset(newPartInterfaceArray, index, JR.send(this$list, "jm_get_1", index))
                index <- JR.i32(index + 1)
            }
        }
        return(newPartInterfaceArray)
}
JR.defineMethod(MakeCountedPartsSingletonArrayFactory.jclass, "jm_getUpdated_1", MakeCountedPartsSingletonArrayFactory.jvm_getUpdated_1)



