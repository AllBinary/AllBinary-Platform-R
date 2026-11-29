# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.logic.communication.log.config.type

LogConfigTypeFactory.jclass <- JR.newClass("LogConfigTypeFactory", function() JObject.jclass, function() list(),
    list(NO_DESCRIPTION = NULL, AUTHENTICATION = NULL, AUTHENTICATIONERROR = NULL, CATEGORY = NULL, CATEGORYERROR = NULL, CRYPT = NULL, CRYPTERROR = NULL, EMAILLOGGING = NULL, EMAILLOGGINGERROR = NULL, ENTITYFACTORYERROR = NULL, NETBEANS_MODULE = NULL, NETBEANS_MODULE_ERROR = NULL, FACTORYERROR = NULL, FILE = NULL, FILEERROR = NULL, HTTP = NULL, HTTPERROR = NULL, HTTPREQUEST = NULL, HTTPREQUESTERROR = NULL, IDLOGGING = NULL, JSPEXTRAOUTPUT = NULL, JSPTAGEXTRAOUTPUT = NULL, JSPTAG = NULL, JSPTAGERROR = NULL, LICENSING = NULL, LICENSINGERROR = NULL, LOADER = NULL, LOADERERROR = NULL, OS = NULL, OSERROR = NULL, PAYMENT = NULL, PAYMENTERROR = NULL, PRELOADER = NULL, PRELOADERERROR = NULL, PRODUCTSEARCHLOGGING = NULL, PRODUCTSEARCHLOGGINGERROR = NULL, SERVLET = NULL, SERVLETERROR = NULL, SHIPPINGERROR = NULL, SQLLOGGINGERROR = NULL, SQLLOGGING = NULL, SQLTAGS = NULL, SQLTAGSERROR = NULL, STYLE = NULL, STYLEERROR = NULL, TAGHELPER = NULL, TAGHELPERERROR = NULL, TAGHELPERFACTORY = NULL, TAGHELPERFACTORYERROR = NULL, TAX = NULL, TAXERROR = NULL, VALIDATION = NULL, VALIDATIONERROR = NULL, VIEW = NULL, VIEWERROR = NULL, VIEWFACTORYERROR = NULL, WORKFLOW = NULL, WORKFLOWERROR = NULL, XMLLOGGING = NULL, XMLLOGGINGERROR = NULL, XSLLOGGING = NULL, XSLLOGGINGERROR = NULL, REPLACE = NULL, REPLACE_INFO = NULL, REPLACEERROR = NULL, SQLLOGGINGPOOL = NULL, SQLLOGGINGPOOLERROR = NULL, STATICPAGEGENERATIONLOGGING = NULL, STATICPAGEGENERATIONLOGGINGERROR = NULL), FALSE)
