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
# package org.allbinary.logic.visual.transform.info

TransformInfo.jclass <- JR.newClass("TransformInfo", function() JObject.jclass, function() list(TransformInfoInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, abeClientInformation = NULL, isChild = FALSE, name = NULL, storeName = NULL, objectFileName = NULL, anyType = NULL, objectConfigFileName = NULL, objectConfigInterface = NULL, template = NULL, templateFileName = NULL, dataFileName = NULL, data = NULL), FALSE)
TransformInfo.jclinitDone <- FALSE
TransformInfo.jclinit <- function() {
    if (!TransformInfo.jclinitDone) {
        TransformInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfo.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    this$isChild <- FALSE
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$data <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

TransformInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfo.jfields(this)
    invisible(this)
}
TransformInfo.jnew_0 <- function() { this <- JR.newObject(TransformInfo.jclass); TransformInfo.jinit_0(this); this }

TransformInfo.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    TransformInfo.jfields(this)
        JR.send(this, "jm_setName_1", name)
    invisible(this)
}
TransformInfo.jnew_1 <- function(jp1) { this <- JR.newObject(TransformInfo.jclass); TransformInfo.jinit_1(this, jp1); this }

TransformInfo.jinit_5 <- function(this, name, objectFileName, objectConfigFileName, templateFileName, dataFileName) {
    JObject.jinit_0(this)
    TransformInfo.jfields(this)
        JR.send(this, "jm_setName_1", name)
        JR.send(this, "jm_setObjectFile_1", objectFileName)
        JR.send(this, "jm_setObjectConfigFile_1", objectConfigFileName)
        JR.send(this, "jm_setTemplateFile_1", templateFileName)
        JR.send(this, "jm_setDataFile_1", dataFileName)
    invisible(this)
}
TransformInfo.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(TransformInfo.jclass); TransformInfo.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

