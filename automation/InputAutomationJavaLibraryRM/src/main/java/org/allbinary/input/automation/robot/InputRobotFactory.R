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
# package org.allbinary.input.automation.robot

InputRobotFactory.jclass <- JR.newClass("InputRobotFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, hashtable = NULL, helpSetListenerInterface = NULL), FALSE)
InputRobotFactory.jcell_inputRobotFactory <- NULL
InputRobotFactory.jclinitDone <- FALSE
InputRobotFactory.jclinit <- function() {
    if (!InputRobotFactory.jclinitDone) {
        InputRobotFactory.jclinitDone <<- TRUE
        InputRobotFactory.jcell_inputRobotFactory <<- InputRobotFactory.jnew_0()
    }
    invisible(NULL)
}
InputRobotFactory.jstatic_inputRobotFactory <- function() { InputRobotFactory.jclinit(); InputRobotFactory.jcell_inputRobotFactory }
InputRobotFactory.jsetstatic_inputRobotFactory <- function(jvalue) { InputRobotFactory.jclinit(); InputRobotFactory.jcell_inputRobotFactory <<- jvalue; invisible(jvalue) }

InputRobotFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
    invisible(NULL)
}

InputRobotFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputRobotFactory.jfields(this)
        jcaught1 <- tryCatch({
            graphenv <- GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0()
            screens <- JR.send(graphenv, "jm_getScreenDevices_0")
            inputRobotInterface <- NULL
            {
                i <- 0
                while (i < JR.alength(screens)) {
                inputRobotInterface <- InputRobot.jnew_1(JR.aget(screens, i))
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Adding Robot: ", JR.str(JR.send(inputRobotInterface, "jm_getName_0"))), this, "getRobots")
                JR.send(JR.send(this, "jm_get_0"), "jm_put_2", JR.send(inputRobotInterface, "jm_getName_0"), inputRobotInterface)
                    i <- JR.i32(i + 1)
                }
            }
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Robots: ", JR.str(JR.send(this$hashtable, "jm_size_0"))), this, "getRobots")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
InputRobotFactory.jnew_0 <- function() { this <- JR.newObject(InputRobotFactory.jclass); InputRobotFactory.jinit_0(this); this }

InputRobotFactory.jm_getInstance_0 <- function() {
        return(InputRobotFactory.jstatic_inputRobotFactory())
}

InputRobotFactory.jvm_addListener_1 <- function(this, helpSetListenerInterface) {
        this$helpSetListenerInterface <- helpSetListenerInterface
}
JR.defineMethod(InputRobotFactory.jclass, "jm_addListener_1", InputRobotFactory.jvm_addListener_1)

InputRobotFactory.jvm_add_1 <- function(this, inputRobotInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Adding InputRobotInterface: ", JR.str(JR.send(inputRobotInterface, "jm_getName_0"))), this, "add")
        JR.send(JR.send(this, "jm_get_0"), "jm_put_2", JR.send(inputRobotInterface, "jm_getName_0"), inputRobotInterface)
        helpSet <- JR.send(inputRobotInterface, "jm_getHelpSet_0")
        if (!is.null(this$helpSetListenerInterface)) {
            if (!is.null(helpSet)) {
                if (!JavaHelpSetNotifier.jm_isNotified_1(helpSet)) {
                    helpSetEvent <- HelpSetEvent.jnew_3(this, helpSet, HelpSetEvent.jstatic_HELPSET_ADDED())
                    JR.send(this$helpSetListenerInterface, "jm_helpSetAdded_1", helpSetEvent)
                }
            } else {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Null HelpSet For: ", JR.str(JR.send(inputRobotInterface, "jm_getName_0"))), this, "add")
            }
        } else {
            JR.send(this$logUtil, "jm_putF_3", "No HelpSet Listener", this, "add")
        }
}
JR.defineMethod(InputRobotFactory.jclass, "jm_add_1", InputRobotFactory.jvm_add_1)

InputRobotFactory.jvm_loadLibraries_0 <- function(this) {
        set <- JR.send(JR.send(this, "jm_get_0"), "jm_keySet_0")
        JR.send(this$logUtil, "jm_putF_3", "Loading Libraries", this, "loadLibraries")
        nameArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(nameArray)
        {
            index <- 0
            while (index < size) {
            inputRobotInterface <- JR.send(InputRobotFactory.jm_getInstance_0(), "jm_get_1", JR.aget(nameArray, index))
            InputRobotFactory.jm_loadLibrary_1(inputRobotInterface)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(InputRobotFactory.jclass, "jm_loadLibraries_0", InputRobotFactory.jvm_loadLibraries_0)

InputRobotFactory.jm_loadLibraries_1 <- function(collection) {
        logUtil <- LogUtil.jm_getInstance_0()
        JR.send(logUtil, "jm_putF_3", "Loading Libraries", "InputRobotFactory", "loadLibraries")
        iterator <- JR.send(collection, "jm_iterator_0")
        while (JR.send(iterator, "jm_hasNext_0")) {
            InputRobotFactory.jm_loadLibrary_1(JR.send(iterator, "jm_next_0"))
        }
}

InputRobotFactory.jm_loadLibrary_1 <- function(inputRobotInterface) {
        logUtil <- LogUtil.jm_getInstance_0()
        if (InterfaceUtil.jm_isImplemented_2("SecuredNativeLibraryInterface", inputRobotInterface)) {
            JR.send(logUtil, "jm_putF_3", JR.concat("Loading Library: ", JR.str(JR.send(inputRobotInterface, "jm_getName_0"))), "InputRobotFactory", "loadLibraries")
            securedNativeLibraryInterface <- inputRobotInterface
            JR.send(securedNativeLibraryInterface, "jm_load_0")
        }
}

InputRobotFactory.jvm_unloadLibraries_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Unloading Libraries", this, "unloadLibraries")
        set <- JR.send(JR.send(this, "jm_get_0"), "jm_keySet_0")
        inputRobotInterface <- NULL
        inputRobotArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(inputRobotArray)
        {
            index <- 0
            while (index < size) {
            inputRobotInterface <- JR.send(this, "jm_get_1", JR.aget(inputRobotArray, index))
            if (InterfaceUtil.jm_isImplemented_2("SecuredNativeLibraryInterface", inputRobotInterface)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Unloading Library: ", JR.str(JR.send(inputRobotInterface, "jm_getName_0"))), this, "unloadLibraries")
                securedNativeLibraryInterface <- inputRobotInterface
                JR.send(securedNativeLibraryInterface, "jm_unload_0")
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(InputRobotFactory.jclass, "jm_unloadLibraries_0", InputRobotFactory.jvm_unloadLibraries_0)

InputRobotFactory.jvm_get_0 <- function(this) {
        return(this$hashtable)
}
JR.defineMethod(InputRobotFactory.jclass, "jm_get_0", InputRobotFactory.jvm_get_0)

InputRobotFactory.jvm_get_1 <- function(this, name) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Getting Robot: ", JR.str(name)), this, "getRobots")
        return(JR.send(this$hashtable, "jm_get_1", name))
}
JR.defineMethod(InputRobotFactory.jclass, "jm_get_1", InputRobotFactory.jvm_get_1)



