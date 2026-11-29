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
# package views.generic.address

StatesView.jclass <- JR.newClass("StatesView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
StatesView.jclinitDone <- FALSE
StatesView.jclinit <- function() {
    if (!StatesView.jclinitDone) {
        StatesView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StatesView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

StatesView.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StatesView.jfields(this)
    invisible(this)
}
StatesView.jnew_0 <- function() { this <- JR.newObject(StatesView.jclass); StatesView.jinit_0(this); this }

StatesView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            node <- JR.send(document, "jm_createElement_1", StreetAddressData.jstatic_STATES())
            statesFile <- JR.concat(JR.str(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "LINEDATAPATH")))), "states.txt")
            lineReader <- LineReader.jnew_1(statesFile)
            while (JR.send(lineReader, "jm_hasNext_0")) {
                option <- JR.send(lineReader, "jm_next_0")
                JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, StreetAddressData.jstatic_STATE(), option))
            }
            return(node)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StatesView.jclass, "jm_toXmlNode_1", StatesView.jvm_toXmlNode_1)