TransformInfo.jvm_override_1 <- function(this, hashMap) {
        transformInfoData <- TransformInfoData.jm_getInstance_0()
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        aName <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "NAME"))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", aName)) {
            this$name <- aName
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "TransformInfo properties overridden for: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", "\n properties: ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(hashMap))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "override(HashMap hashMap)")
        }
        aStoreName <- JR.send(hashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", aStoreName)) {
            this$storeName <- aStoreName
        }
        aObjectFileName <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECTFILENAME"))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", aObjectFileName)) {
            this$objectFileName <- aObjectFileName
        }
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
        JR.send(stringBuffer, "jm_append_1", this$storeName)
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        fileAbPath <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        aObject <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECT"))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", aObject)) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("TransformInfo override view Object for: ", JR.str(JR.send(this, "jm_getName_0"))), this, "override(HashMap hashMap)")
            }
            fileDataString <- JR.send(CryptFileReader.jnew_2(JR.get(TransformInfoObjectData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(TransformInfoObjectData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")), "jm_get_1", AbPath.jnew_2(JR.toString(fileAbPath), aObject))
            if (!is.null(fileDataString)) {
                this$anyType <- fileDataString
            }
        }
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECTCONFIG")))) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("TransformInfo override ObjectConfig for: ", JR.str(JR.send(this, "jm_getName_0"))), this, "override(HashMap hashMap)")
            }
            JR.send(this, "jm_setObjectConfig_1", JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECTCONFIG")))
        }
        objectConfigFileName <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECTCONFIGFILENAME"))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", objectConfigFileName)) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("TransformInfo override ObjectConfig File for: ", JR.str(JR.send(this, "jm_getName_0"))), this, "override(HashMap hashMap)")
            }
            JR.send(this, "jm_setObjectConfigFile_1", objectConfigFileName)
        }
        type <- JR.send(hashMap, "jm_get_1", JR.get(OutputTypeData.jm_getInstance_0(), "NAME"))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", type)) {
            if (is.null(JR.send(this, "jm_getObjectConfigInterface_0"))) {
                JR.send(this, "jm_setObjectConfigInterface_1", TransformInfoObjectConfig.jnew_1(this))
            }
            JR.send(JR.send(this, "jm_getObjectConfigInterface_0"), "jm_setOutputTypeName_1", type)
        }
        aTemplateFileName <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "TEMPLATEFILENAME"))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", aTemplateFileName)) {
            this$templateFileName <- aTemplateFileName
        }
        aTemplate <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "TEMPLATE"))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", aTemplate)) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("TransformInfo override Template for: ", JR.str(JR.send(this, "jm_getName_0"))), this, "override(HashMap hashMap)")
            }
            fileDataString <- JR.send(CryptFileReader.jnew_2(JR.get(TransformInfoTemplateData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(TransformInfoTemplateData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")), "jm_get_1", AbPath.jnew_2(JR.toString(fileAbPath), aTemplate))
            if (!JR.send(stringValidationUtil, "jm_isEmpty_1", fileDataString)) {
                this$template <- fileDataString
            }
        }
        aDataFileName <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "DATAFILENAME"))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", aDataFileName)) {
            this$dataFileName <- aDataFileName
        }
        aData <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "DATA"))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", aData)) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("TransformInfo override Data for: ", JR.str(JR.send(this, "jm_getName_0"))), this, "override(HashMap hashMap)")
            }
            fileDataString <- JR.send(CryptFileReader.jnew_2(JR.get(TransformInfoDataData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(TransformInfoDataData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")), "jm_get_1", AbPath.jnew_2(JR.toString(fileAbPath), aData))
            if (!JR.send(stringValidationUtil, "jm_isEmpty_1", fileDataString)) {
                this$data <- fileDataString
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Name: ")
            JR.send(stringBuffer, "jm_append_1", aName)
            JR.send(stringBuffer, "jm_append_1", "\nTemp Object File: ")
            JR.send(stringBuffer, "jm_append_1", aObject)
            JR.send(stringBuffer, "jm_append_1", "\nTemp Object Config File: ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getObjectConfigFilePath_0")))
            JR.send(stringBuffer, "jm_append_1", "\nTemp Template File: ")
            JR.send(stringBuffer, "jm_append_1", aTemplate)
            JR.send(stringBuffer, "jm_append_1", "\nTemp Data File: ")
            JR.send(stringBuffer, "jm_append_1", aData)
            JR.send(stringBuffer, "jm_append_1", "\nStore Name: ")
            JR.send(stringBuffer, "jm_append_1", aStoreName)
            JR.send(stringBuffer, "jm_append_1", "\nObjectFile: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getObjectFile_0"))
            JR.send(stringBuffer, "jm_append_1", "->TransformInfo")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "TransformInfoInterface(HashMap)")
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.send(this, "jm_log_0"), this, "override")
        }
}
JR.defineMethod(TransformInfo.jclass, "jm_override_1", TransformInfo.jvm_override_1)

TransformInfo.jvm_log_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Name: ")
        JR.send(stringBuffer, "jm_append_1", this$name)
        JR.send(stringBuffer, "jm_append_1", "\nObject File: ")
        JR.send(stringBuffer, "jm_append_1", this$objectFileName)
        JR.send(stringBuffer, "jm_append_1", "\nObject Config File Path: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getObjectConfigFile_0"))
        JR.send(stringBuffer, "jm_append_1", "\nTemplate File: ")
        JR.send(stringBuffer, "jm_append_1", this$templateFileName)
        JR.send(stringBuffer, "jm_append_1", "\nData File: ")
        JR.send(stringBuffer, "jm_append_1", this$dataFileName)
        JR.send(stringBuffer, "jm_append_1", "\nStore Name: ")
        JR.send(stringBuffer, "jm_append_1", this$storeName)
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getObjectFile_0"))
        JR.send(stringBuffer, "jm_append_1", "->TransformInfo")
        JR.send(stringBuffer, "jm_append_1", "TransformInfoInterface(HashMap)")
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TransformInfo.jclass, "jm_log_0", TransformInfo.jvm_log_0)

