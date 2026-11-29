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

AbeFactory.jclass <- JR.newClass("AbeFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, useCustomLoader = FALSE), FALSE)
AbeFactory.jcell_instance <- NULL
AbeFactory.jclinitDone <- FALSE
AbeFactory.jclinit <- function() {
    if (!AbeFactory.jclinitDone) {
        AbeFactory.jclinitDone <<- TRUE
        AbeFactory.jcell_instance <<- AbeFactory.jnew_0()
    }
    invisible(NULL)
}
AbeFactory.jstatic_instance <- function() { AbeFactory.jclinit(); AbeFactory.jcell_instance }
AbeFactory.jsetstatic_instance <- function(jvalue) { AbeFactory.jclinit(); AbeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AbeFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$useCustomLoader <- FALSE
    invisible(NULL)
}

AbeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbeFactory.jfields(this)
    invisible(this)
}
AbeFactory.jnew_0 <- function() { this <- JR.newObject(AbeFactory.jclass); AbeFactory.jinit_0(this); this }

AbeFactory.jm_getInstance_0 <- function() {
        return(AbeFactory.jstatic_instance())
}

AbeFactory.jvm_getInstance_2 <- function(this, abeClientInformation, className) {
        jcaught1 <- tryCatch({
            return(JR.send(JR.send(this, "jm_getClass_2", abeClientInformation, className), "jm_newInstance_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Failure for: ", JR.str(className)), this, "getInstance(classname)", e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Failure for: ", JR.str(className)), this, "getInstance(classname)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbeFactory.jclass, "jm_getInstance_2", AbeFactory.jvm_getInstance_2)

AbeFactory.jvm_getInstance_4 <- function(this, abeClientInformation, className, classes, params) {
        constructor <- NULL
        jcaught1 <- tryCatch({
            parent <- WebappClassLoaderInfo.jm_getLoader_0()
            if (this$useCustomLoader) {
                loader <- AbeClassLoader.jnew_2(parent, JR.send(AbKeys.jm_getInstance_0(), "jm_getKey_2", abeClientInformation, className))
                myClass <- JR.send(loader, "jm_loadClass_1", className)
                constructor <- JR.send(myClass, "jm_getConstructor_1", classes)
                return(JR.send(constructor, "jm_newInstance_1", params))
            } else {
                myClass <- JR.send(parent, "jm_loadClass_1", className)
                constructor <- JR.send(myClass, "jm_getConstructor_1", classes)
                return(JR.send(constructor, "jm_newInstance_1", params))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Failure for: ")
                JR.send(stringBuffer, "jm_append_1", className)
                JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
                JR.send(stringBuffer, "jm_append_1", ConstructorUtil.jm_view_2(constructor, JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE")))
                JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), this, "getInstance(className,params)", e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Failure for: ")
                JR.send(stringBuffer, "jm_append_1", className)
                JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
                JR.send(stringBuffer, "jm_append_1", ConstructorUtil.jm_view_2(constructor, JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE")))
                JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), this, "getInstance(className,params)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbeFactory.jclass, "jm_getInstance_4", AbeFactory.jvm_getInstance_4)

AbeFactory.jvm_getClass_2 <- function(this, abeClientInformation, className) {
        jcaught1 <- tryCatch({
            parent <- WebappClassLoaderInfo.jm_getLoader_0()
            if (this$useCustomLoader) {
                loader <- AbeClassLoader.jnew_2(parent, JR.send(AbKeys.jm_getInstance_0(), "jm_getKey_2", abeClientInformation, className))
                c <- JR.send(loader, "jm_loadClass_1", className)
                return(c)
            } else {
                c <- JR.send(parent, "jm_loadClass_1", className)
                return(c)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Failure for: ", JR.str(className)), this, "getClass(className)", e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LOADERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Failure for: ", JR.str(className)), this, "getClass(className)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbeFactory.jclass, "jm_getClass_2", AbeFactory.jvm_getClass_2)



