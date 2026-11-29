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
# package admin.taghelpers

HelperFactory.jclass <- JR.newClass("HelperFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
HelperFactory.jclinitDone <- FALSE
HelperFactory.jclinit <- function() {
    if (!HelperFactory.jclinitDone) {
        HelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

HelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HelperFactory.jfields(this)
    invisible(this)
}
HelperFactory.jnew_0 <- function() { this <- JR.newObject(HelperFactory.jclass); HelperFactory.jinit_0(this); this }

HelperFactory.jm_getInstance_5 <- function(jp1, jp2, jp3, jp4, jp5) {
}

HelperFactory.jm_getInstance_6 <- function(abeClientInformation, factoryName, className, hashMap, specialhashMap, pageContext) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            params <- JR.newArray(NULL, 3)
            classes <- JR.newArray(NULL, 3)
            abeFactory <- AbeFactory.jm_getInstance_0()
            JR.aset(classes, 0, JR.className(hashMap))
            JR.aset(classes, 1, JR.className(specialhashMap))
            JR.aset(classes, 2, JR.send(abeFactory, "jm_getClass_2", abeClientInformation, "javax.servlet.jsp.PageContext"))
            JR.aset(params, 0, hashMap)
            JR.aset(params, 1, specialhashMap)
            JR.aset(params, 2, pageContext)
            anyType <- JR.send(abeFactory, "jm_getInstance_4", abeClientInformation, className, classes, params)
            return(anyType)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                error <- JR.concat(JR.str(JR.concat(JR.str(JR.concat("Failed To Get Instance Args: HashMap=", JR.str(JR.toString(hashMap)))), " PageContext=")), JR.str(pageContext))
                JR.send(logUtil, "jm_put_4", error, JR.concat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), JR.concat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}

HelperFactory.jm_getInstance_3 <- function(abeClientInformation, factoryName, className) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            anyType <- JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_2", abeClientInformation, className)
            return(anyType)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), JR.concat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), JR.concat(JR.str(factoryName), "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