TransformInfo.jvm_setName_1 <- function(this, value) {
        this$name <- value
}
JR.defineMethod(TransformInfo.jclass, "jm_setName_1", TransformInfo.jvm_setName_1)

TransformInfo.jvm_setStoreName_1 <- function(this, value) {
        this$storeName <- value
}
JR.defineMethod(TransformInfo.jclass, "jm_setStoreName_1", TransformInfo.jvm_setStoreName_1)

TransformInfo.jvm_getStoreName_0 <- function(this) {
        return(this$storeName)
}
JR.defineMethod(TransformInfo.jclass, "jm_getStoreName_0", TransformInfo.jvm_getStoreName_0)

TransformInfo.jvm_setObject_1 <- function(this, anyType) {
        this$anyType <- anyType
}
JR.defineMethod(TransformInfo.jclass, "jm_setObject_1", TransformInfo.jvm_setObject_1)

TransformInfo.jvm_setObjectFile_1 <- function(this, value) {
        this$objectFileName <- value
}
JR.defineMethod(TransformInfo.jclass, "jm_setObjectFile_1", TransformInfo.jvm_setObjectFile_1)

TransformInfo.jvm_setTemplate_1 <- function(this, value) {
        this$template <- value
}
JR.defineMethod(TransformInfo.jclass, "jm_setTemplate_1", TransformInfo.jvm_setTemplate_1)

TransformInfo.jvm_setTemplateFile_1 <- function(this, value) {
        this$templateFileName <- value
}
JR.defineMethod(TransformInfo.jclass, "jm_setTemplateFile_1", TransformInfo.jvm_setTemplateFile_1)

TransformInfo.jvm_setObjectConfigFileName_1 <- function(this, value) {
        this$objectConfigFileName <- value
}
JR.defineMethod(TransformInfo.jclass, "jm_setObjectConfigFileName_1", TransformInfo.jvm_setObjectConfigFileName_1)

TransformInfo.jvm_setObjectConfigFile_1 <- function(this, value) {
        this$objectConfigFileName <- value
        JR.send(this, "jm_setObjectConfigInterface_1", JR.send(TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, this, JR.send(this, "jm_getObjectConfigFilePath_0")))
}
JR.defineMethod(TransformInfo.jclass, "jm_setObjectConfigFile_1", TransformInfo.jvm_setObjectConfigFile_1)

TransformInfo.jvm_setObjectConfig_1 <- function(this, value) {
        document <- DomDocumentHelper.jm_create_1(value)
        JR.send(this, "jm_setObjectConfigInterface_1", JR.send(TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, this, document))
}
JR.defineMethod(TransformInfo.jclass, "jm_setObjectConfig_1", TransformInfo.jvm_setObjectConfig_1)

TransformInfo.jvm_setDataFile_1 <- function(this, value) {
        this$dataFileName <- value
}
JR.defineMethod(TransformInfo.jclass, "jm_setDataFile_1", TransformInfo.jvm_setDataFile_1)

TransformInfo.jvm_setData_1 <- function(this, value) {
        this$data <- value
}
JR.defineMethod(TransformInfo.jclass, "jm_setData_1", TransformInfo.jvm_setData_1)

TransformInfo.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(TransformInfo.jclass, "jm_getName_0", TransformInfo.jvm_getName_0)

TransformInfo.jvm_getObject_0 <- function(this) {
        return(this$anyType)
}
JR.defineMethod(TransformInfo.jclass, "jm_getObject_0", TransformInfo.jvm_getObject_0)

TransformInfo.jvm_getObjectFile_0 <- function(this) {
        return(this$objectFileName)
}
JR.defineMethod(TransformInfo.jclass, "jm_getObjectFile_0", TransformInfo.jvm_getObjectFile_0)

