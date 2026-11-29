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
# package org.allbinary.input.automation.configuration

#name="inputAutomationConfiguration", 
InputAutomationConfiguration.jclass <- JR.newClass("InputAutomationConfiguration", function() JObject.jclass, function() list(),
    list(logUtil = NULL, installed = FALSE, inputAutomationModuleConfigurationList = NULL), FALSE)
InputAutomationConfiguration.jcell_FILENAME <- NULL
InputAutomationConfiguration.jclinitDone <- FALSE
InputAutomationConfiguration.jclinit <- function() {
    if (!InputAutomationConfiguration.jclinitDone) {
        InputAutomationConfiguration.jclinitDone <<- TRUE
        InputAutomationConfiguration.jcell_FILENAME <<- "InputAutomationConfig.xml"
    }
    invisible(NULL)
}
InputAutomationConfiguration.jstatic_FILENAME <- function() { InputAutomationConfiguration.jclinit(); InputAutomationConfiguration.jcell_FILENAME }
InputAutomationConfiguration.jsetstatic_FILENAME <- function(jvalue) { InputAutomationConfiguration.jclinit(); InputAutomationConfiguration.jcell_FILENAME <<- jvalue; invisible(jvalue) }

InputAutomationConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InputAutomationConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationConfiguration.jfields(this)
    invisible(this)
}
InputAutomationConfiguration.jnew_0 <- function() { this <- JR.newObject(InputAutomationConfiguration.jclass); InputAutomationConfiguration.jinit_0(this); this }

InputAutomationConfiguration.jm_getFile_0 <- function() {
        return(File.jnew_1(InputAutomationConfiguration.jstatic_FILENAME()))
}

InputAutomationConfiguration.jvm_isInstalled_0 <- function(this) {
        return(this$installed)
}
JR.defineMethod(InputAutomationConfiguration.jclass, "jm_isInstalled_0", InputAutomationConfiguration.jvm_isInstalled_0)

InputAutomationConfiguration.jvm_setInstalled_1 <- function(this, installed) {
        this$installed <- installed
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Installed: ", JR.boolean(installed)), this, "setIntalled")
}
JR.defineMethod(InputAutomationConfiguration.jclass, "jm_setInstalled_1", InputAutomationConfiguration.jvm_setInstalled_1)

InputAutomationConfiguration.jvm_getInputAutomationModuleConfigurationList_0 <- function(this) {
        return(this$inputAutomationModuleConfigurationList)
}
JR.defineMethod(InputAutomationConfiguration.jclass, "jm_getInputAutomationModuleConfigurationList_0", InputAutomationConfiguration.jvm_getInputAutomationModuleConfigurationList_0)

InputAutomationConfiguration.jvm_save_0 <- function(this) {
        document <- DomDocumentHelper.jm_create_0()
        file <- File.jnew_1(InputAutomationConfiguration.jstatic_FILENAME())
        JR.send(FileUtil.jm_getInstance_0(), "jm_copy_2", AbPath.jnew_2(JR.send(file, "jm_getAbsolutePath_0"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")), AbPath.jnew_2(JR.concat(JR.str(JR.send(file, "jm_getAbsolutePath_0")), ".bak.xml"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
        jaxbContext <- JAXBContext.jm_newInstance_1("InputAutomationConfiguration")
        marshaller <- JR.send(jaxbContext, "jm_createMarshaller_0")
        JR.send(marshaller, "jm_setProperty_2", Marshaller.jstatic_JAXB_FORMATTED_OUTPUT(), TRUE)
        JR.send(marshaller, "jm_marshal_2", this, document)
        DomDocumentFileHelper.jm_save_2(FileWrapperUtil.jm_wrapFile_1(file), document)
}
JR.defineMethod(InputAutomationConfiguration.jclass, "jm_save_0", InputAutomationConfiguration.jvm_save_0)



