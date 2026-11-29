# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.file

CryptFileReader.jclass <- JR.newClass("CryptFileReader", function() JObject.jclass, function() list(),
    list(), FALSE)
CryptFileReader.jclinitDone <- FALSE
CryptFileReader.jclinit <- function() {
    if (!CryptFileReader.jclinitDone) {
        CryptFileReader.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CryptFileReader.jfields <- function(this) {
    invisible(NULL)
}

CryptFileReader.jinit_2 <- function(this, decryptedExtension, encryptedExtension) {
    JObject.jinit_0(this)
    CryptFileReader.jfields(this)
    invisible(this)
}
CryptFileReader.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CryptFileReader.jclass); CryptFileReader.jinit_2(this, jp1, jp2); this }

CryptFileReader.jvm_get_1 <- function(this, fileAbPath) {
        return(NULL)
}
JR.defineMethod(CryptFileReader.jclass, "jm_get_1", CryptFileReader.jvm_get_1)

CryptFileReader.jvm_getInputStream_1 <- function(this, fileAbPath) {
        return(NULL)
}
JR.defineMethod(CryptFileReader.jclass, "jm_getInputStream_1", CryptFileReader.jvm_getInputStream_1)



