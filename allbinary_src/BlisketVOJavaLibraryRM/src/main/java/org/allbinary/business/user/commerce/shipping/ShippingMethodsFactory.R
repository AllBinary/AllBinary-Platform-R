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
# package org.allbinary.business.user.commerce.shipping

ShippingMethodsFactory.jclass <- JR.newClass("ShippingMethodsFactory", function() JObject.jclass, function() list(),
    list(defaultShippingMethodInterface = NULL, document = NULL, shippingVector = NULL), FALSE)
ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING <- NULL
ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME <- NULL
ShippingMethodsFactory.jclinitDone <- FALSE
ShippingMethodsFactory.jclinit <- function() {
    if (!ShippingMethodsFactory.jclinitDone) {
        ShippingMethodsFactory.jclinitDone <<- TRUE
        (function() {
        stringBuffer <- StringMaker.jnew_0()
        sep <- JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")
        JR.send(stringBuffer, "jm_append_1", sep)
        JR.send(stringBuffer, "jm_append_1", "generic")
        JR.send(stringBuffer, "jm_append_1", sep)
        JR.send(stringBuffer, "jm_append_1", "shipping")
        JR.send(stringBuffer, "jm_append_1", sep)
        ShippingMethodsFactory.jsetstatic_SHIPPINGMETHODSFILEPATHSTRING(JR.toString(stringBuffer))
        })()
        ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME <<- "shippingMethods.xml"
    }
    invisible(NULL)
}
ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILEPATHSTRING <- function() { ShippingMethodsFactory.jclinit(); ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING }
ShippingMethodsFactory.jsetstatic_SHIPPINGMETHODSFILEPATHSTRING <- function(jvalue) { ShippingMethodsFactory.jclinit(); ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING <<- jvalue; invisible(jvalue) }
ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILENAME <- function() { ShippingMethodsFactory.jclinit(); ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME }
ShippingMethodsFactory.jsetstatic_SHIPPINGMETHODSFILENAME <- function(jvalue) { ShippingMethodsFactory.jclinit(); ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME <<- jvalue; invisible(jvalue) }

ShippingMethodsFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ShippingMethodsFactory.jinit_2 <- function(this, abeClientInformation, storeFrontInterface) {
    JObject.jinit_0(this)
    ShippingMethodsFactory.jfields(this)
        stringBuffer <- StringMaker.jnew_0()
        sep <- JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.send(storeFrontInterface, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", sep)
        JR.send(stringBuffer, "jm_append_1", ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILEPATHSTRING())
        abPath <- AbPath.jnew_2(JR.toString(stringBuffer), ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILENAME())
        data <- JR.send(CryptFileReader.jnew_2(JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")), "jm_get_1", abPath)
        this$document <- DomDocumentHelper.jm_create_1(data)
        this$shippingVector <- BasicArrayListD.jnew_0()
        nodeList <- JR.send(this$document, "jm_getElementsByTagName_1", ShippingMethodsData.jstatic_NAME())
        {
            index <- 0
            while (index < JR.send(nodeList, "jm_getLength_0")) {
            node <- JR.send(nodeList, "jm_item_1", index)
            shippingMethodNodeChildren <- JR.send(node, "jm_getChildNodes_0")
            shippingMethodNameNode <- DomSearchHelper.jm_getNode_2(ShippingMethodData.jstatic_NAME(), shippingMethodNodeChildren)
            classNameNode <- DomSearchHelper.jm_getNode_2(DynamicObjectData.jstatic_NAME(), JR.send(shippingMethodNameNode, "jm_getChildNodes_0"))
            shippingMethodClassName <- DomNodeHelper.jm_getTextNodeValue_1(classNameNode)
            shippingMethodInterface <- JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_2", abeClientInformation, shippingMethodClassName)
            JR.send(this$shippingVector, "jm_add_1", shippingMethodInterface)
            defaultShippingMethodNameNode <- DomSearchHelper.jm_getNode_2(ShippingMethodData.jstatic_DEFAULT(), JR.send(shippingMethodNameNode, "jm_getChildNodes_0"))
            defaultShippingMethodNameNodeValue <- DomNodeHelper.jm_getTextNodeValue_1(defaultShippingMethodNameNode)
            if (!is.null(defaultShippingMethodNameNodeValue) && JR.compareTo(defaultShippingMethodNameNodeValue, ShippingMethodData.jstatic_DEFAULT()) == 0) {
                this$defaultShippingMethodInterface <- shippingMethodInterface
            }
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(this$shippingVector, "jm_size_0") < 1) {
            this$defaultShippingMethodInterface <- BasicWeightShippingModuleView.jnew_0()
            JR.send(this$shippingVector, "jm_add_1", this$defaultShippingMethodInterface)
            JR.send(this$shippingVector, "jm_add_1", NoShippingModuleView.jnew_0())
        }
    invisible(this)
}
ShippingMethodsFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ShippingMethodsFactory.jclass); ShippingMethodsFactory.jinit_2(this, jp1, jp2); this }

ShippingMethodsFactory.jvm_getInstance_0 <- function(this) {
        return(this$shippingVector)
}
JR.defineMethod(ShippingMethodsFactory.jclass, "jm_getInstance_0", ShippingMethodsFactory.jvm_getInstance_0)

ShippingMethodsFactory.jvm_getDefaultInstance_0 <- function(this) {
        return(this$defaultShippingMethodInterface)
}
JR.defineMethod(ShippingMethodsFactory.jclass, "jm_getDefaultInstance_0", ShippingMethodsFactory.jvm_getDefaultInstance_0)



