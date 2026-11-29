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
# package org.allbinary.game.layer.identification

GroupLayerManagerListener.jclass <- JR.newClass("GroupLayerManagerListener", function() LayerManagerEventListener.jclass, function() list(),
    list(logUtil = NULL, list = NULL), FALSE)
GroupLayerManagerListener.jcell_SINGLETON <- NULL
GroupLayerManagerListener.jclinitDone <- FALSE
GroupLayerManagerListener.jclinit <- function() {
    if (!GroupLayerManagerListener.jclinitDone) {
        GroupLayerManagerListener.jclinitDone <<- TRUE
        GroupLayerManagerListener.jcell_SINGLETON <<- GroupLayerManagerListener.jnew_0()
    }
    invisible(NULL)
}
GroupLayerManagerListener.jstatic_SINGLETON <- function() { GroupLayerManagerListener.jclinit(); GroupLayerManagerListener.jcell_SINGLETON }
GroupLayerManagerListener.jsetstatic_SINGLETON <- function(jvalue) { GroupLayerManagerListener.jclinit(); GroupLayerManagerListener.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

GroupLayerManagerListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

GroupLayerManagerListener.jinit_0 <- function(this) {
    LayerManagerEventListener.jinit_0(this)
    GroupLayerManagerListener.jfields(this)
        JR.send(LayerManagerEventHandler.jm_getInstance_0(), "jm_addListener_1", this)
    invisible(this)
}
GroupLayerManagerListener.jnew_0 <- function() { this <- JR.newObject(GroupLayerManagerListener.jclass); GroupLayerManagerListener.jinit_0(this); this }

GroupLayerManagerListener.jm_getInstance_0 <- function() {
        return(GroupLayerManagerListener.jstatic_SINGLETON())
}

GroupLayerManagerListener.jvm_clear_0 <- function(this) {
        groupList <- NULL
        size <- JR.send(this$list, "jm_size_0")
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            groupList <- JR.aget(JR.get(this$list, "objectArray"), index)
            JR.send(groupList, "jm_clear_0")
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_clear_0", GroupLayerManagerListener.jvm_clear_0)

GroupLayerManagerListener.jvm_getGroupSizeFromInterface_1 <- function(this, groupInterfaceCompositeInterface) {
        groupInterfaceArray <- JR.send(groupInterfaceCompositeInterface, "jm_getGroupInterface_0")
        return(JR.send(this, "jm_getGroupSize_1", JR.aget(groupInterfaceArray, 0)))
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_getGroupSizeFromInterface_1", GroupLayerManagerListener.jvm_getGroupSizeFromInterface_1)

GroupLayerManagerListener.jvm_getGroupSize_1 <- function(this, groupInterface) {
        id <- JR.send(groupInterface, "jm_getGroupId_0")
        return(JR.send(this, "jm_getGroupSizeById_1", id))
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_getGroupSize_1", GroupLayerManagerListener.jvm_getGroupSize_1)

GroupLayerManagerListener.jvm_getList_1 <- function(this, groupInterface) {
        id <- JR.send(groupInterface, "jm_getGroupId_0")
        return(JR.send(this, "jm_getListById_1", id))
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_getList_1", GroupLayerManagerListener.jvm_getList_1)

GroupLayerManagerListener.jvm_getListById_1 <- function(this, groupId) {
        groupList <- JR.aget(JR.get(this$list, "objectArray"), groupId)
        return(groupList)
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_getListById_1", GroupLayerManagerListener.jvm_getListById_1)

GroupLayerManagerListener.jvm_getGroupSizeById_1 <- function(this, groupId) {
        groupList <- JR.aget(JR.get(this$list, "objectArray"), groupId)
        size <- JR.send(groupList, "jm_size_0")
        return(size)
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_getGroupSizeById_1", GroupLayerManagerListener.jvm_getGroupSizeById_1)

GroupLayerManagerListener.jvm_areAllOtherGroupsEmpty_1 <- function(this, groupInterface) {
        id <- JR.send(groupInterface, "jm_getGroupId_0")
        size <- JR.send(this$list, "jm_size_0")
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            if (id != index) {
                groupSize <- JR.send(this, "jm_getGroupSizeById_1", index)
                if (groupSize != 0) {
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Group Size: "), "jm_appendint_1", groupSize)), this, "areAllOtherGroupsEmpty")
                    return(FALSE)
                }
            }
                index <- JR.i32(index - 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_areAllOtherGroupsEmpty_1", GroupLayerManagerListener.jvm_areAllOtherGroupsEmpty_1)

GroupLayerManagerListener.jvm_isIdInList_2 <- function(this, id, excludeGroupList) {
        size <- JR.send(excludeGroupList, "jm_size_0")
        groupInterfaceArray <- NULL
        groupInterface <- NULL
        groupId <- 0
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            groupInterfaceArray <- JR.aget(JR.get(excludeGroupList, "objectArray"), index)
            size2 <- JR.alength(groupInterfaceArray)
            {
                index2 <- 0
                while (index2 < size2) {
                groupInterface <- JR.aget(groupInterfaceArray, index2)
                groupId <- JR.send(groupInterface, "jm_getGroupId_0")
                if (groupId == id) {
                    return(TRUE)
                }
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index - 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_isIdInList_2", GroupLayerManagerListener.jvm_isIdInList_2)

GroupLayerManagerListener.jvm_areAllOtherGroupsLessThan_2 <- function(this, excludeGroupList, maxSize) {
        size <- JR.send(this$list, "jm_size_0")
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            if (!JR.send(this, "jm_isIdInList_2", index, excludeGroupList)) {
                groupSize <- JR.send(this, "jm_getGroupSizeById_1", index)
                if (groupSize >= maxSize) {
                    return(FALSE)
                }
            }
                index <- JR.i32(index - 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_areAllOtherGroupsLessThan_2", GroupLayerManagerListener.jvm_areAllOtherGroupsLessThan_2)

GroupLayerManagerListener.jvm_init_1 <- function(this, total) {
        while (JR.send(this$list, "jm_size_0") <= JR.i32(total + 1)) {
            JR.send(this$list, "jm_add_1", BasicArrayListD.jnew_0())
        }
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_init_1", GroupLayerManagerListener.jvm_init_1)

GroupLayerManagerListener.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_onEvent_1", GroupLayerManagerListener.jvm_onEvent_1)

GroupLayerManagerListener.jvm_onCreateLayerManagerEvent_1 <- function(this, layerManagerEvent) {
        layerInterface <- JR.send(layerManagerEvent, "jm_getLayerInterface_0")
        groupInterfaceArray <- JR.send(layerInterface, "jm_getGroupInterface_0")
        size <- JR.alength(groupInterfaceArray)
        id <- 0
        groupList <- NULL
        {
            index <- 0
            while (index < size) {
            id <- JR.send(JR.aget(groupInterfaceArray, index), "jm_getGroupId_0")
            groupList <- JR.aget(JR.get(this$list, "objectArray"), id)
            if (is.null(groupList)) {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "id: "), "jm_appendint_1", id)), this, "onCreateLayerManagerEvent")
            }
            if (!JR.send(groupList, "jm_contains_1", layerInterface)) {
                JR.send(groupList, "jm_add_1", layerInterface)
            } else {
                invisible(NULL)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_onCreateLayerManagerEvent_1", GroupLayerManagerListener.jvm_onCreateLayerManagerEvent_1)

GroupLayerManagerListener.jvm_onDeleteLayerManagerEvent_1 <- function(this, layerManagerEvent) {
        layerInterface <- JR.send(layerManagerEvent, "jm_getLayerInterface_0")
        groupInterfaceArray <- JR.send(layerInterface, "jm_getGroupInterface_0")
        size <- JR.alength(groupInterfaceArray)
        id <- 0
        groupList <- NULL
        {
            index <- 0
            while (index < size) {
            id <- JR.send(JR.aget(groupInterfaceArray, index), "jm_getGroupId_0")
            groupList <- JR.aget(JR.get(this$list, "objectArray"), id)
            JR.send(groupList, "jm_remove_1", layerInterface)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_onDeleteLayerManagerEvent_1", GroupLayerManagerListener.jvm_onDeleteLayerManagerEvent_1)

GroupLayerManagerListener.jvm_log_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        GROUP <- "Group: "
        SPACE <- JR.get(CommonSeps.jm_getInstance_0(), "SPACE")
        TOTAL_LABEL <- JR.get(CommonLabels.jm_getInstance_0(), "TOTAL_LABEL")
        size <- JR.send(this$list, "jm_size_0")
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            groupList <- JR.aget(JR.get(this$list, "objectArray"), index)
            JR.send(stringBuffer, "jm_append_1", GROUP)
            JR.send(stringBuffer, "jm_appendint_1", index)
            JR.send(stringBuffer, "jm_append_1", SPACE)
            JR.send(stringBuffer, "jm_append_1", TOTAL_LABEL)
            JR.send(stringBuffer, "jm_appendint_1", JR.send(groupList, "jm_size_0"))
            JR.send(stringBuffer, "jm_append_1", SPACE)
                index <- JR.i32(index - 1)
            }
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "log")
}
JR.defineMethod(GroupLayerManagerListener.jclass, "jm_log_0", GroupLayerManagerListener.jvm_log_0)



