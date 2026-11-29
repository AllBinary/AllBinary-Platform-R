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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

StoreFileGenerator.jclass <- JR.newClass("StoreFileGenerator", function() TransformInfoObjectConfigGenerator.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, output = NULL, fileAbPath = NULL, file = NULL), FALSE)
StoreFileGenerator.jclinitDone <- FALSE
StoreFileGenerator.jclinit <- function() {
    if (!StoreFileGenerator.jclinitDone) {
        StoreFileGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFileGenerator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StoreFileGenerator.jinit_1 <- function(this, transformInfoInterface) {
    TransformInfoObjectConfigGenerator.jinit_0(this)
    StoreFileGenerator.jfields(this)
        httpTransformInfoInterface <- transformInfoInterface
        weblisketSession <- WeblisketSession.jnew_2(JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), JR.send(httpTransformInfoInterface, "jm_getPageContext_0"))
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.send(weblisketSession, "jm_getStoreName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        abPath <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        fileName <- JR.send(JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), "jm_get_1", JR.get(InputOutputTypeData.jm_getInstance_0(), "FILE"))
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", fileName)) {
            transformInfoHttpStoreInterface <- transformInfoInterface
            fileName <- JR.send(JR.send(transformInfoInterface, "jm_getName_0"), "jm_substring_1", JR.i32(JR.send(JR.send(transformInfoHttpStoreInterface, "jm_getStoreName_0"), "jm_length_0") + 1))
            outputMappingHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(outputMappingHashMap, "jm_put_2", JR.get(TransformInfosData.jm_getInstance_0(), "PREVIEW"), "Preview")
            JR.send(outputMappingHashMap, "jm_put_2", JR.get(TransformInfosData.jm_getInstance_0(), "SMALL_PREVIEW"), "SmallPreview")
            JR.send(outputMappingHashMap, "jm_put_2", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            replace <- Replace.jnew_1(outputMappingHashMap)
            fileName <- JR.send(replace, "jm_all_1", fileName)
        }
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", fileName)) {
            JR.throw(Exception.jnew_1("TransformInfoObjectConfigGenerator FileName Not Specified"))
        }
        tempOutput <- JR.send(JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), "jm_get_1", JR.get(InputOutputTypeData.jm_getInstance_0(), "NAME"))
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", tempOutput)) {
            tempOutput <- JR.get(InputOutputTypeData.jm_getInstance_0(), "DEFAULT")
        }
        this$output <- tempOutput
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", this$output)) {
            JR.throw(Exception.jnew_1("TransformInfoObjectConfigGenerator Output=extension Not Specified"))
        }
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", fileName)
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
        JR.send(stringBuffer, "jm_append_1", this$output)
        abPath <- AbPath.jnew_2(JR.toString(abPath), JR.toString(stringBuffer))
        this$fileAbPath <- abPath
        this$file <- AbFile.jm_createAbFileFromAbPath_1(this$fileAbPath)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("File: ", JR.str(JR.toString(this$fileAbPath))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
StoreFileGenerator.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFileGenerator.jclass); StoreFileGenerator.jinit_1(this, jp1); this }

StoreFileGenerator.jvm_process_1 <- function(this, input) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", "Processing", this, JR.get(this$commonStrings, "PROCESS"))
        }
        if (!JR.send(this$file, "jm_exists_0")) {
            JR.send(this$file, "jm_createNewFile_0")
        }
        if (JR.send(this$file, "jm_exists_0")) {
            inputStream <- ByteArrayInputStream.jnew_1(JR.getBytes(input))
            JR.send(FileUtil.jm_getInstance_0(), "jm_write_2", inputStream, this$file)
        } else {
            JR.throw(Exception.jnew_1(JR.concat("Could Not Create: ", JR.str(JR.toString(this$fileAbPath)))))
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", "Processed", this, JR.get(this$commonStrings, "PROCESS"))
        }
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreFileGenerator.jclass, "jm_process_1", StoreFileGenerator.jvm_process_1)



