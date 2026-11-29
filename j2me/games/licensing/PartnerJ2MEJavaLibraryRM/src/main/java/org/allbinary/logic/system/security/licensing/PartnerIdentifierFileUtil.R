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
# package org.allbinary.logic.system.security.licensing

PartnerIdentifierFileUtil.jclass <- JR.newClass("PartnerIdentifierFileUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, FILE_NAME = NULL), FALSE)
PartnerIdentifierFileUtil.jcell_instance <- NULL
PartnerIdentifierFileUtil.jclinitDone <- FALSE
PartnerIdentifierFileUtil.jclinit <- function() {
    if (!PartnerIdentifierFileUtil.jclinitDone) {
        PartnerIdentifierFileUtil.jclinitDone <<- TRUE
        PartnerIdentifierFileUtil.jcell_instance <<- PartnerIdentifierFileUtil.jnew_0()
    }
    invisible(NULL)
}
PartnerIdentifierFileUtil.jstatic_instance <- function() { PartnerIdentifierFileUtil.jclinit(); PartnerIdentifierFileUtil.jcell_instance }
PartnerIdentifierFileUtil.jsetstatic_instance <- function(jvalue) { PartnerIdentifierFileUtil.jclinit(); PartnerIdentifierFileUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PartnerIdentifierFileUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$FILE_NAME <- "partner.txt"
    invisible(NULL)
}
PartnerIdentifierFileUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PartnerIdentifierFileUtil.jfields(this)
    invisible(this)
}
PartnerIdentifierFileUtil.jnew_0 <- function() { this <- JR.newObject(PartnerIdentifierFileUtil.jclass); PartnerIdentifierFileUtil.jinit_0(this); this }

PartnerIdentifierFileUtil.jm_getInstance_0 <- function() {
        return(PartnerIdentifierFileUtil.jstatic_instance())
}

PartnerIdentifierFileUtil.jvm_get_0 <- function(this) {
        jcaught1 <- tryCatch({
            resourceUtil <- ResourceUtil.jm_getInstance_0()
            inputStream <- JR.send(resourceUtil, "jm_getResourceAsStream_1", this$FILE_NAME)
            inputStreamReader <- InputStreamReader.jnew_1(inputStream)
            chars <- JR.newArray(0, 30)
            size <- JR.send(inputStreamReader, "jm_read_1", chars)
            partnerString <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            if (size > 0) {
                partnerString <- JR.newString(chars, 0, size)
            }
            JR.send(inputStreamReader, "jm_close_0")
            return(partnerString)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET"), e)
            return(JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PartnerIdentifierFileUtil.jclass, "jm_get_0", PartnerIdentifierFileUtil.jvm_get_0)



