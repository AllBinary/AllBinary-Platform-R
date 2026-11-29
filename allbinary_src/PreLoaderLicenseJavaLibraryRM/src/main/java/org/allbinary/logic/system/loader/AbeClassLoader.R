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
# package org.allbinary.logic.system.loader

AbeClassLoader.jclass <- JR.newClass("AbeClassLoader", function() ClassLoader.jclass, function() list(),
    list(logUtil = NULL, abCryptUtil = NULL, LOAD_CLASS = NULL, ENCRYPTED_EXTENSION = NULL, key = NULL), FALSE)
AbeClassLoader.jcell_classes <- NULL
AbeClassLoader.jcell_PATH <- NULL
AbeClassLoader.jclinitDone <- FALSE
AbeClassLoader.jclinit <- function() {
    if (!AbeClassLoader.jclinitDone) {
        AbeClassLoader.jclinitDone <<- TRUE
        AbeClassLoader.jcell_classes <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    }
    invisible(NULL)
}
AbeClassLoader.jstatic_classes <- function() { AbeClassLoader.jclinit(); AbeClassLoader.jcell_classes }
AbeClassLoader.jsetstatic_classes <- function(jvalue) { AbeClassLoader.jclinit(); AbeClassLoader.jcell_classes <<- jvalue; invisible(jvalue) }
AbeClassLoader.jstatic_PATH <- function() { AbeClassLoader.jclinit(); AbeClassLoader.jcell_PATH }
AbeClassLoader.jsetstatic_PATH <- function(jvalue) { AbeClassLoader.jclinit(); AbeClassLoader.jcell_PATH <<- jvalue; invisible(jvalue) }

AbeClassLoader.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abCryptUtil <- AbCryptUtil.jm_getInstance_0()
    this$LOAD_CLASS <- "loadClass"
    this$ENCRYPTED_EXTENSION <- JR.concat(JR.str(JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP")), "abc")
    invisible(NULL)
    invisible(NULL)
}

AbeClassLoader.jinit_2 <- function(this, parent, key) {
        ClassLoader.jinit_1(this, parent)
        AbeClassLoader.jfields(this)
        this$key <- key
        AbeClassLoader.jsetstatic_PATH(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), "WEB-INF/classes/"))
    invisible(this)
}
AbeClassLoader.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AbeClassLoader.jclass); AbeClassLoader.jinit_2(this, jp1, jp2); this }

AbeClassLoader.jvm_findLoadedClass1_1 <- function(this, name) {
        return(JR.send(AbeClassLoader.jstatic_classes(), "jm_get_1", name))
}
JR.defineMethod(AbeClassLoader.jclass, "jm_findLoadedClass1_1", AbeClassLoader.jvm_findLoadedClass1_1)

AbeClassLoader.jvm_loadClass_1 <- function(this, name) {
        return(JR.send(this, "jm_loadClass_2", name, FALSE))
}
JR.defineMethod(AbeClassLoader.jclass, "jm_loadClass_1", AbeClassLoader.jvm_loadClass_1)

