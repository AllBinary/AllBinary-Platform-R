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
# package org.allbinary.input.automation.robot.osgi

InputAutomationRobotBundleActivator.jclass <- JR.newClass("InputAutomationRobotBundleActivator", function() JObject.jclass, function() list(BundleActivator.jclass),
    list(logUtil = NULL, commonStrings = NULL, inputRobotInterface = NULL, serviceFactory = NULL), FALSE)
InputAutomationRobotBundleActivator.jclinitDone <- FALSE
InputAutomationRobotBundleActivator.jclinit <- function() {
    if (!InputAutomationRobotBundleActivator.jclinitDone) {
        InputAutomationRobotBundleActivator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationRobotBundleActivator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InputAutomationRobotBundleActivator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationRobotBundleActivator.jfields(this)
        JR.send(this, "jm_init_0")
    invisible(this)
}
InputAutomationRobotBundleActivator.jnew_0 <- function() { this <- JR.newObject(InputAutomationRobotBundleActivator.jclass); InputAutomationRobotBundleActivator.jinit_0(this); this }

InputAutomationRobotBundleActivator.jvm_init_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_init_0", InputAutomationRobotBundleActivator.jvm_init_0)

InputAutomationRobotBundleActivator.jvm_registerAsService_1 <- function(this, bundleContext) {
        OSGIActivatorUtil.jm_registerAsService_3(bundleContext, JR.send(this, "jm_getServiceFactory_0"), JR.send("InputAutomationRobotServiceInterface", "jm_getName_0"))
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_registerAsService_1", InputAutomationRobotBundleActivator.jvm_registerAsService_1)

InputAutomationRobotBundleActivator.jvm_getInputAutomationRobotChangeListener_1 <- function(this, context) {
        serviceReference <- JR.send(context, "jm_getServiceReference_1", JR.send("InputAutomationRobotChangeListener", "jm_getName_0"))
        if (!is.null(serviceReference)) {
            inputAutomationRobotChangeListener <- JR.send(context, "jm_getService_1", serviceReference)
            if (is.null(inputAutomationRobotChangeListener)) {
                JR.throw(Exception.jnew_1("No Service For ServiceReference"))
            }
            return(inputAutomationRobotChangeListener)
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("No ServiceReference: ", JR.str(JR.send("InputAutomationRobotChangeListener", "jm_getName_0"))), this, "getInputAutomationRobotChangeListener")
            return(NULL)
        }
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_getInputAutomationRobotChangeListener_1", InputAutomationRobotBundleActivator.jvm_getInputAutomationRobotChangeListener_1)

InputAutomationRobotBundleActivator.jvm_addRobots_1 <- function(this, context) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "addRobots")
            inputAutomationRobotChangeListener <- JR.send(this, "jm_getInputAutomationRobotChangeListener_1", context)
            if (!is.null(inputAutomationRobotChangeListener)) {
                {
                    index <- 0
                    while (index < JR.alength(JR.send(this, "jm_getInputRobotInterface_0"))) {
                    inputAutomationRobotChangeEvent <- InputAutomationRobotUtil.jm_getChangeEvent_1(JR.aget(JR.send(this, "jm_getInputRobotInterface_0"), index))
                    JR.send(inputAutomationRobotChangeListener, "jm_onAdd_1", inputAutomationRobotChangeEvent)
                        index <- JR.i32(index + 1)
                    }
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "EXCEPTION"), this, "addModules")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_addRobots_1", InputAutomationRobotBundleActivator.jvm_addRobots_1)

InputAutomationRobotBundleActivator.jvm_removeRobots_1 <- function(this, context) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "removeRobots")
            inputAutomationRobotChangeListener <- JR.send(this, "jm_getInputAutomationRobotChangeListener_1", context)
            if (!is.null(inputAutomationRobotChangeListener)) {
                {
                    index <- 0
                    while (index < JR.alength(JR.send(this, "jm_getInputRobotInterface_0"))) {
                    inputAutomationRobotChangeEvent <- InputAutomationRobotUtil.jm_getChangeEvent_1(JR.aget(JR.send(this, "jm_getInputRobotInterface_0"), index))
                    JR.send(inputAutomationRobotChangeListener, "jm_onRemove_1", inputAutomationRobotChangeEvent)
                        index <- JR.i32(index + 1)
                    }
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "EXCEPTION"), this, "removeRobots")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_removeRobots_1", InputAutomationRobotBundleActivator.jvm_removeRobots_1)

InputAutomationRobotBundleActivator.jvm_start_1 <- function(this, context) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "START"))
        JR.send(this, "jm_addRobots_1", context)
        JR.send(this, "jm_registerAsService_1", context)
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_start_1", InputAutomationRobotBundleActivator.jvm_start_1)

InputAutomationRobotBundleActivator.jvm_stop_1 <- function(this, context) {
        JR.send(this$logUtil, "jm_putF_3", "Stop", this, JR.get(this$commonStrings, "START"))
        JR.send(this, "jm_removeRobots_1", context)
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_stop_1", InputAutomationRobotBundleActivator.jvm_stop_1)

InputAutomationRobotBundleActivator.jvm_getServiceFactory_0 <- function(this) {
        return(this$serviceFactory)
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_getServiceFactory_0", InputAutomationRobotBundleActivator.jvm_getServiceFactory_0)

InputAutomationRobotBundleActivator.jvm_setServiceFactory_1 <- function(this, serviceObject) {
        this$serviceFactory <- serviceObject
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_setServiceFactory_1", InputAutomationRobotBundleActivator.jvm_setServiceFactory_1)

InputAutomationRobotBundleActivator.jvm_getInputRobotInterface_0 <- function(this) {
        return(this$inputRobotInterface)
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_getInputRobotInterface_0", InputAutomationRobotBundleActivator.jvm_getInputRobotInterface_0)

InputAutomationRobotBundleActivator.jvm_setInputRobotInterface_1 <- function(this, inputRobotInterface) {
        this$inputRobotInterface <- inputRobotInterface
}
JR.defineMethod(InputAutomationRobotBundleActivator.jclass, "jm_setInputRobotInterface_1", InputAutomationRobotBundleActivator.jvm_setInputRobotInterface_1)



