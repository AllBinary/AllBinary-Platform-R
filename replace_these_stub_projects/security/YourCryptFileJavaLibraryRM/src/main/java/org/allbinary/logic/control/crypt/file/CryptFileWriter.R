# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.file

CryptFileWriter.jclass <- JR.newClass("CryptFileWriter", function() JObject.jclass, function() list(),
    list(), FALSE)
CryptFileWriter.jclinitDone <- FALSE
CryptFileWriter.jclinit <- function() {
    if (!CryptFileWriter.jclinitDone) {
        CryptFileWriter.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CryptFileWriter.jfields <- function(this) {
    invisible(NULL)
}

CryptFileWriter.jinit_2 <- function(this, decryptedExtension, encryptedExtension) {
    JObject.jinit_0(this)
    CryptFileWriter.jfields(this)
    invisible(this)
}
CryptFileWriter.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CryptFileWriter.jclass); CryptFileWriter.jinit_2(this, jp1, jp2); this }

CryptFileWriter.jvm_write_2 <- function(this, fileAbPath, document) {
}
JR.defineMethod(CryptFileWriter.jclass, "jm_write_2", CryptFileWriter.jvm_write_2)