LogConfigTypeFactory.jcell_instance <- NULL
LogConfigTypeFactory.jclinitDone <- FALSE
LogConfigTypeFactory.jclinit <- function() {
    if (!LogConfigTypeFactory.jclinitDone) {
        LogConfigTypeFactory.jclinitDone <<- TRUE
        LogConfigTypeFactory.jcell_instance <<- LogConfigTypeFactory.jnew_0()
    }
    invisible(NULL)
}
LogConfigTypeFactory.jstatic_instance <- function() { LogConfigTypeFactory.jclinit(); LogConfigTypeFactory.jcell_instance }
LogConfigTypeFactory.jsetstatic_instance <- function(jvalue) { LogConfigTypeFactory.jclinit(); LogConfigTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LogConfigTypeFactory.jfields <- function(this) {
    this$NO_DESCRIPTION <- "No Description"
    this$AUTHENTICATION <- LogConfigType.jnew_2("Authentication", this$NO_DESCRIPTION)
    this$AUTHENTICATIONERROR <- LogConfigType.jnew_2("Authentication Error", this$NO_DESCRIPTION)
    this$CATEGORY <- LogConfigType.jnew_2("Category", this$NO_DESCRIPTION)
    this$CATEGORYERROR <- LogConfigType.jnew_2("Category Error", this$NO_DESCRIPTION)
    this$CRYPT <- LogConfigType.jnew_2("Crypt", this$NO_DESCRIPTION)
    this$CRYPTERROR <- LogConfigType.jnew_2("Crypt Error", this$NO_DESCRIPTION)
    this$EMAILLOGGING <- LogConfigType.jnew_2("Email", this$NO_DESCRIPTION)
    this$EMAILLOGGINGERROR <- LogConfigType.jnew_2("Email Error", this$NO_DESCRIPTION)
    this$ENTITYFACTORYERROR <- LogConfigType.jnew_2("Entity Factory Error", this$NO_DESCRIPTION)
    this$NETBEANS_MODULE <- LogConfigType.jnew_2("NetBeans Module", this$NO_DESCRIPTION)
    this$NETBEANS_MODULE_ERROR <- LogConfigType.jnew_2("NetBeans Module Error", this$NO_DESCRIPTION)
    this$FACTORYERROR <- LogConfigType.jnew_2("General Factory Error", this$NO_DESCRIPTION)
    this$FILE <- LogConfigType.jnew_2("File", this$NO_DESCRIPTION)
    this$FILEERROR <- LogConfigType.jnew_2("File Error", this$NO_DESCRIPTION)
    this$HTTP <- LogConfigType.jnew_2("HTTP", this$NO_DESCRIPTION)
    this$HTTPERROR <- LogConfigType.jnew_2("HTTP Error", this$NO_DESCRIPTION)
    this$HTTPREQUEST <- LogConfigType.jnew_2("Http Request", this$NO_DESCRIPTION)
    this$HTTPREQUESTERROR <- LogConfigType.jnew_2("Http Request Error", this$NO_DESCRIPTION)
    this$IDLOGGING <- LogConfigType.jnew_2("ID Logging", this$NO_DESCRIPTION)
    this$JSPEXTRAOUTPUT <- LogConfigType.jnew_2("JSP Extra Output", this$NO_DESCRIPTION)
    this$JSPTAGEXTRAOUTPUT <- LogConfigType.jnew_2("JSP Tag Extra Output", this$NO_DESCRIPTION)
    this$JSPTAG <- LogConfigType.jnew_2("JSP Tag", this$NO_DESCRIPTION)
    this$JSPTAGERROR <- LogConfigType.jnew_2("JSP Tag Error", this$NO_DESCRIPTION)
    this$LICENSING <- LogConfigType.jnew_2("Licensing", this$NO_DESCRIPTION)
    this$LICENSINGERROR <- LogConfigType.jnew_2("Licensing Error", this$NO_DESCRIPTION)
    this$LOADER <- LogConfigType.jnew_2("Loader", this$NO_DESCRIPTION)
    this$LOADERERROR <- LogConfigType.jnew_2("Loader Error", this$NO_DESCRIPTION)
    this$OS <- LogConfigType.jnew_2("OS", this$NO_DESCRIPTION)
    this$OSERROR <- LogConfigType.jnew_2("OS Error", this$NO_DESCRIPTION)
    this$PAYMENT <- LogConfigType.jnew_2("Payment", this$NO_DESCRIPTION)
    this$PAYMENTERROR <- LogConfigType.jnew_2("Payment Error", this$NO_DESCRIPTION)
    this$PRELOADER <- LogConfigType.jnew_2("PreLoader", this$NO_DESCRIPTION)
    this$PRELOADERERROR <- LogConfigType.jnew_2("PreLoader Error", this$NO_DESCRIPTION)
    this$PRODUCTSEARCHLOGGING <- LogConfigType.jnew_2("Product Search Logging", this$NO_DESCRIPTION)
    this$PRODUCTSEARCHLOGGINGERROR <- LogConfigType.jnew_2("Product Search Logging Error", this$NO_DESCRIPTION)
    this$SERVLET <- LogConfigType.jnew_2("Servlet", this$NO_DESCRIPTION)
    this$SERVLETERROR <- LogConfigType.jnew_2("Servlet Error", this$NO_DESCRIPTION)
    this$SHIPPINGERROR <- LogConfigType.jnew_2("Shipping Error", this$NO_DESCRIPTION)
    this$SQLLOGGINGERROR <- LogConfigType.jnew_2("SQL Error", this$NO_DESCRIPTION)
    this$SQLLOGGING <- LogConfigType.jnew_2("SQL Logging", this$NO_DESCRIPTION)
    this$SQLTAGS <- LogConfigType.jnew_2("SQL Tag Logging", this$NO_DESCRIPTION)
    this$SQLTAGSERROR <- LogConfigType.jnew_2("SQL Tag Error", this$NO_DESCRIPTION)
    this$STYLE <- LogConfigType.jnew_2("Style", this$NO_DESCRIPTION)
    this$STYLEERROR <- LogConfigType.jnew_2("Style Error", this$NO_DESCRIPTION)
    this$TAGHELPER <- LogConfigType.jnew_2("Tag Helper", this$NO_DESCRIPTION)
    this$TAGHELPERERROR <- LogConfigType.jnew_2("Tag Helper Error", this$NO_DESCRIPTION)
    this$TAGHELPERFACTORY <- LogConfigType.jnew_2("Tag Helper Factory", this$NO_DESCRIPTION)
    this$TAGHELPERFACTORYERROR <- LogConfigType.jnew_2("Tag Helper Factory Error", this$NO_DESCRIPTION)
    this$TAX <- LogConfigType.jnew_2("Tax", this$NO_DESCRIPTION)
    this$TAXERROR <- LogConfigType.jnew_2("Tax Error", this$NO_DESCRIPTION)
    this$VALIDATION <- LogConfigType.jnew_2("Validation", this$NO_DESCRIPTION)
    this$VALIDATIONERROR <- LogConfigType.jnew_2("Validation Error", this$NO_DESCRIPTION)
    this$VIEW <- LogConfigType.jnew_2("View", this$NO_DESCRIPTION)
    this$VIEWERROR <- LogConfigType.jnew_2("View Error", this$NO_DESCRIPTION)
    this$VIEWFACTORYERROR <- LogConfigType.jnew_2("View Factory Error", this$NO_DESCRIPTION)
    this$WORKFLOW <- LogConfigType.jnew_2("Workflow", this$NO_DESCRIPTION)
    this$WORKFLOWERROR <- LogConfigType.jnew_2("Workflow Error", this$NO_DESCRIPTION)
    this$XMLLOGGING <- LogConfigType.jnew_2("XML Logging", this$NO_DESCRIPTION)
    this$XMLLOGGINGERROR <- LogConfigType.jnew_2("XML Logging Error", this$NO_DESCRIPTION)
    this$XSLLOGGING <- LogConfigType.jnew_2("XSL Logging", this$NO_DESCRIPTION)
    this$XSLLOGGINGERROR <- LogConfigType.jnew_2("XSL Logging Error", this$NO_DESCRIPTION)
    this$REPLACE <- LogConfigType.jnew_2("Replace", this$NO_DESCRIPTION)
    this$REPLACE_INFO <- LogConfigType.jnew_2("Replace Info", this$NO_DESCRIPTION)
    this$REPLACEERROR <- LogConfigType.jnew_2("Replace Error", this$NO_DESCRIPTION)
    this$SQLLOGGINGPOOL <- LogConfigType.jnew_2("SQL Pool", this$NO_DESCRIPTION)
    this$SQLLOGGINGPOOLERROR <- LogConfigType.jnew_2("SQL Pool Error", this$NO_DESCRIPTION)
    this$STATICPAGEGENERATIONLOGGING <- LogConfigType.jnew_2("Static Page Generation Logging", this$NO_DESCRIPTION)
    this$STATICPAGEGENERATIONLOGGINGERROR <- LogConfigType.jnew_2("Static Page Generation Logging Error", this$NO_DESCRIPTION)
    invisible(NULL)
}

LogConfigTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogConfigTypeFactory.jfields(this)
        PreLogUtil.jm_put_3("FreeBlisket", this, JR.get(CommonStrings.jm_getInstance_0(), "CONSTRUCTOR"))
    invisible(this)
}
LogConfigTypeFactory.jnew_0 <- function() { this <- JR.newObject(LogConfigTypeFactory.jclass); LogConfigTypeFactory.jinit_0(this); this }

LogConfigTypeFactory.jm_getInstance_0 <- function() {
        return(LogConfigTypeFactory.jstatic_instance())
}



