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
# package org.allbinary.business.user.commerce.money.tax

TaxFactory.jclass <- JR.newClass("TaxFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, TAXATIONFILENAME = NULL), FALSE)
TaxFactory.jcell_instance <- NULL
TaxFactory.jclinitDone <- FALSE
TaxFactory.jclinit <- function() {
    if (!TaxFactory.jclinitDone) {
        TaxFactory.jclinitDone <<- TRUE
        TaxFactory.jcell_instance <<- TaxFactory.jnew_0()
    }
    invisible(NULL)
}
TaxFactory.jstatic_instance <- function() { TaxFactory.jclinit(); TaxFactory.jcell_instance }
TaxFactory.jsetstatic_instance <- function(jvalue) { TaxFactory.jclinit(); TaxFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TaxFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$TAXATIONFILENAME <- "taxationMethod.xml"
    invisible(NULL)
}

TaxFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TaxFactory.jfields(this)
    invisible(this)
}
TaxFactory.jnew_0 <- function() { this <- JR.newObject(TaxFactory.jclass); TaxFactory.jinit_0(this); this }

TaxFactory.jm_getInstance_0 <- function() {
        return(TaxFactory.jstatic_instance())
}

TaxFactory.jvm_getInstance_2 <- function(this, abeClientInformation, storeFrontInterface) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.send(storeFrontInterface, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        JR.send(stringBuffer, "jm_append_1", "generic")
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        JR.send(stringBuffer, "jm_append_1", "taxes")
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        abPath <- AbPath.jnew_2(JR.toString(stringBuffer), this$TAXATIONFILENAME)
        transformInfoObjectConfigData <- TransformInfoObjectConfigData.jm_getInstance_0()
        data <- JR.send(CryptFileReader.jnew_2(JR.get(transformInfoObjectConfigData, "UNCRYPTED_EXTENSION"), JR.get(transformInfoObjectConfigData, "ENCRYPTED_EXTENSION")), "jm_get_1", abPath)
        document <- DomDocumentHelper.jm_create_1(data)
        taxNameNodeList <- JR.send(document, "jm_getElementsByTagName_1", TaxData.jstatic_NAME())
        {
            index <- 0
            while (index < JR.send(taxNameNodeList, "jm_getLength_0")) {
            node <- JR.send(taxNameNodeList, "jm_item_1", index)
            nodeList <- JR.send(node, "jm_getChildNodes_0")
            if (!is.null(nodeList)) {
                classNameNode <- DomSearchHelper.jm_getNode_2(DynamicObjectData.jstatic_NAME(), nodeList)
                if (!is.null(classNameNode)) {
                    className <- DomNodeHelper.jm_getTextNodeValue_1(classNameNode)
                    return(JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_2", abeClientInformation, className))
                } else {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAX"))) {
                        JR.send(this$logUtil, "jm_putF_3", "Class Node Null", this, JR.get(this$commonStrings, "GET_INSTANCE"))
                    }
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAX"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Tax Name Node Node Children", this, JR.get(this$commonStrings, "GET_INSTANCE"))
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(SimpleStateTaxModule.jnew_0())
}
JR.defineMethod(TaxFactory.jclass, "jm_getInstance_2", TaxFactory.jvm_getInstance_2)



