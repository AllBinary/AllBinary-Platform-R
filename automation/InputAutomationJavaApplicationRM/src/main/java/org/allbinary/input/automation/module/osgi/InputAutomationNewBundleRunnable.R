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

InputAutomationNewBundleRunnable.jclass <- JR.newClass("InputAutomationNewBundleRunnable", function() JObject.jclass, function() list(RunnableInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, inputAutomationBundleActivator = NULL, running = FALSE, fileBasicArrayList = NULL), FALSE)
InputAutomationNewBundleRunnable.jcell_FILE <- NULL
InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP <- NULL
InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH <- NULL
InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL <- 0
InputAutomationNewBundleRunnable.jclinitDone <- FALSE
InputAutomationNewBundleRunnable.jclinit <- function() {
    if (!InputAutomationNewBundleRunnable.jclinitDone) {
        InputAutomationNewBundleRunnable.jclinitDone <<- TRUE
        InputAutomationNewBundleRunnable.jcell_FILE <<- "file:"
        InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP <<- "org.knopflerfish.gosg.jars"
        InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH <<- "ia/auto"
        InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL <<- 8
    }
    invisible(NULL)
}
InputAutomationNewBundleRunnable.jstatic_FILE <- function() { InputAutomationNewBundleRunnable.jclinit(); InputAutomationNewBundleRunnable.jcell_FILE }
InputAutomationNewBundleRunnable.jsetstatic_FILE <- function(jvalue) { InputAutomationNewBundleRunnable.jclinit(); InputAutomationNewBundleRunnable.jcell_FILE <<- jvalue; invisible(jvalue) }
InputAutomationNewBundleRunnable.jstatic_JAR_DIR_PROP <- function() { InputAutomationNewBundleRunnable.jclinit(); InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP }
InputAutomationNewBundleRunnable.jsetstatic_JAR_DIR_PROP <- function(jvalue) { InputAutomationNewBundleRunnable.jclinit(); InputAutomationNewBundleRunnable.jcell_JAR_DIR_PROP <<- jvalue; invisible(jvalue) }
InputAutomationNewBundleRunnable.jstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH <- function() { InputAutomationNewBundleRunnable.jclinit(); InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH }
InputAutomationNewBundleRunnable.jsetstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH <- function(jvalue) { InputAutomationNewBundleRunnable.jclinit(); InputAutomationNewBundleRunnable.jcell_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH <<- jvalue; invisible(jvalue) }
InputAutomationNewBundleRunnable.jstatic_MODULES_START_LEVEL <- function() { InputAutomationNewBundleRunnable.jclinit(); InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL }
InputAutomationNewBundleRunnable.jsetstatic_MODULES_START_LEVEL <- function(jvalue) { InputAutomationNewBundleRunnable.jclinit(); InputAutomationNewBundleRunnable.jcell_MODULES_START_LEVEL <<- jvalue; invisible(jvalue) }

InputAutomationNewBundleRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InputAutomationNewBundleRunnable.jinit_1 <- function(this, inputAutomationBundleActivator) {
    JObject.jinit_0(this)
    InputAutomationNewBundleRunnable.jfields(this)
        this$inputAutomationBundleActivator <- inputAutomationBundleActivator
        this$fileBasicArrayList <- BasicArrayListD.jnew_0()
    invisible(this)
}
InputAutomationNewBundleRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(InputAutomationNewBundleRunnable.jclass); InputAutomationNewBundleRunnable.jinit_1(this, jp1); this }

