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
# package org.allbinary.logic.visual.transform

BasicTransformer.jclass <- JR.newClass("BasicTransformer", function() AbTransformer.jclass, function() list(),
    list(logUtil = NULL, streamUtil = NULL, abeClientInformation = NULL), FALSE)
BasicTransformer.jclinitDone <- FALSE
BasicTransformer.jclinit <- function() {
    if (!BasicTransformer.jclinitDone) {
        BasicTransformer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicTransformer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$streamUtil <- StreamUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

BasicTransformer.jinit_2 <- function(this, abeClientInformation, transformInfoInterface) {
        AbTransformer.jinit_1(this, transformInfoInterface)
        BasicTransformer.jfields(this)
        this$abeClientInformation <- abeClientInformation
        JR.send(this, "jm_setTemplateAsInputStream_0")
    invisible(this)
}
BasicTransformer.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicTransformer.jclass); BasicTransformer.jinit_2(this, jp1, jp2); this }

BasicTransformer.jvm_setEncryptedTemplateFileAsInputStream_1 <- function(this, file) {
        outputStream <- NULL
        inputStream <- NULL
        tryCatch({
            jcaught1 <- tryCatch({
            outputStream <- ByteArrayOutputStream.jnew_0()
            inputStream <- AbFileInputStream.jm_createFromAbFile_1(file)
            outputStream <- JR.send(this$streamUtil, "jm_get_3", inputStream, outputStream, JR.newArray(0, 16384))
            abCrypt <- AbCrypt.jnew_2(KeySpecFactory.jstatic_DESEDE(), JR.send(AbKeys.jm_getInstance_0(), "jm_getKey_2", this$abeClientInformation, JR.send(file, "jm_getAbsolutePath_0")))
            decrypted <- JR.send(abCrypt, "jm_decrypt_1", JR.send(outputStream, "jm_toByteArray_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Decrypted Template: \n", JR.str(JR.newString(decrypted))), this, "setEncryptedTemplateFileAsInputStream(file)")
            }
            JR.send(this, "jm_setInputStream_1", ByteArrayInputStream.jnew_1(decrypted))
            JR.send(this, "jm_setURIResolver_1", BasicUriResolver.jnew_1(JR.get(TransformInfoTemplateData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Failed to get Encrypted File: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(file, "jm_getPath_0"))
                JR.send(stringBuffer, "jm_append_1", " \nName:")
                JR.send(stringBuffer, "jm_append_1", JR.send(file, "jm_getName_0"))
                JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), this, "setEncryptedTemplateFileAsInputStream()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(this$streamUtil, "jm_close_1", outputStream)
            JR.send(this$streamUtil, "jm_close_1", inputStream)
        })
}
JR.defineMethod(BasicTransformer.jclass, "jm_setEncryptedTemplateFileAsInputStream_1", BasicTransformer.jvm_setEncryptedTemplateFileAsInputStream_1)

BasicTransformer.jvm_setEncryptedTemplateAsInputStream_0 <- function(this) {
        outputStream <- NULL
        inputStream <- NULL
        tryCatch({
            jcaught1 <- tryCatch({
            outputStream <- ByteArrayOutputStream.jnew_0()
            inputStream <- ByteArrayInputStream.jnew_1(JR.send(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getTemplate_0"), "jm_getBytes_0"))
            outputStream <- JR.send(this$streamUtil, "jm_get_3", inputStream, outputStream, JR.newArray(0, 16384))
            abCrypt <- AbCrypt.jnew_2(KeySpecFactory.jstatic_DESEDE(), JR.send(AbKeys.jm_getInstance_0(), "jm_getKey_2", this$abeClientInformation, JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0")))
            decrypted <- JR.send(abCrypt, "jm_decrypt_1", JR.send(outputStream, "jm_toByteArray_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Decrypted Template: \n", JR.str(JR.toString(decrypted))), this, "setEncryptedTemplateAsInputStream()")
            }
            JR.send(this, "jm_setInputStream_1", ByteArrayInputStream.jnew_1(decrypted))
            JR.send(this, "jm_setURIResolver_1", BasicUriResolver.jnew_1(JR.get(TransformInfoTemplateData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Failed to set with template: ", JR.str(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getTemplateFilePath_0"))), this, "setEncryptedTemplateFileAsInputStream()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(this$streamUtil, "jm_close_1", outputStream)
            JR.send(this$streamUtil, "jm_close_1", inputStream)
        })
}
JR.defineMethod(BasicTransformer.jclass, "jm_setEncryptedTemplateAsInputStream_0", BasicTransformer.jvm_setEncryptedTemplateAsInputStream_0)

BasicTransformer.jvm_setTemplateAsInputStream_0 <- function(this) {
        inputStream <- NULL
        outputStream <- NULL
        tryCatch({
            jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_log_0"), this, "setTemplateAsInputStream()")
            }
            transformInfoTemplateData <- TransformInfoTemplateData.jm_getInstance_0()
            pathUtil <- PathUtil.jm_getInstance_0()
            if (!is.null(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getTemplateFilePath_0"))) {
                extension <- JR.send(pathUtil, "jm_getExtensionWithAbPath_1", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getTemplateFilePath_0"))
                filePath <- JR.send(pathUtil, "jm_getWithoutExtensionWithAbPath_1", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getTemplateFilePath_0"))
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_log_0"), this, "setTemplateAsInputStream()")
                }
                if (JR.compareTo(extension, JR.get(transformInfoTemplateData, "UNCRYPTED_EXTENSION")) == 0) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", filePath)
                    JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
                    JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoTemplateData, "ENCRYPTED_EXTENSION"))
                    encFile <- AbFile.jm_createAbFile_1(JR.toString(stringBuffer))
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_log_0"), this, "setTemplateAsInputStream()")
                    }
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                        stringBuffer <- StringMaker.jnew_0()
                        JR.send(stringBuffer, "jm_append_1", "Encrypted Template File isFile=")
                        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(encFile, "jm_isFile_0"))
                        JR.send(stringBuffer, "jm_append_1", "\nEncTemplateFilePath: ")
                        JR.send(stringBuffer, "jm_append_1", JR.send(encFile, "jm_getPath_0"))
                        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "setTemplateAsInputStream()")
                    }
                    if (JR.send(encFile, "jm_isFile_0")) {
                        JR.send(this, "jm_setEncryptedTemplateFileAsInputStream_1", encFile)
                        return(invisible(NULL))
                    } else {
                        file <- AbFile.jm_createAbFileFromAbPath_1(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getTemplateFilePath_0"))
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                            JR.send(this$logUtil, "jm_putF_3", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_log_0"), this, "setTemplateAsInputStream()")
                        }
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                            JR.send(this$logUtil, "jm_putF_3", JR.concat("Template File isFile=", JR.boolean(JR.send(file, "jm_isFile_0"))), this, "setTemplateAsInputStream()")
                        }
                        if (JR.send(file, "jm_isFile_0")) {
                            inputStream <- AbFileInputStream.jm_createFromAbFile_1(file)
                            outputStream <- ByteArrayOutputStream.jnew_0()
                            outputStream <- JR.send(this$streamUtil, "jm_get_3", inputStream, outputStream, JR.newArray(0, 16384))
                            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                                JR.send(this$logUtil, "jm_putF_3", JR.concat("Template: ", JR.str(JR.toString(outputStream))), this, "getTemplateAsInputStream()")
                            }
                            JR.send(this, "jm_setInputStream_1", ByteArrayInputStream.jnew_1(JR.send(outputStream, "jm_toByteArray_0")))
                            JR.send(this, "jm_setURIResolver_1", BasicUriResolver.jnew_1(JR.get(transformInfoTemplateData, "UNCRYPTED_EXTENSION")))
                            return(invisible(NULL))
                        }
                    }
                } else if (JR.compareTo(extension, JR.get(transformInfoTemplateData, "ENCRYPTED_EXTENSION")) == 0) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", filePath)
                    JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
                    JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoTemplateData, "ENCRYPTED_EXTENSION"))
                    file <- AbFile.jm_createAbFile_1(JR.toString(stringBuffer))
                    if (JR.send(file, "jm_isFile_0")) {
                        JR.send(this, "jm_setEncryptedTemplateFileAsInputStream_1", file)
                    }
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("View Template File Type Is Not Recognized: ", JR.str(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getTemplateFilePath_0")))))
                }
            } else {
                JR.send(this, "jm_setEncryptedTemplateAsInputStream_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to get Template Data", this, "setTemplateAsInputStream()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(this$streamUtil, "jm_close_1", outputStream)
            JR.send(this$streamUtil, "jm_close_1", inputStream)
        })
        JR.throw(Exception.jnew_1("Error setTemplateAsInputStream()"))
}
JR.defineMethod(BasicTransformer.jclass, "jm_setTemplateAsInputStream_0", BasicTransformer.jvm_setTemplateAsInputStream_0)