TransformInfo.jvm_getTemplate_0 <- function(this) {
        return(this$template)
}
JR.defineMethod(TransformInfo.jclass, "jm_getTemplate_0", TransformInfo.jvm_getTemplate_0)

TransformInfo.jvm_getTemplateFile_0 <- function(this) {
        return(this$templateFileName)
}
JR.defineMethod(TransformInfo.jclass, "jm_getTemplateFile_0", TransformInfo.jvm_getTemplateFile_0)

TransformInfo.jvm_getTemplateFilePath_0 <- function(this) {
        return(AbFilePath.jnew_1(JR.send(this, "jm_getTemplateFile_0")))
}
JR.defineMethod(TransformInfo.jclass, "jm_getTemplateFilePath_0", TransformInfo.jvm_getTemplateFilePath_0)

TransformInfo.jvm_getObjectConfigFilePath_0 <- function(this) {
        return(AbFilePath.jnew_1(JR.send(this, "jm_getObjectConfigFile_0")))
}
JR.defineMethod(TransformInfo.jclass, "jm_getObjectConfigFilePath_0", TransformInfo.jvm_getObjectConfigFilePath_0)

TransformInfo.jvm_getDataFilePath_0 <- function(this) {
        return(AbFilePath.jnew_1(JR.send(this, "jm_getDataFile_0")))
}
JR.defineMethod(TransformInfo.jclass, "jm_getDataFilePath_0", TransformInfo.jvm_getDataFilePath_0)

TransformInfo.jvm_getObjectConfigFile_0 <- function(this) {
        return(this$objectConfigFileName)
}
JR.defineMethod(TransformInfo.jclass, "jm_getObjectConfigFile_0", TransformInfo.jvm_getObjectConfigFile_0)

TransformInfo.jvm_getData_0 <- function(this) {
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        dataFileString <- JR.send(this, "jm_getDataFile_0")
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", dataFileString)) {
            jcaught1 <- tryCatch({
                fileData <- JR.send(CryptFileReader.jnew_2(JR.get(TransformInfoDataData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(TransformInfoDataData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")), "jm_get_1", JR.send(this, "jm_getDataFilePath_0"))
                if (!JR.send(stringValidationUtil, "jm_isEmpty_1", this$data)) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat("Data File overriding existing data: ", JR.str(JR.send(this, "jm_getDataFilePath_0"))), this, "getData()")
                    }
                }
                this$data <- fileData
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                    JR.send(this$logUtil, "jm_put_4", JR.concat("Could Not Load Data from: ", JR.str(JR.send(this, "jm_getDataFile_0"))), this, "getData()", e)
                }
                } else JR.throw(jcaught1)
            }
        }
        jcaught1 <- tryCatch({
            if (!JR.send(stringValidationUtil, "jm_isEmpty_1", this$data)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Data: ", JR.str(XmlDocumentHelper.jm_toString_1(DomDocumentHelper.jm_create_1(this$data)))), this, "getData()")
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "Name: ")
                    JR.send(stringBuffer, "jm_append_1", this$name)
                    JR.send(stringBuffer, "jm_append_1", "\nEmpty Data For: ")
                    JR.send(stringBuffer, "jm_append_1", dataFileString)
                    JR.send(stringBuffer, "jm_append_1", "\nPath: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(this, "jm_getDataFilePath_0"), "jm_toFileSystemString_0"))
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "getData()")
                    }
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Could Not Preview Data: ", JR.str(this$data)), this, "getData()", e)
            }
            } else JR.throw(jcaught1)
        }
        return(this$data)
}
JR.defineMethod(TransformInfo.jclass, "jm_getData_0", TransformInfo.jvm_getData_0)