InputAutomationNewBundleRunnable.jvm_setThread_1 <- function(this, thread) {
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_setThread_1", InputAutomationNewBundleRunnable.jvm_setThread_1)

InputAutomationNewBundleRunnable.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_isRunning_0", InputAutomationNewBundleRunnable.jvm_isRunning_0)

InputAutomationNewBundleRunnable.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_setRunning_1", InputAutomationNewBundleRunnable.jvm_setRunning_1)

InputAutomationNewBundleRunnable.jvm_updateModules_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "updateModules")
        list <- JR.send(this, "jm_findNewModules_0")
        size <- JR.send(list, "jm_size_0")
        bundle <- NULL
        {
            index <- 0
            while (index < size) {
            bundle <- JR.send(this, "jm_install_1", JR.send(list, "jm_get_1", index))
            if (!is.null(bundle)) {
                JR.send(bundle, "jm_start_1", InputAutomationNewBundleRunnable.jstatic_MODULES_START_LEVEL())
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_updateModules_0", InputAutomationNewBundleRunnable.jvm_updateModules_0)

InputAutomationNewBundleRunnable.jvm_getAllJarSymbolicNameHashMap_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getAllJarSymbolicNameHashMap")
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        jarFileBasicArrayList <- JR.send(this, "jm_getJarModuleFileBasicArrayList_0")
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Jar Module Files: ", JR.str(jarFileBasicArrayList)), this, "getAllJarSymbolicNameHashMap")
        size <- JR.send(jarFileBasicArrayList, "jm_size_0")
        file <- NULL
        {
            index <- 0
            while (index < size) {
            file <- JR.send(jarFileBasicArrayList, "jm_get_1", index)
            if (!JR.send(file, "jm_isDirectory_0")) {
                fileInputStream <- FileInputStream.jnew_1(file)
                jarInputStream <- JarInputStream.jnew_1(fileInputStream)
                manifest <- JR.send(jarInputStream, "jm_getManifest_0")
                if (is.null(manifest)) {
                    invisible(NULL)
                } else {
                    symbolicName <- JR.send(JR.send(manifest, "jm_getMainAttributes_0"), "jm_getValue_1", Constants.jstatic_BUNDLE_SYMBOLICNAME())
                    if (!is.null(symbolicName)) {
                        JR.send(hashMap, "jm_put_2", symbolicName, URL.jnew_1(JR.concat(JR.str(InputAutomationNewBundleRunnable.jstatic_FILE()), JR.str(JR.send(file, "jm_getAbsolutePath_0")))))
                    }
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(hashMap)
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_getAllJarSymbolicNameHashMap_0", InputAutomationNewBundleRunnable.jvm_getAllJarSymbolicNameHashMap_0)

InputAutomationNewBundleRunnable.jvm_getJarModuleFileBasicArrayList_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getJarModuleFileBasicArrayList")
        baseJarPath <- System.jm_getProperty_1(InputAutomationNewBundleRunnable.jstatic_JAR_DIR_PROP())
        if (JR.startsWith(baseJarPath, InputAutomationNewBundleRunnable.jstatic_FILE())) {
            baseJarPath <- JR.substring(baseJarPath, JR.send(InputAutomationNewBundleRunnable.jstatic_FILE(), "jm_length_0"))
        }
        jarFileFilter <- BasicFileFilterUtil.jm_getInstance_1(".jar")
        path <- JR.concat(JR.str(baseJarPath), JR.str(InputAutomationNewBundleRunnable.jstatic_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH()))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Path: ", JR.str(path)), this, "getJarModuleFileBasicArrayList")
        file <- File.jnew_1(path)
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("File: ", JR.str(JR.send(file, "jm_getAbsolutePath_0")))), " isDirectory: ")), JR.boolean(JR.send(file, "jm_isDirectory_0"))), this, "getJarModuleFileBasicArrayList")
        return(JR.send(SubDirectory.jm_getInstance_0(), "jm_search_2", jarFileFilter, FileWrapperUtil.jm_wrapFile_1(file)))
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_getJarModuleFileBasicArrayList_0", InputAutomationNewBundleRunnable.jvm_getJarModuleFileBasicArrayList_0)

InputAutomationNewBundleRunnable.jvm_getInstalledJarSymbolicNameBasicArrayList_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getInstalledJarSymbolicNameBasicArrayList")
        vector <- BasicArrayListD.jnew_0()
        bundleContext <- InputAutomationBundleActivator.jm_getBundleContext_0()
        bundleArray <- JR.send(bundleContext, "jm_getBundles_0")
        if (!is.null(bundleArray)) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("bundleArray: ", JR.str(JR.alength(bundleArray))), this, "getInputAutomationModuleServices")
            {
                index <- 0
                while (index < JR.alength(bundleArray)) {
                bundle <- JR.aget(bundleArray, index)
                JR.send(vector, "jm_add_1", JR.send(bundle, "jm_getSymbolicName_0"))
                    index <- JR.i32(index + 1)
                }
            }
        }
        return(vector)
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_getInstalledJarSymbolicNameBasicArrayList_0", InputAutomationNewBundleRunnable.jvm_getInstalledJarSymbolicNameBasicArrayList_0)

InputAutomationNewBundleRunnable.jvm_isInstalled_1 <- function(this, symbolicName) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START")), JR.str(symbolicName)), this, "isInstalled")
        list <- JR.send(this, "jm_getInstalledJarSymbolicNameBasicArrayList_0")
        size <- JR.send(list, "jm_size_0")
        nextSymbolicName <- NULL
        {
            index <- 0
            while (index < size) {
            nextSymbolicName <- JR.send(list, "jm_get_1", index)
            if (JR.compareTo(nextSymbolicName, symbolicName) == 0) {
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_isInstalled_1", InputAutomationNewBundleRunnable.jvm_isInstalled_1)

InputAutomationNewBundleRunnable.jvm_findNewModules_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "findNewModules")
        vector <- BasicArrayListD.jnew_0()
        hashMap <- JR.send(this, "jm_getAllJarSymbolicNameHashMap_0")
        JR.send(this$logUtil, "jm_putF_3", JR.concat("All: ", JR.str(hashMap)), this, "findNewModules")
        set <- JR.send(hashMap, "jm_keySet_0")
        symbolicNameArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(symbolicNameArray)
        {
            index <- 0
            while (index < size) {
            symbolicName <- JR.aget(symbolicNameArray, index)
            if (!JR.send(this, "jm_isInstalled_1", symbolicName)) {
                JR.send(vector, "jm_add_1", JR.send(hashMap, "jm_get_1", symbolicName))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(vector)
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_findNewModules_0", InputAutomationNewBundleRunnable.jvm_findNewModules_0)

InputAutomationNewBundleRunnable.jvm_install_1 <- function(this, url) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START")), JR.str(url)), this, "install")
        bundleContext <- InputAutomationBundleActivator.jm_getBundleContext_0()
        return(JR.send(bundleContext, "jm_installBundle_1", JR.toString(url)))
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_install_1", InputAutomationNewBundleRunnable.jvm_install_1)

InputAutomationNewBundleRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(this, "jm_setRunning_1", TRUE)
            timeHelper <- TimeDelayHelper.jnew_1(1000)
            while (JR.send(this, "jm_isRunning_0")) {
                JR.send(timeHelper, "jm_setStartTimeTNT_0")
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "ELAPSED")), JR.str(JR.send(timeHelper, "jm_getElapsedTNT_0"))), this, JR.get(this$commonStrings, "RUN"))
                JR.send(this, "jm_updateModules_0")
                break
            }
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, JR.get(this$commonStrings, "RUN"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputAutomationNewBundleRunnable.jclass, "jm_run_0", InputAutomationNewBundleRunnable.jvm_run_0)



