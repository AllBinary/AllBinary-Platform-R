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
# package views.business.context.modules.storefront.customizer

CustomizerUtil.jclass <- JR.newClass("CustomizerUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
CustomizerUtil.jcell_instance <- NULL
CustomizerUtil.jclinitDone <- FALSE
CustomizerUtil.jclinit <- function() {
    if (!CustomizerUtil.jclinitDone) {
        CustomizerUtil.jclinitDone <<- TRUE
        CustomizerUtil.jcell_instance <<- CustomizerUtil.jnew_0()
    }
    invisible(NULL)
}
CustomizerUtil.jstatic_instance <- function() { CustomizerUtil.jclinit(); CustomizerUtil.jcell_instance }
CustomizerUtil.jsetstatic_instance <- function(jvalue) { CustomizerUtil.jclinit(); CustomizerUtil.jcell_instance <<- jvalue; invisible(jvalue) }

CustomizerUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

CustomizerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomizerUtil.jfields(this)
    invisible(this)
}
CustomizerUtil.jnew_0 <- function() { this <- JR.newObject(CustomizerUtil.jclass); CustomizerUtil.jinit_0(this); this }

CustomizerUtil.jm_getInstance_0 <- function() {
        return(CustomizerUtil.jstatic_instance())
}

CustomizerUtil.jvm_getTransformInfoInterfaceToCustomize_2 <- function(this, customizerTransformInfoInterface, transformInfoInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(customizerTransformInfoInterface, "jm_getName_0"))), this, "getTransformInfoInterfaceToCustomize()")
        }
        transformInfoEntityInterface <- TransformInfoEntityBuilder.jm_getInstance_0()
        viewName <- JR.send(transformInfoInterface, "jm_getName_0")
        httpTransformInfoInterface <- customizerTransformInfoInterface
        customizedTransformInfoInterface <- JR.send(transformInfoEntityInterface, "jm_get_3", viewName, JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), JR.send(httpTransformInfoInterface, "jm_getPageContext_0"))
        return(customizedTransformInfoInterface)
}
JR.defineMethod(CustomizerUtil.jclass, "jm_getTransformInfoInterfaceToCustomize_2", CustomizerUtil.jvm_getTransformInfoInterfaceToCustomize_2)

CustomizerUtil.jvm_getTransformInfoObjectConfigComponentNodesToCustomize_2 <- function(this, customizerTransformInfoInterface, transformInfoInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(customizerTransformInfoInterface, "jm_getName_0"))), this, "getTransformInfoObjectConfigComponentNodesToCustomize()")
        }
        transformInfoEntityInterface <- TransformInfoEntityBuilder.jm_getInstance_0()
        viewName <- JR.send(transformInfoInterface, "jm_getName_0")
        httpTransformInfoInterface <- customizerTransformInfoInterface
        customizedTransformInfoInterface <- JR.send(transformInfoEntityInterface, "jm_get_3", viewName, JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), JR.send(httpTransformInfoInterface, "jm_getPageContext_0"))
        return(JR.send(this, "jm_getTransformInfoObjectConfigComponentNodes_1", customizedTransformInfoInterface))
}
JR.defineMethod(CustomizerUtil.jclass, "jm_getTransformInfoObjectConfigComponentNodesToCustomize_2", CustomizerUtil.jvm_getTransformInfoObjectConfigComponentNodesToCustomize_2)

CustomizerUtil.jvm_getTransformInfoObjectConfigComponentNodes_1 <- function(this, transformInfoInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "getTransformInfoObjectConfigComponentNodes()")
        }
        transformInfoObjectConfigInterface <- JR.send(transformInfoInterface, "jm_getObjectConfigInterface_0")
        return(JR.send(transformInfoObjectConfigInterface, "jm_getTransforms_0"))
}
JR.defineMethod(CustomizerUtil.jclass, "jm_getTransformInfoObjectConfigComponentNodes_1", CustomizerUtil.jvm_getTransformInfoObjectConfigComponentNodes_1)

CustomizerUtil.jvm_getTransformInfoObjectConfigGroupComponentNodes_1 <- function(this, transformInfoInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "getTransformInfoObjectConfigComponentNodes()")
        }
        transformInfoObjectConfigInterface <- JR.send(transformInfoInterface, "jm_getObjectConfigInterface_0")
        return(JR.send(transformInfoObjectConfigInterface, "jm_getGroupTransforms_0"))
}
JR.defineMethod(CustomizerUtil.jclass, "jm_getTransformInfoObjectConfigGroupComponentNodes_1", CustomizerUtil.jvm_getTransformInfoObjectConfigGroupComponentNodes_1)

