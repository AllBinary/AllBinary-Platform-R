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
# package org.allbinary.input.automation.actions.script.condition

BasicProfileActionScriptCondition.jclass <- JR.newClass("BasicProfileActionScriptCondition", function() ProfileActionScriptItem.jclass, function() list(ProfileActionScriptConditionInterface.jclass),
    list(logUtil = NULL, profileActionProcessorInterfaceVector = NULL, profileActionConditionInterfaceVector = NULL), FALSE)
BasicProfileActionScriptCondition.jclinitDone <- FALSE
BasicProfileActionScriptCondition.jclinit <- function() {
    if (!BasicProfileActionScriptCondition.jclinitDone) {
        BasicProfileActionScriptCondition.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicProfileActionScriptCondition.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicProfileActionScriptCondition.jinit_2 <- function(this, label, node) {
        ProfileActionScriptItem.jinit_2(this, label, node)
        BasicProfileActionScriptCondition.jfields(this)
        JR.send(this, "jm_init_0")
        nodeList <- JR.send(node, "jm_getChildNodes_0")
        {
            index <- 0
            while (index < JR.send(nodeList, "jm_getLength_0")) {
            actionItemNode <- JR.send(nodeList, "jm_item_1", index)
            if (JR.same(JR.send(actionItemNode, "jm_getNodeType_0"), Node.jstatic_ELEMENT_NODE())) {
                if (JR.send(JR.send(actionItemNode, "jm_getNodeName_0"), "jm_compareTo_1", GenericProfileActionScriptConditionData.jstatic_NAME()) == 0) {
                    JR.send(this, "jm_addCondition_1", ProfileActionScriptConditionFactory.jm_getInstance_1(actionItemNode))
                } else if (JR.send(JR.send(actionItemNode, "jm_getNodeName_0"), "jm_compareTo_1", GenericProfileActionScriptInputData.jstatic_NAME()) == 0) {
                    JR.send(this, "jm_addProcessor_1", ProfileActionScriptInputFactory.jm_getInstance_1(actionItemNode))
                } else if (JR.send(JR.send(actionItemNode, "jm_getNodeName_0"), "jm_compareTo_1", GenericProfileActionScriptOutputData.jstatic_NAME()) == 0) {
                    JR.send(this, "jm_addProcessor_1", ProfileActionScriptOutputFactory.jm_getInstance_1(actionItemNode))
                }
            }
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
BasicProfileActionScriptCondition.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicProfileActionScriptCondition.jclass); BasicProfileActionScriptCondition.jinit_2(this, jp1, jp2); this }

BasicProfileActionScriptCondition.jinit_1 <- function(this, label) {
        ProfileActionScriptItem.jinit_1(this, label)
        BasicProfileActionScriptCondition.jfields(this)
        JR.send(this, "jm_init_0")
    invisible(this)
}
BasicProfileActionScriptCondition.jnew_1 <- function(jp1) { this <- JR.newObject(BasicProfileActionScriptCondition.jclass); BasicProfileActionScriptCondition.jinit_1(this, jp1); this }

BasicProfileActionScriptCondition.jvm_addProcessorNodes_1 <- function(this, node) {
        nodeList <- JR.send(node, "jm_getChildNodes_0")
        {
            index <- 0
            while (index < JR.send(nodeList, "jm_getLength_0")) {
            processorActionItemNode <- JR.send(nodeList, "jm_item_1", index)
            if (JR.send(JR.send(processorActionItemNode, "jm_getNodeName_0"), "jm_compareTo_1", GenericProfileActionScriptInputData.jstatic_NAME()) == 0) {
                JR.send(this, "jm_addProcessor_1", ProfileActionScriptInputFactory.jm_getInstance_1(processorActionItemNode))
            } else if (JR.send(JR.send(processorActionItemNode, "jm_getNodeName_0"), "jm_compareTo_1", GenericProfileActionScriptOutputData.jstatic_NAME()) == 0) {
                JR.send(this, "jm_addProcessor_1", ProfileActionScriptOutputFactory.jm_getInstance_1(processorActionItemNode))
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_addProcessorNodes_1", BasicProfileActionScriptCondition.jvm_addProcessorNodes_1)

BasicProfileActionScriptCondition.jvm_init_0 <- function(this) {
        JR.send(this, "jm_setProfileActionProcessorInterfaceVector_1", BasicArrayListD.jnew_0())
        JR.send(this, "jm_setProfileActionConditionInterfaceVector_1", BasicArrayListD.jnew_0())
        JR.send(JR.send(this, "jm_getJPopupMenu_0"), "jm_add_1", JR.send(this, "jm_getConditionJPopupMenu_0"))
        JR.send(JR.send(this, "jm_getJPopupMenu_0"), "jm_add_1", JR.send(this, "jm_getInputJPopupMenu_0"))
        JR.send(JR.send(this, "jm_getJPopupMenu_0"), "jm_add_1", JR.send(this, "jm_getOutputJPopupMenu_0"))
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_init_0", BasicProfileActionScriptCondition.jvm_init_0)

BasicProfileActionScriptCondition.jvm_getConditionJPopupMenu_0 <- function(this) {
        jMenu <- JMenu.jnew_1(ProfileActionScriptItem.jstatic_NEW_CONDITION())
        jMenuItemColorAt <- JMenuItem.jnew_1(ProfileActionScriptItem.jstatic_NEW_COLOR_AT())
        jMenuItemAlways <- JMenuItem.jnew_1(ProfileActionScriptItem.jstatic_NEW_ALWAYS())
        jMenuItemTimeInterval <- JMenuItem.jnew_1(ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL())
        JR.send(jMenuItemColorAt, "jm_addActionListener_1", this)
        JR.send(jMenuItemAlways, "jm_addActionListener_1", this)
        JR.send(jMenuItemTimeInterval, "jm_addActionListener_1", this)
        JR.send(jMenu, "jm_add_1", jMenuItemColorAt)
        JR.send(jMenu, "jm_add_1", jMenuItemAlways)
        JR.send(jMenu, "jm_add_1", jMenuItemTimeInterval)
        return(jMenu)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_getConditionJPopupMenu_0", BasicProfileActionScriptCondition.jvm_getConditionJPopupMenu_0)

BasicProfileActionScriptCondition.jvm_getInputJPopupMenu_0 <- function(this) {
        jMenu <- JMenu.jnew_1(ProfileActionScriptItem.jstatic_NEW_INPUT())
        jMenuItemKey <- JMenuItem.jnew_1(ProfileActionScriptItem.jstatic_NEW_KEY_INPUT())
        jMenuItemMouse <- JMenuItem.jnew_1(ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT())
        jMenuItemJoystick <- JMenuItem.jnew_1(ProfileActionScriptItem.jstatic_NEW_JOYSTICK_INPUT())
        JR.send(jMenuItemKey, "jm_addActionListener_1", this)
        JR.send(jMenuItemMouse, "jm_addActionListener_1", this)
        JR.send(jMenuItemJoystick, "jm_addActionListener_1", this)
        JR.send(jMenu, "jm_add_1", jMenuItemKey)
        JR.send(jMenu, "jm_add_1", jMenuItemMouse)
        JR.send(jMenu, "jm_add_1", jMenuItemJoystick)
        return(jMenu)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_getInputJPopupMenu_0", BasicProfileActionScriptCondition.jvm_getInputJPopupMenu_0)

BasicProfileActionScriptCondition.jvm_getOutputJPopupMenu_0 <- function(this) {
        jMenu <- JMenu.jnew_1(ProfileActionScriptItem.jstatic_NEW_OUTPUT())
        jMenuItemImage <- JMenuItem.jnew_1(ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT())
        JR.send(jMenuItemImage, "jm_addActionListener_1", this)
        JR.send(jMenu, "jm_add_1", jMenuItemImage)
        return(jMenu)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_getOutputJPopupMenu_0", BasicProfileActionScriptCondition.jvm_getOutputJPopupMenu_0)

BasicProfileActionScriptCondition.jvm_addProcessor_1 <- function(this, profileActionProcessorInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "addInput")
        JR.send(JR.send(this, "jm_getProfileActionProcessorInterfaceVector_0"), "jm_add_1", profileActionProcessorInterface)
        JR.send(this, "jm_add_1", profileActionProcessorInterface)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_addProcessor_1", BasicProfileActionScriptCondition.jvm_addProcessor_1)

BasicProfileActionScriptCondition.jvm_removeProcessor_1 <- function(this, profileActionProcessorInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "removeInput")
        JR.send(JR.send(this, "jm_getProfileActionProcessorInterfaceVector_0"), "jm_remove_1", profileActionProcessorInterface)
        JR.send(this, "jm_remove_1", profileActionProcessorInterface)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_removeProcessor_1", BasicProfileActionScriptCondition.jvm_removeProcessor_1)

BasicProfileActionScriptCondition.jvm_removeCondition_1 <- function(this, profileActionScriptNodeInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "removeCondition")
        JR.send(JR.send(this, "jm_getProfileActionConditionInterfaceVector_0"), "jm_remove_1", profileActionScriptNodeInterface)
        JR.send(this, "jm_remove_1", profileActionScriptNodeInterface)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_removeCondition_1", BasicProfileActionScriptCondition.jvm_removeCondition_1)

BasicProfileActionScriptCondition.jvm_addCondition_1 <- function(this, profileActionScriptNodeInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "addCondition")
        JR.send(JR.send(this, "jm_getProfileActionConditionInterfaceVector_0"), "jm_add_1", profileActionScriptNodeInterface)
        JR.send(this, "jm_add_1", profileActionScriptNodeInterface)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_addCondition_1", BasicProfileActionScriptCondition.jvm_addCondition_1)

BasicProfileActionScriptCondition.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", GenericProfileActionScriptConditionData.jstatic_NAME())
        profileActionConditionInterfaceVector <- JR.send(this, "jm_getProfileActionConditionInterfaceVector_0")
        size <- JR.send(profileActionConditionInterfaceVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            profileActionConditionInterface <- JR.send(profileActionConditionInterfaceVector, "jm_get_1", index)
            JR.send(node, "jm_appendChild_1", JR.send(profileActionConditionInterface, "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        profileActionProcessorInterfaceVector <- JR.send(this, "jm_getProfileActionProcessorInterfaceVector_0")
        size2 <- JR.send(profileActionProcessorInterfaceVector, "jm_size_0")
        {
            index <- 0
            while (index < size2) {
            profileActionProcessorInterface <- JR.send(profileActionProcessorInterfaceVector, "jm_get_1", index)
            JR.send(node, "jm_appendChild_1", JR.send(profileActionProcessorInterface, "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_toXmlNode_1", BasicProfileActionScriptCondition.jvm_toXmlNode_1)

BasicProfileActionScriptCondition.jvm_getProfileActionConditionInterfaceVector_0 <- function(this) {
        return(this$profileActionConditionInterfaceVector)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_getProfileActionConditionInterfaceVector_0", BasicProfileActionScriptCondition.jvm_getProfileActionConditionInterfaceVector_0)

BasicProfileActionScriptCondition.jvm_setProfileActionConditionInterfaceVector_1 <- function(this, profileActionConditionInterfaceVector) {
        this$profileActionConditionInterfaceVector <- profileActionConditionInterfaceVector
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_setProfileActionConditionInterfaceVector_1", BasicProfileActionScriptCondition.jvm_setProfileActionConditionInterfaceVector_1)

BasicProfileActionScriptCondition.jvm_actionPerformed_1 <- function(this, actionEvent) {
        jcaught1 <- tryCatch({
            JR.sendSuper(BasicProfileActionScriptCondition.jclass, this, "jm_actionPerformed_1", actionEvent)
            if (JR.send(JR.send(actionEvent, "jm_getActionCommand_0"), "jm_compareTo_1", ProfileActionScriptItem.jstatic_DELETE()) == 0) {
                if (JR.instanceOf(JR.send(this, "jm_getParent_0"), ProfileActionScriptNodeInterface.jclass)) {
                    profileActionScriptNodeInterface <- JR.send(this, "jm_getParent_0")
                    JR.send(profileActionScriptNodeInterface, "jm_removeCondition_1", this)
                    JR.send(JR.send(JTreeInterfaceFactory.jm_getInstance_0(), "jm_getJTreeInterface_0"), "jm_updateJTree_0")
                }
            } else if (JR.send(JR.send(actionEvent, "jm_getActionCommand_0"), "jm_compareTo_1", ProfileActionScriptItem.jstatic_NEW_COLOR_AT()) == 0) {
                JR.send(this, "jm_addCondition_1", ColorAtActionScriptCondition.jnew_0())
                JR.send(this, "jm_updateTree_0")
            } else if (JR.send(JR.send(actionEvent, "jm_getActionCommand_0"), "jm_compareTo_1", ProfileActionScriptItem.jstatic_NEW_ALWAYS()) == 0) {
                JR.send(this, "jm_addCondition_1", AlwaysActionScriptCondition.jnew_0())
                JR.send(this, "jm_updateTree_0")
            } else if (JR.send(JR.send(actionEvent, "jm_getActionCommand_0"), "jm_compareTo_1", ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL()) == 0) {
                JR.send(this, "jm_addCondition_1", TimeIntervalActionScriptCondition.jnew_0())
                JR.send(this, "jm_updateTree_0")
            } else if (JR.send(JR.send(actionEvent, "jm_getActionCommand_0"), "jm_compareTo_1", ProfileActionScriptItem.jstatic_NEW_KEY_INPUT()) == 0) {
                JR.send(this, "jm_addProcessor_1", KeyboardActionScriptInput.jnew_0())
                JR.send(this, "jm_updateTree_0")
            } else if (JR.send(JR.send(actionEvent, "jm_getActionCommand_0"), "jm_compareTo_1", ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT()) == 0) {
                JR.send(this, "jm_addProcessor_1", MouseActionScriptInput.jnew_0())
                JR.send(this, "jm_updateTree_0")
            } else if (JR.send(JR.send(actionEvent, "jm_getActionCommand_0"), "jm_compareTo_1", ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT()) == 0) {
                JR.send(this, "jm_addProcessor_1", ImageActionScriptOutput.jnew_0())
                JR.send(this, "jm_updateTree_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Error", this, "actionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_actionPerformed_1", BasicProfileActionScriptCondition.jvm_actionPerformed_1)

BasicProfileActionScriptCondition.jvm_getProfileActionProcessorInterfaceVector_0 <- function(this) {
        return(this$profileActionProcessorInterfaceVector)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_getProfileActionProcessorInterfaceVector_0", BasicProfileActionScriptCondition.jvm_getProfileActionProcessorInterfaceVector_0)

BasicProfileActionScriptCondition.jvm_setProfileActionProcessorInterfaceVector_1 <- function(this, profileActionProcessorInterfaceVector) {
        this$profileActionProcessorInterfaceVector <- profileActionProcessorInterfaceVector
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_setProfileActionProcessorInterfaceVector_1", BasicProfileActionScriptCondition.jvm_setProfileActionProcessorInterfaceVector_1)

BasicProfileActionScriptCondition.jvm_updateTree_0 <- function(this) {
        JR.send(JR.send(JTreeInterfaceFactory.jm_getInstance_0(), "jm_getJTreeInterface_0"), "jm_updateJTree_0")
        treePath <- TreePath.jnew_1(this)
        JR.send(JR.send(JR.send(JTreeInterfaceFactory.jm_getInstance_0(), "jm_getJTreeInterface_0"), "jm_getActionScriptJTree_0"), "jm_expandPath_1", treePath)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_updateTree_0", BasicProfileActionScriptCondition.jvm_updateTree_0)

BasicProfileActionScriptCondition.jvm_shouldProcess_1 <- function(this, frame) {
        profileActionConditionInterfaceVector <- JR.send(this, "jm_getProfileActionConditionInterfaceVector_0")
        size <- JR.send(profileActionConditionInterfaceVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            profileActionScriptConditionInterface <- JR.send(profileActionConditionInterfaceVector, "jm_get_1", index)
            if (!JR.send(profileActionScriptConditionInterface, "jm_shouldProcess_1", frame)) {
                return(FALSE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_shouldProcess_1", BasicProfileActionScriptCondition.jvm_shouldProcess_1)

BasicProfileActionScriptCondition.jvm_process_1 <- function(this, frame) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Start - Processing "), "jm_appendint_1", JR.send(JR.send(this, "jm_getProfileActionProcessorInterfaceVector_0"), "jm_size_0")), "jm_append_1", " inputs")), this, JR.get(this$commonStrings, "PROCESS"))
        profileActionProcessorInterfaceVector <- JR.send(this, "jm_getProfileActionProcessorInterfaceVector_0")
        size <- JR.send(profileActionProcessorInterfaceVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            profileActionScriptProcessorInterface <- JR.send(profileActionProcessorInterfaceVector, "jm_get_1", index)
            JR.send(profileActionScriptProcessorInterface, "jm_process_1", frame)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(BasicProfileActionScriptCondition.jclass, "jm_process_1", BasicProfileActionScriptCondition.jvm_process_1)



