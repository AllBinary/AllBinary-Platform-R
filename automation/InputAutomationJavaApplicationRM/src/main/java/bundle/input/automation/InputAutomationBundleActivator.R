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
# package bundle.input.automation

InputAutomationBundleActivator.jclass <- JR.newClass("InputAutomationBundleActivator", function() JObject.jclass, function() list(BundleActivator.jclass, InputAutomationBundleActivatorListenerInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
InputAutomationBundleActivator.jcell_moduleManagementThread <- NULL
InputAutomationBundleActivator.jcell_bundleContext <- NULL
InputAutomationBundleActivator.jclinitDone <- FALSE
InputAutomationBundleActivator.jclinit <- function() {
    if (!InputAutomationBundleActivator.jclinitDone) {
        InputAutomationBundleActivator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
InputAutomationBundleActivator.jstatic_moduleManagementThread <- function() { InputAutomationBundleActivator.jclinit(); InputAutomationBundleActivator.jcell_moduleManagementThread }
InputAutomationBundleActivator.jsetstatic_moduleManagementThread <- function(jvalue) { InputAutomationBundleActivator.jclinit(); InputAutomationBundleActivator.jcell_moduleManagementThread <<- jvalue; invisible(jvalue) }
InputAutomationBundleActivator.jstatic_bundleContext <- function() { InputAutomationBundleActivator.jclinit(); InputAutomationBundleActivator.jcell_bundleContext }
InputAutomationBundleActivator.jsetstatic_bundleContext <- function(jvalue) { InputAutomationBundleActivator.jclinit(); InputAutomationBundleActivator.jcell_bundleContext <<- jvalue; invisible(jvalue) }

InputAutomationBundleActivator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
InputAutomationBundleActivator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationBundleActivator.jfields(this)
    invisible(this)
}
InputAutomationBundleActivator.jnew_0 <- function() { this <- JR.newObject(InputAutomationBundleActivator.jclass); InputAutomationBundleActivator.jinit_0(this); this }

InputAutomationBundleActivator.jm_getBundleContext_0 <- function() {
        return(InputAutomationBundleActivator.jstatic_bundleContext())
}

InputAutomationBundleActivator.jvm_start_1 <- function(this, bundleContext) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "START"))
            InputAutomationBundleActivator.jsetstatic_bundleContext(bundleContext)
            InputAutomationBundleActivator.jsetstatic_moduleManagementThread(Thread.jnew_1(InputAutomationNewBundleRunnable.jnew_1(this)))
            JR.send(InputAutomationBundleActivator.jstatic_moduleManagementThread(), "jm_start_0")
            InputAutomationJFrame.jm_create_1(this)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "START"), e)
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationBundleActivator.jclass, "jm_start_1", InputAutomationBundleActivator.jvm_start_1)

InputAutomationBundleActivator.jvm_registerAsService_0 <- function(this) {
        OSGIActivatorUtil.jm_registerAsService_3(JR.send(this, "jm_getBundleContext_0"), InputAutomationServiceFactory.jm_getInstance_0(), JR.send("InputAutomationConfigurationModuleChangeListener", "jm_getName_0"))
        OSGIActivatorUtil.jm_registerAsService_3(JR.send(this, "jm_getBundleContext_0"), InputAutomationServiceFactory.jm_getInstance_0(), JR.send("InputAutomationRobotChangeListener", "jm_getName_0"))
}
JR.defineMethod(InputAutomationBundleActivator.jclass, "jm_registerAsService_0", InputAutomationBundleActivator.jvm_registerAsService_0)

InputAutomationBundleActivator.jvm_useServices_0 <- function(this) {
        JR.send(InputAutomationRobotServiceConsumer.jnew_1(JR.send(this, "jm_getBundleContext_0")), "jm_process_0")
        JR.send(InputAutomationModuleServiceConsumer.jnew_1(JR.send(this, "jm_getBundleContext_0")), "jm_process_0")
}
JR.defineMethod(InputAutomationBundleActivator.jclass, "jm_useServices_0", InputAutomationBundleActivator.jvm_useServices_0)

InputAutomationBundleActivator.jvm_stop_1 <- function(this, context) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "stop")
        if (!is.null(InputAutomationJFrame.jm_getInstance_0())) {
            InputAutomationJFrame.jm_destroy_0()
        } else {
            JR.send(this$logUtil, "jm_putF_3", "Nothing to stop", this, "stop")
        }
}
JR.defineMethod(InputAutomationBundleActivator.jclass, "jm_stop_1", InputAutomationBundleActivator.jvm_stop_1)



