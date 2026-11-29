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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

BasicProfileActionScriptOutput.jclass <- JR.newClass("BasicProfileActionScriptOutput", function() BasicProfileActionScriptProcessor.jclass, function() list(ProfileActionScriptOutputInterface.jclass),
    list(), FALSE)
BasicProfileActionScriptOutput.jclinitDone <- FALSE
BasicProfileActionScriptOutput.jclinit <- function() {
    if (!BasicProfileActionScriptOutput.jclinitDone) {
        BasicProfileActionScriptOutput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicProfileActionScriptOutput.jfields <- function(this) {
    invisible(NULL)
}

BasicProfileActionScriptOutput.jinit_2 <- function(this, label, node) {
        BasicProfileActionScriptProcessor.jinit_2(this, label, node)
        BasicProfileActionScriptOutput.jfields(this)
    invisible(this)
}
BasicProfileActionScriptOutput.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicProfileActionScriptOutput.jclass); BasicProfileActionScriptOutput.jinit_2(this, jp1, jp2); this }

BasicProfileActionScriptOutput.jinit_1 <- function(this, label) {
        BasicProfileActionScriptProcessor.jinit_1(this, label)
        BasicProfileActionScriptOutput.jfields(this)
    invisible(this)
}
BasicProfileActionScriptOutput.jnew_1 <- function(jp1) { this <- JR.newObject(BasicProfileActionScriptOutput.jclass); BasicProfileActionScriptOutput.jinit_1(this, jp1); this }

BasicProfileActionScriptOutput.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", GenericProfileActionScriptOutputData.jstatic_NAME())
        return(node)
}
JR.defineMethod(BasicProfileActionScriptOutput.jclass, "jm_toXmlNode_1", BasicProfileActionScriptOutput.jvm_toXmlNode_1)