TransformInfo.jvm_getDataDocument_0 <- function(this) {
        localData <- JR.send(this, "jm_getData_0")
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", localData)) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", "No Data So Creating New Document", this, "getDataDocument()")
            }
            return(DomDocumentHelper.jm_create_0())
        } else {
            document <- DomDocumentHelper.jm_create_1(localData)
            return(document)
        }
}
JR.defineMethod(TransformInfo.jclass, "jm_getDataDocument_0", TransformInfo.jvm_getDataDocument_0)

TransformInfo.jvm_getDataFile_0 <- function(this) {
        return(this$dataFileName)
}
JR.defineMethod(TransformInfo.jclass, "jm_getDataFile_0", TransformInfo.jvm_getDataFile_0)

TransformInfo.jvm_toHashMap_0 <- function(this) {
        transformInfoData <- TransformInfoData.jm_getInstance_0()
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "NAME"), this$name)
        JR.send(hashMap, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), this$storeName)
        JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "OBJECTFILENAME"), this$objectFileName)
        JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "OBJECT"), this$anyType)
        JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "OBJECTCONFIGFILENAME"), JR.send(this, "jm_getObjectConfigFile_0"))
        JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "OBJECTCONFIG"), Encoder.jm_encode_1(JR.getBytes(JR.toString(JR.send(this, "jm_getObjectConfigInterface_0")))))
        JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "TEMPLATEFILENAME"), this$templateFileName)
        JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "TEMPLATE"), this$template)
        JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "DATAFILENAME"), this$dataFileName)
        JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "DATA"), Encoder.jm_encode_1(JR.getBytes(this$data)))
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"), time)
        return(hashMap)
}
JR.defineMethod(TransformInfo.jclass, "jm_toHashMap_0", TransformInfo.jvm_toHashMap_0)

TransformInfo.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", this$name)
        JR.send(vector, "jm_add_1", this$storeName)
        JR.send(vector, "jm_add_1", this$objectFileName)
        JR.send(vector, "jm_add_1", this$anyType)
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getObjectConfigFile_0"))
        JR.send(vector, "jm_add_1", Encoder.jm_encode_1(JR.getBytes(JR.toString(JR.send(this, "jm_getObjectConfigInterface_0")))))
        JR.send(vector, "jm_add_1", this$templateFileName)
        JR.send(vector, "jm_add_1", this$template)
        JR.send(vector, "jm_add_1", this$dataFileName)
        JR.send(vector, "jm_add_1", Encoder.jm_encode_1(JR.getBytes(this$data)))
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(vector, "jm_add_1", time)
        JR.send(vector, "jm_add_1", time)
        return(vector)
}
JR.defineMethod(TransformInfo.jclass, "jm_toVector_0", TransformInfo.jvm_toVector_0)

TransformInfo.jvm_getKey_0 <- function(this) {
        return(JR.send(this, "jm_getName_0"))
}
JR.defineMethod(TransformInfo.jclass, "jm_getKey_0", TransformInfo.jvm_getKey_0)

TransformInfo.jvm_setChild_0 <- function(this) {
        this$isChild <- TRUE
}
JR.defineMethod(TransformInfo.jclass, "jm_setChild_0", TransformInfo.jvm_setChild_0)

TransformInfo.jvm_isChild_0 <- function(this) {
        return(this$isChild)
}
JR.defineMethod(TransformInfo.jclass, "jm_isChild_0", TransformInfo.jvm_isChild_0)

TransformInfo.jvm_getObjectConfigInterface_0 <- function(this) {
        return(this$objectConfigInterface)
}
JR.defineMethod(TransformInfo.jclass, "jm_getObjectConfigInterface_0", TransformInfo.jvm_getObjectConfigInterface_0)

TransformInfo.jvm_setObjectConfigInterface_1 <- function(this, objectConfigInterface) {
        this$objectConfigInterface <- objectConfigInterface
}
JR.defineMethod(TransformInfo.jclass, "jm_setObjectConfigInterface_1", TransformInfo.jvm_setObjectConfigInterface_1)



