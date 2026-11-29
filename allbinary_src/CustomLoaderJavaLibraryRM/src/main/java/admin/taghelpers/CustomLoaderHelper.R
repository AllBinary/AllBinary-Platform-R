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

CustomLoaderHelper.jclass <- JR.newClass("CustomLoaderHelper", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
CustomLoaderHelper.jclinitDone <- FALSE
CustomLoaderHelper.jclinit <- function() {
    if (!CustomLoaderHelper.jclinitDone) {
        CustomLoaderHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomLoaderHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

CustomLoaderHelper.jinit_2 <- function(this, hashMap, pageContext) {
    JObject.jinit_0(this)
    CustomLoaderHelper.jfields(this)
    invisible(this)
}
CustomLoaderHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CustomLoaderHelper.jclass); CustomLoaderHelper.jinit_2(this, jp1, jp2); this }

CustomLoaderHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomLoaderHelper.jfields(this)
    invisible(this)
}
CustomLoaderHelper.jnew_0 <- function() { this <- JR.newObject(CustomLoaderHelper.jclass); CustomLoaderHelper.jinit_0(this); this }

CustomLoaderHelper.jvm_getWebappPath_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(URLGLOBALS.jm_getWebappPath_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomLoaderHelper.jclass, "jm_getWebappPath_0", CustomLoaderHelper.jvm_getWebappPath_0)

CustomLoaderHelper.jvm_setWebappPath_1 <- function(this, path) {
        jcaught1 <- tryCatch({
            urlGlobals <- AppUrlGlobals.jnew_0()
            JR.send(urlGlobals, "jm_setWebappPath_1", path)
            URLGLOBALS.jm_init_1(urlGlobals)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setWebappPath()", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomLoaderHelper.jclass, "jm_setWebappPath_1", CustomLoaderHelper.jvm_setWebappPath_1)