AbeClassLoader.jvm_loadClass_2 <- function(this, name, resolve) {
        loadedWith <- "findLoadedClass1"
        logBuffer <- LogBuffer.jnew_0()
        jcaught1 <- tryCatch({
            myClass <- JR.send(this, "jm_findLoadedClass1_1", name)
            if (is.null(myClass)) {
                jcaught2 <- tryCatch({
                    loadedWith <- "super.loadClass"
                    normalClass <- JR.sendSuper(AbeClassLoader.jclass, this, "jm_loadClass_2", name, resolve)
                    if (!is.null(normalClass)) {
                        return(normalClass)
                    }
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught2)) {
                    if (JR.instanceOf(jcaught2, ClassNotFoundException.jclass)) {
                        e <- jcaught2
                    JR.send(logBuffer, "jm_add_1", LogFactory.jm_getInstance_4(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Failed to Load Class: ", JR.str(name))), "\nwith: ")), JR.str(loadedWith)), this, this$LOAD_CLASS, e))
                    } else if (JR.instanceOf(jcaught2, Exception.jclass)) {
                        e <- jcaught2
                    JR.send(logBuffer, "jm_add_1", LogFactory.jm_getInstance_4(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Failed to Load Class: ", JR.str(name))), "\nwith: ")), JR.str(loadedWith)), this, this$LOAD_CLASS, e))
                    } else if (JR.instanceOf(jcaught2, NoClassDefFoundError.jclass)) {
                        e <- jcaught2
                    JR.send(logBuffer, "jm_add_1", LogFactory.jm_getInstanceF_3(JR.concat(JR.str(JR.concat(JR.str(JR.concat("NoClassDefFoundError Failed Loaded Class: ", JR.str(name))), "\nwith: ")), JR.str(loadedWith)), this, this$LOAD_CLASS))
                    } else JR.throw(jcaught2)
                }
                classBytes <- JR.send(this, "jm_loadClassBytesFromFile_1", name)
                if (is.null(classBytes)) {
                    JR.throw(ClassNotFoundException.jnew_1(JR.concat(JR.str(JR.concat(JR.str(JR.concat("My Bytes not loaded for: ", JR.str(name))), "\nwith: ")), "loadClassBytes")))
                }
                myClass <- JR.send(this, "jm_defineClass_4", name, classBytes, 0, JR.alength(classBytes))
                if (is.null(myClass)) {
                    JR.throw(ClassNotFoundException.jnew_1(JR.concat(JR.str(JR.concat(JR.str(JR.concat("My Class Not Defineable for: ", JR.str(name))), "\nwith: ")), "loadClassBytes")))
                }
                JR.send(AbeClassLoader.jstatic_classes(), "jm_put_2", name, myClass)
            } else {
                JR.send(logBuffer, "jm_add_1", LogFactory.jm_getInstanceF_3(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Already Loaded: ", JR.str(name))), "\nwith: ")), JR.str(loadedWith)), this, this$LOAD_CLASS))
            }
            JR.send(this, "jm_resolveClass_1", myClass)
            return(myClass)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                JR.send(logBuffer, "jm_logAll_0")
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Failure loading: ", JR.str(name))), "\nwith: ")), JR.str(loadedWith)), this, this$LOAD_CLASS, e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbeClassLoader.jclass, "jm_loadClass_2", AbeClassLoader.jvm_loadClass_2)

AbeClassLoader.jvm_loadClassBytesFromFile_1 <- function(this, name) {
        in_ <- NULL
        cname <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        jcaught1 <- tryCatch({
            cname <- JR.concat(JR.str(JR.concat(JR.str(AbeClassLoader.jstatic_PATH()), JR.str(JR.replace(name, utf8ToInt("."), JR.get(AbPathData.jm_getInstance_0(), "SEPARATORCHAR"))))), JR.str(this$ENCRYPTED_EXTENSION))
            in_ <- FileInputStream.jnew_1(cname)
            decrypted <- JR.send(this$abCryptUtil, "jm_decrypt_2", in_, this$key)
            return(decrypted)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, IOException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(JR.concat(JR.str(JR.concat("(Before LogBuffer Output) Failure loading Encrypted: ", JR.str(name))), " File: ")), JR.str(cname)), "AbeClassLoader", "loadClassBytes", e)
            }
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", in_)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            loadedWith <- "loadClassBytes"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("(Before LogBuffer Output) Failed to Loaded Class: ", JR.str(name))), " File: ")), JR.str(cname))), "\nwith: ")), JR.str(loadedWith)), this, "loadClassBytes", e)
            }
            } else if (JR.instanceOf(jcaught1, NoClassDefFoundError.jclass)) {
                e <- jcaught1
            loadedWith <- "loadClassBytes"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: ", JR.str(name))), " File: ")), JR.str(cname))), "\nwith: ")), JR.str(loadedWith)), this, "loadClassBytes")
            }
            } else JR.throw(jcaught1)
        }
        return(NULL)
}
JR.defineMethod(AbeClassLoader.jclass, "jm_loadClassBytesFromFile_1", AbeClassLoader.jvm_loadClassBytesFromFile_1)

AbeClassLoader.jvm_oldLoadClass_2 <- function(this, name, resolve) {
        loadedWith <- "findLoadedClass1"
        jcaught1 <- tryCatch({
            myClass <- JR.send(this, "jm_findLoadedClass1_1", name)
            if (is.null(myClass)) {
                jcaught2 <- tryCatch({
                    loadedWith <- "super.loadClass"
                    normalClass <- JR.sendSuper(AbeClassLoader.jclass, this, "jm_loadClass_2", name, resolve)
                    if (!is.null(normalClass)) {
                        return(normalClass)
                    }
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught2)) {
                    if (JR.instanceOf(jcaught2, ClassNotFoundException.jclass)) {
                        e <- jcaught2
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADER"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Failed Loaded Class: ", JR.str(name))), " with: ")), JR.str(loadedWith)), this, this$LOAD_CLASS)
                    }
                    } else if (JR.instanceOf(jcaught2, Exception.jclass)) {
                        e <- jcaught2
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADER"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Failed Loaded Class: ", JR.str(name))), " with: ")), JR.str(loadedWith)), this, this$LOAD_CLASS)
                    }
                    } else if (JR.instanceOf(jcaught2, NoClassDefFoundError.jclass)) {
                        e <- jcaught2
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADER"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Failed Loaded Class: ", JR.str(name))), " with: ")), JR.str(loadedWith)), this, this$LOAD_CLASS)
                    }
                    } else JR.throw(jcaught2)
                }
                loadedWith <- "loadClassBytes"
                classBytes <- JR.send(this, "jm_loadClassBytesFromFile_1", name)
                if (is.null(classBytes)) {
                    JR.throw(ClassNotFoundException.jnew_1(JR.concat("Bytes not loaded for: ", JR.str(name))))
                }
                myClass <- JR.send(this, "jm_defineClass_4", name, classBytes, 0, JR.alength(classBytes))
                if (is.null(myClass)) {
                    JR.throw(ClassNotFoundException.jnew_1(JR.concat("Class Not Defineable for: ", JR.str(name))))
                }
                JR.send(AbeClassLoader.jstatic_classes(), "jm_put_2", name, myClass)
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADER"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Already Loaded: ", JR.str(name))), " with: ")), JR.str(loadedWith)), this, this$LOAD_CLASS)
                }
            }
            JR.send(this, "jm_resolveClass_1", myClass)
            return(myClass)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Failure loading: ", JR.str(name)), "AbeClassLoader", this$LOAD_CLASS, e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbeClassLoader.jclass, "jm_oldLoadClass_2", AbeClassLoader.jvm_oldLoadClass_2)



