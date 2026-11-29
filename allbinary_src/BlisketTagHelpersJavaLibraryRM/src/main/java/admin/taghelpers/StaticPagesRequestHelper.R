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

StaticPagesRequestHelper.jclass <- JR.newClass("StaticPagesRequestHelper", function() AbContext.jclass, function() list(TagHelperInterface.jclass),
    list(logUtil = NULL, abeClientInformation = NULL, request = NULL, storeName = NULL, searchParams = NULL, xslFile = NULL), FALSE)
StaticPagesRequestHelper.jclinitDone <- FALSE
StaticPagesRequestHelper.jclinit <- function() {
    if (!StaticPagesRequestHelper.jclinitDone) {
        StaticPagesRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StaticPagesRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StaticPagesRequestHelper.jinit_2 <- function(this, propertiesHashMap, pageContext) {
        AbContext.jinit_2(this, propertiesHashMap, pageContext)
        StaticPagesRequestHelper.jfields(this)
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        this$xslFile <- JR.send(propertiesHashMap, "jm_get_1", JR.get(TransformInfoData.jm_getInstance_0(), "TEMPLATEFILENAME"))
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
StaticPagesRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(StaticPagesRequestHelper.jclass); StaticPagesRequestHelper.jinit_2(this, jp1, jp2); this }

StaticPagesRequestHelper.jvm_getFormData_0 <- function(this) {
        this$storeName <- JR.send(this$request, "jm_getParameter_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        this$searchParams <- SearchParams.jnew_1(this$request)
}
JR.defineMethod(StaticPagesRequestHelper.jclass, "jm_getFormData_0", StaticPagesRequestHelper.jvm_getFormData_0)

StaticPagesRequestHelper.jvm_email_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", "Generated Static Pages Notification Email", this, "email")
            }
            storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(this$storeName)
            adminEmailSubject <- "Generated Static Pages Email Notification"
            adminEmailTextBody <- JR.concat("Generated static pages for store: ", JR.str(this$storeName))
            adminBasicEmailInfo <- AdminEmailInfo.jnew_2(adminEmailSubject, adminEmailTextBody)
            storeAdminBasicEmailInfo <- StoreEmailInfo.jnew_3(storeFrontInterface, adminEmailSubject, adminEmailTextBody)
            storeAdminEmailInfo <- EmailInfo.jnew_1(storeAdminBasicEmailInfo)
            adminEmailInfo <- EmailInfo.jnew_1(adminBasicEmailInfo)
            adminUserEmailEventHandler <- JR.send(AdminUserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES())
            storeAdminUserEmailEventHandler <- JR.send(StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_3", UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES(), this$abeClientInformation, storeFrontInterface)
            JR.send(storeAdminUserEmailEventHandler, "jm_receiveEmailInfo_2", UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES(), storeAdminEmailInfo)
            JR.send(adminUserEmailEventHandler, "jm_receiveEmailInfo_2", UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES(), adminEmailInfo)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "email", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StaticPagesRequestHelper.jclass, "jm_email_0", StaticPagesRequestHelper.jvm_email_0)

StaticPagesRequestHelper.jvm_generateStaticPages_0 <- function(this) {
        jcaught1 <- tryCatch({
            contentType <- JR.send(AcceptableResponseGenerator.jm_getInstance_0(), "jm_get_1", this$request)
            searchRequest <- SearchRequest.jnew_6(NULL, this$searchParams, this$xslFile, contentType, JR.send(this, "jm_getPropertiesHashMap_0"), JR.send(this, "jm_getPageContext_0"))
            success <- JR.send(ProductListingFactory.jm_getInstance_1(searchRequest), "jm_generateAll_1", this$storeName)
            JR.send(this, "jm_email_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "generateStaticPages()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to generate staticpages table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generateStaticPages()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StaticPagesRequestHelper.jclass, "jm_generateStaticPages_0", StaticPagesRequestHelper.jvm_generateStaticPages_0)

StaticPagesRequestHelper.jvm_makePublic_0 <- function(this) {
        jcaught1 <- tryCatch({
            storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(this$storeName)
            fromAbPath <- AbPath.jnew_2(JR.concat(JR.str(JR.send(storeFrontInterface, "jm_getTestHtmlPath_0")), JR.str(JR.send(storeFrontInterface, "jm_getStaticPath_0"))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            toAbPath <- AbPath.jnew_2(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(JR.send(storeFrontInterface, "jm_getName_0")))), JR.str(JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")))), JR.str(JR.send(storeFrontInterface, "jm_getStaticPath_0"))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            JR.send(FileUtil.jm_getInstance_0(), "jm_copy_2", fromAbPath, toAbPath)
            success <- "Made Public"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "makePublic()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to makePublic"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "makePublic()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StaticPagesRequestHelper.jclass, "jm_makePublic_0", StaticPagesRequestHelper.jvm_makePublic_0)



