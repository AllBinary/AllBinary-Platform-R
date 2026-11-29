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
# package org.allbinary.input.automation.module.osgi

InputAutomationModuleBundleActivator.jclass <- JR.newClass("InputAutomationModuleBundleActivator", function() JObject.jclass, function() list(BundleActivator.jclass),
    list(logUtil = NULL, commonStrings = NULL, inputAutomationModuleInterface = NULL, serviceFactory = NULL), FALSE)
InputAutomationModuleBundleActivator.jclinitDone <- FALSE
InputAutomationModuleBundleActivator.jclinit <- function() {
    if (!InputAutomationModuleBundleActivator.jclinitDone) {
        InputAutomationModuleBundleActivator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationModuleBundleActivator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InputAutomationModuleBundleActivator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationModuleBundleActivator.jfields(this)
        JR.send(this, "jm_init_0")
    invisible(this)
}
InputAutomationModuleBundleActivator.jnew_0 <- function() { this <- JR.newObject(InputAutomationModuleBundleActivator.jclass); InputAutomationModuleBundleActivator.jinit_0(this); this }

InputAutomationModuleBundleActivator.jvm_init_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_init_0", InputAutomationModuleBundleActivator.jvm_init_0)

InputAutomationModuleBundleActivator.jvm_getInputAutomationConfigurationModuleChangeListener_1 <- function(this, context) {
        serviceReference <- JR.send(context, "jm_getServiceReference_1", JR.send("InputAutomationConfigurationModuleChangeListener", "jm_getName_0"))
        if (!is.null(serviceReference)) {
            inputAutomationConfigurationModuleChangeListener <- JR.send(context, "jm_getService_1", serviceReference)
            if (is.null(inputAutomationConfigurationModuleChangeListener)) {
                JR.throw(Exception.jnew_1("No Service For ServiceReference"))
            }
            return(inputAutomationConfigurationModuleChangeListener)
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("No ServiceReference: ", JR.str(JR.send("InputAutomationConfigurationModuleChangeListener", "jm_getName_0"))), this, "addModules")
            return(NULL)
        }
}
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_getInputAutomationConfigurationModuleChangeListener_1", InputAutomationModuleBundleActivator.jvm_getInputAutomationConfigurationModuleChangeListener_1)

InputAutomationModuleBundleActivator.jvm_addModules_1 <- function(this, context) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "addModules")
            inputAutomationConfigurationModuleChangeListener <- JR.send(this, "jm_getInputAutomationConfigurationModuleChangeListener_1", context)
            if (!is.null(inputAutomationConfigurationModuleChangeListener)) {
                {
                    index <- 0
                    while (index < JR.alength(JR.send(this, "jm_getInputAutomationModuleInterface_0"))) {
                    inputAutomationConfigurationModuleChangeEvent <- InputAutomationConfigurationUtil.jm_getChangeEvent_1(JR.aget(JR.send(this, "jm_getInputAutomationModuleInterface_0"), index))
                    JR.send(inputAutomationConfigurationModuleChangeListener, "jm_onAdd_1", inputAutomationConfigurationModuleChangeEvent)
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
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_addModules_1", InputAutomationModuleBundleActivator.jvm_addModules_1)

InputAutomationModuleBundleActivator.jvm_registerAsService_1 <- function(this, bundleContext) {
        OSGIActivatorUtil.jm_registerAsService_3(bundleContext, JR.send(this, "jm_getServiceFactory_0"), JR.send("InputAutomationModuleServiceInterface", "jm_getName_0"))
}
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_registerAsService_1", InputAutomationModuleBundleActivator.jvm_registerAsService_1)

InputAutomationModuleBundleActivator.jvm_removeModules_1 <- function(this, context) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "removeModules")
            inputAutomationConfigurationModuleChangeListener <- JR.send(this, "jm_getInputAutomationConfigurationModuleChangeListener_1", context)
            if (!is.null(inputAutomationConfigurationModuleChangeListener)) {
                {
                    index <- 0
                    while (index < JR.alength(JR.send(this, "jm_getInputAutomationModuleInterface_0"))) {
                    inputAutomationConfigurationModuleChangeEvent <- InputAutomationConfigurationUtil.jm_getChangeEvent_1(JR.aget(JR.send(this, "jm_getInputAutomationModuleInterface_0"), index))
                    JR.send(inputAutomationConfigurationModuleChangeListener, "jm_onRemove_1", inputAutomationConfigurationModuleChangeEvent)
                        index <- JR.i32(index + 1)
                    }
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "EXCEPTION"), this, "removeModules")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_removeModules_1", InputAutomationModuleBundleActivator.jvm_removeModules_1)

InputAutomationModuleBundleActivator.jvm_start_1 <- function(this, context) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "START"))
        JR.send(this, "jm_addModules_1", context)
        JR.send(this, "jm_registerAsService_1", context)
}
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_start_1", InputAutomationModuleBundleActivator.jvm_start_1)

InputAutomationModuleBundleActivator.jvm_stop_1 <- function(this, context) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "stop")
        JR.send(this, "jm_removeModules_1", context)
}
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_stop_1", InputAutomationModuleBundleActivator.jvm_stop_1)

InputAutomationModuleBundleActivator.jvm_getInputAutomationModuleInterface_0 <- function(this) {
        return(this$inputAutomationModuleInterface)
}
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_getInputAutomationModuleInterface_0", InputAutomationModuleBundleActivator.jvm_getInputAutomationModuleInterface_0)

InputAutomationModuleBundleActivator.jvm_setInputAutomationModuleInterface_1 <- function(this, inputAutomationModuleInterface) {
        this$inputAutomationModuleInterface <- inputAutomationModuleInterface
}
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_setInputAutomationModuleInterface_1", InputAutomationModuleBundleActivator.jvm_setInputAutomationModuleInterface_1)

InputAutomationModuleBundleActivator.jvm_getServiceFactory_0 <- function(this) {
        return(this$serviceFactory)
}
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_getServiceFactory_0", InputAutomationModuleBundleActivator.jvm_getServiceFactory_0)

InputAutomationModuleBundleActivator.jvm_setServiceFactory_1 <- function(this, serviceObject) {
        this$serviceFactory <- serviceObject
}
JR.defineMethod(InputAutomationModuleBundleActivator.jclass, "jm_setServiceFactory_1", InputAutomationModuleBundleActivator.jvm_setServiceFactory_1)



