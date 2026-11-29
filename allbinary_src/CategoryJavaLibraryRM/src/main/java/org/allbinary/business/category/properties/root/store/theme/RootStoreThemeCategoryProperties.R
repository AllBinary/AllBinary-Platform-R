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
# package org.allbinary.business.category.properties.root.store.theme

RootStoreThemeCategoryProperties.jclass <- JR.newClass("RootStoreThemeCategoryProperties", function() RootStoreCategoryProperties.jclass, function() list(),
    list(), FALSE)
RootStoreThemeCategoryProperties.jclinitDone <- FALSE
RootStoreThemeCategoryProperties.jclinit <- function() {
    if (!RootStoreThemeCategoryProperties.jclinitDone) {
        RootStoreThemeCategoryProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RootStoreThemeCategoryProperties.jfields <- function(this) {
    invisible(NULL)
}

RootStoreThemeCategoryProperties.jinit_1 <- function(this, transformInfoInterface) {
        RootStoreCategoryProperties.jinit_1(this, transformInfoInterface)
        RootStoreThemeCategoryProperties.jfields(this)
    invisible(this)
}
RootStoreThemeCategoryProperties.jnew_1 <- function(jp1) { this <- JR.newObject(RootStoreThemeCategoryProperties.jclass); RootStoreThemeCategoryProperties.jinit_1(this, jp1); this }

RootStoreThemeCategoryProperties.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
RootStoreThemeCategoryProperties.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RootStoreThemeCategoryProperties.jclass); RootStoreThemeCategoryProperties.jinit_2(this, jp1, jp2); this }

RootStoreThemeCategoryProperties.jvm_initPath_0 <- function(this) {
        transformInfoHttpStoreInterface <- this$transformInfoInterface
        storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(transformInfoHttpStoreInterface, "jm_getStoreName_0"))
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.send(storeFrontInterface, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "THEMEPATH"))
        abPath <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        httpServletRequest <- JR.send(JR.send(transformInfoHttpStoreInterface, "jm_getPageContext_0"), "jm_getRequest_0")
        this$webAppAbPath <- AbPath.jnew_2(JR.concat(JR.str(JR.send(httpServletRequest, "jm_getContextPath_0")), JR.str(JR.toString(abPath))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        JR.send(this, "jm_setRootFilePath_1", AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.toString(abPath))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
}
JR.defineMethod(RootStoreThemeCategoryProperties.jclass, "jm_initPath_0", RootStoreThemeCategoryProperties.jvm_initPath_0)



