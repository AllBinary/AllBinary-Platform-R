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
# package org.allbinary.business.user.commerce.money.tax.modules

SimpleStateTaxModule.jclass <- JR.newClass("SimpleStateTaxModule", function() JObject.jclass, function() list(TaxModuleInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, streetAddress = NULL, storeFrontInterface = NULL, ALL = NULL, STATETAXPATH = NULL, STATETAXFILE = NULL, document = NULL), FALSE)
SimpleStateTaxModule.jclinitDone <- FALSE
SimpleStateTaxModule.jclinit <- function() {
    if (!SimpleStateTaxModule.jclinitDone) {
        SimpleStateTaxModule.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimpleStateTaxModule.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$ALL <- JR.get(CommonPhoneStrings.jm_getInstance_0(), "STAR")
    this$STATETAXPATH <- "/generic/taxes/"
    this$STATETAXFILE <- "stateTaxation.xml"
    invisible(NULL)
    invisible(NULL)
}

SimpleStateTaxModule.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SimpleStateTaxModule.jfields(this)
    invisible(this)
}
SimpleStateTaxModule.jnew_0 <- function() { this <- JR.newObject(SimpleStateTaxModule.jclass); SimpleStateTaxModule.jinit_0(this); this }

SimpleStateTaxModule.jvm_getTaxRate_2 <- function(this, streetAddress, storeFrontInterface) {
        this$streetAddress <- streetAddress
        this$storeFrontInterface <- storeFrontInterface
        fileAbPath <- AbPath.jnew_2(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH")))), JR.str(JR.send(this$storeFrontInterface, "jm_getName_0")))), JR.str(this$STATETAXPATH)), this$STATETAXFILE)
        data <- JR.send(CryptFileReader.jnew_2(JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")), "jm_get_1", fileAbPath)
        this$document <- DomDocumentHelper.jm_create_1(data)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAX"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Tax Doc: ", JR.str(XmlDocumentHelper.jm_toString_1(this$document))), this, "getTaxRate")
        }
        state <- JR.send(this$streetAddress, "jm_getState_0")
        country <- JR.send(this$streetAddress, "jm_getCountry_0")
        state <- JR.toUpperCase(state)
        nodeList <- JR.send(this$document, "jm_getElementsByTagName_1", TaxData.jstatic_NAME())
        {
            index <- 0
            while (index < JR.send(nodeList, "jm_getLength_0")) {
            node <- JR.send(nodeList, "jm_item_1", index)
            taxNodeChildren <- JR.send(node, "jm_getChildNodes_0")
            streetAddressNode <- DomSearchHelper.jm_getNode_2(StreetAddressData.jstatic_NAME(), taxNodeChildren)
            taxableStreetAddress <- StreetAddress.jnew_1(streetAddressNode)
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            if (!JR.send(stringValidationUtil, "jm_isEmpty_1", country) && !JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(taxableStreetAddress, "jm_getCountry_0")) && JR.compareTo(country, JR.send(taxableStreetAddress, "jm_getCountry_0")) == 0) {
                if (!is.null(state) && !is.null(JR.send(taxableStreetAddress, "jm_getState_0")) && JR.compareTo(state, JR.send(taxableStreetAddress, "jm_getState_0")) == 0) {
                    rateNode <- DomSearchHelper.jm_getNode_2(TaxData.jstatic_RATE(), taxNodeChildren)
                    taxRate <- DomNodeHelper.jm_getTextNodeValue_1(rateNode)
                    taxRateFloat <- JR.send(taxRate, "jm_floatValue_0") * .01
                    return(taxRateFloat)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(0)
}
JR.defineMethod(SimpleStateTaxModule.jclass, "jm_getTaxRate_2", SimpleStateTaxModule.jvm_getTaxRate_2)

SimpleStateTaxModule.jvm_isValid_2 <- function(this, streetAddress, storeFrontInterface) {
        jcaught1 <- tryCatch({
            this$streetAddress <- streetAddress
            this$storeFrontInterface <- storeFrontInterface
            fileAbPath <- AbPath.jnew_2(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH")))), JR.str(JR.send(this$storeFrontInterface, "jm_getName_0")))), JR.str(this$STATETAXPATH)), this$STATETAXFILE)
            data <- JR.send(CryptFileReader.jnew_2(JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")), "jm_get_1", fileAbPath)
            this$document <- DomDocumentHelper.jm_create_1(data)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAX"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Tax Doc: ", JR.str(XmlDocumentHelper.jm_toString_1(this$document))), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            country <- JR.send(this$streetAddress, "jm_getCountry_0")
            rootNode <- JR.send(JR.send(this$document, "jm_getElementsByTagName_1", JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "NAME")), "jm_item_1", 0)
            nodeList <- JR.send(this$document, "jm_getElementsByTagName_1", TaxData.jstatic_NAME())
            {
                index <- 0
                while (index < JR.send(nodeList, "jm_getLength_0")) {
                node <- JR.send(nodeList, "jm_item_1", index)
                taxNodeChildren <- JR.send(node, "jm_getChildNodes_0")
                streetAddressNode <- DomSearchHelper.jm_getNode_2(StreetAddressData.jstatic_NAME(), taxNodeChildren)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAX"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "StreetAddress Node: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(streetAddressNode, "jm_getNodeName_0"))
                    JR.send(stringBuffer, "jm_append_1", " Value: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(streetAddressNode, "jm_getNodeValue_0"))
                    JR.send(stringBuffer, "jm_append_1", " Number Of Children: ")
                    JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(streetAddressNode, "jm_getChildNodes_0"), "jm_getLength_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                taxableStreetAddress <- StreetAddress.jnew_1(streetAddressNode)
                stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
                if (!JR.send(stringValidationUtil, "jm_isEmpty_1", country) && !JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(taxableStreetAddress, "jm_getCountry_0")) && JR.send(JR.send(taxableStreetAddress, "jm_getCountry_0"), "jm_compareTo_1", this$ALL) == 0) {
                    return(TRUE)
                }
                if (!JR.send(stringValidationUtil, "jm_isEmpty_1", country) && !JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(taxableStreetAddress, "jm_getCountry_0")) && JR.compareTo(country, JR.send(taxableStreetAddress, "jm_getCountry_0")) == 0) {
                    state <- JR.send(this$streetAddress, "jm_getState_0")
                    if (!is.null(state)) {
                        return(TRUE)
                    }
                }
                    index <- JR.i32(index + 1)
                }
            }
            return(FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SimpleStateTaxModule.jclass, "jm_isValid_2", SimpleStateTaxModule.jvm_isValid_2)