CustomizerUtil.jvm_insert_2 <- function(this, transformInfoInterface, domNodeInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "insert()")
        }
        transformInfoEntityInterface <- TransformInfoEntityBuilder.jm_getInstance_0()
        allViewsToBeModified <- JR.send(this, "jm_getTransformInfoObjectConfigGroupComponentNodes_1", transformInfoInterface)
        document <- DomDocumentHelper.jm_create_0()
        JR.send(document, "jm_appendChild_1", JR.send(domNodeInterface, "jm_toXmlNode_1", document))
        documentString <- XmlDocumentHelper.jm_toString_1(document)
        stringBuffer <- StringMaker.jnew_0()
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(stringBuffer, "jm_append_1", "Total Views For Modification: ")
            JR.send(stringBuffer, "jm_appendint_1", JR.send(allViewsToBeModified, "jm_size_0"))
            JR.send(stringBuffer, "jm_append_1", " New Xml/Data: ")
            JR.send(stringBuffer, "jm_append_1", documentString)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "insert()")
        }
        JR.send(transformInfoInterface, "jm_setData_1", documentString)
        size <- JR.send(allViewsToBeModified, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            transformInfo <- JR.send(allViewsToBeModified, "jm_get_1", index)
            viewNameOfViewToBeModified <- JR.send(transformInfo, "jm_getName_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", JR.send(transformInfoInterface, "jm_getName_0"))
                JR.send(stringBuffer, "jm_append_1", " is modifying view: ")
                JR.send(stringBuffer, "jm_append_1", viewNameOfViewToBeModified)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "insert()")
            }
            httpTransformInfoInterface <- transformInfoInterface
            specifiedTransformInfoInterface <- JR.send(transformInfoEntityInterface, "jm_get_3", viewNameOfViewToBeModified, JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), JR.send(httpTransformInfoInterface, "jm_getPageContext_0"))
            if (is.null(specifiedTransformInfoInterface)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    JR.send(stringBuffer, "jm_append_1", JR.send(transformInfoInterface, "jm_getName_0"))
                    JR.send(stringBuffer, "jm_append_1", " is unable to add data to view: ")
                    JR.send(stringBuffer, "jm_append_1", viewNameOfViewToBeModified)
                    JR.send(stringBuffer, "jm_append_1", " since it does not exist")
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "insert()")
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.send(transformInfoInterface, "jm_getName_0")), " is adding data to view: ")), JR.str(viewNameOfViewToBeModified)), this, "insert()")
                }
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    JR.send(stringBuffer, "jm_append_1", viewNameOfViewToBeModified)
                    JR.send(stringBuffer, "jm_append_1", " is changing data in ")
                    JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(specifiedTransformInfoInterface, "jm_getDataFilePath_0")))
                    JR.send(stringBuffer, "jm_append_1", " to the following data:\n")
                    JR.send(stringBuffer, "jm_append_1", documentString)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "insert()")
                }
                JR.send(this, "jm_write_2", specifiedTransformInfoInterface, documentString)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(CustomizerUtil.jclass, "jm_insert_2", CustomizerUtil.jvm_insert_2)

CustomizerUtil.jvm_write_2 <- function(this, specifiedTransformInfoInterface, documentString) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(specifiedTransformInfoInterface, "jm_getName_0"))), this, "write()")
        }
        transformInfoEntityInterface <- TransformInfoEntityBuilder.jm_getInstance_0()
        JR.send(specifiedTransformInfoInterface, "jm_setData_1", documentString)
        JR.send(transformInfoEntityInterface, "jm_update_1", JR.send(specifiedTransformInfoInterface, "jm_toHashMap_0"))
}
JR.defineMethod(CustomizerUtil.jclass, "jm_write_2", CustomizerUtil.jvm_write_2)

CustomizerUtil.jvm_getViewDataForComponentsInObjectConfig_1 <- function(this, transformInfoInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "getViewDataForComponentsInObjectConfig()")
        }
        transformInfoObjectConfigInterface <- JR.send(transformInfoInterface, "jm_getObjectConfigInterface_0")
        allViewsToBeModified <- JR.send(transformInfoObjectConfigInterface, "jm_getGroupTransforms_0")
        transformInfoEntityInterface <- TransformInfoEntityBuilder.jm_getInstance_0()
        size <- JR.send(allViewsToBeModified, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            nextTransformInfoInterface <- JR.send(allViewsToBeModified, "jm_get_1", index)
            viewNameOfViewToBeModified <- JR.send(nextTransformInfoInterface, "jm_getName_0")
            httpTransformInfoInterface <- transformInfoInterface
            specifiedTransformInfoInterface <- JR.send(transformInfoEntityInterface, "jm_get_3", viewNameOfViewToBeModified, JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), JR.send(httpTransformInfoInterface, "jm_getPageContext_0"))
            return(JR.send(specifiedTransformInfoInterface, "jm_getDataDocument_0"))
                index <- JR.i32(index + 1)
            }
        }
        JR.throw(Exception.jnew_1("No Components Specified in ObjectConfig"))
}
JR.defineMethod(CustomizerUtil.jclass, "jm_getViewDataForComponentsInObjectConfig_1", CustomizerUtil.jvm_getViewDataForComponentsInObjectConfig_1)



