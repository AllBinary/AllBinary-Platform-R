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
# package org.allbinary.logic.system.security.crypt

WeakCrypt.jclass <- JR.newClass("WeakCrypt", function() JObject.jclass, function() list(),
    list(tsUtil = NULL, abCrypt = NULL), FALSE)
WeakCrypt.jcell_keys <- NULL
WeakCrypt.jcell_KEYMAX <- 0
WeakCrypt.jclinitDone <- FALSE
WeakCrypt.jclinit <- function() {
    if (!WeakCrypt.jclinitDone) {
        WeakCrypt.jclinitDone <<- TRUE
        WeakCrypt.jcell_keys <<- JR.arrayOf(list(), "qwres6qewrupoi1132790jfahleavi89398", "143uk32lngf8675gt1tv9214uvt924ut9u9", "12kvjlvlkv11445v12951v512v9m51295v1", "gampipoiupg4g43y5u238tu2485u20u0932", "a93u5uu02s2d2g3259u4395u409u093u9vu", "nlkxzj90je3mln9l8l89qjf0j3v50j23r9j", "2lk5fn5j23nr8f0233vq35n23jn58vhy843", "9q24334m598t092tkn2iv0982456n425j9g", "5m9uvmt9436243m5v34g09d43i52ki35g99", "n123lr1iubiu2br32lv32rbu23b32ub2rlb", "va0u0iovji2ojpvj2oij22poiu4ov2uv28v", "bkk80gn2v9uc902340ut209pcup0u09utc9", "mn32m32neee23c42fn32nf3mf2n3fn2m3fm", "zcxpozo3423voizupovsijevnv3n33o33n3", "v0345324thv93h03893893vh893v8h3vhzz", "v8na898v8wyef9ty39yv98yaw39yeeyf8ye", "45zd36d34jg09434hfshp8uj9sy8s7cyr78", "b098yy0908vdvh983b2lb327980a76s5e5e", "v90y9v9p8y3r98pagsdgsagyr6y3985yhfh", "vblkzhhzp8yvzi8u4t9856456zy3rv8a388", "da7696023rgf28dssfa98asd879hg32hewe", "afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf", "4gijvqo8vq984hv984hj5j3511h832hf833")
        WeakCrypt.jcell_KEYMAX <<- JR.alength(WeakCrypt.jstatic_keys())
    }
    invisible(NULL)
}
WeakCrypt.jstatic_keys <- function() { WeakCrypt.jclinit(); WeakCrypt.jcell_keys }
WeakCrypt.jsetstatic_keys <- function(jvalue) { WeakCrypt.jclinit(); WeakCrypt.jcell_keys <<- jvalue; invisible(jvalue) }
WeakCrypt.jstatic_KEYMAX <- function() { WeakCrypt.jclinit(); WeakCrypt.jcell_KEYMAX }
WeakCrypt.jsetstatic_KEYMAX <- function(jvalue) { WeakCrypt.jclinit(); WeakCrypt.jcell_KEYMAX <<- jvalue; invisible(jvalue) }

WeakCrypt.jfields <- function(this) {
    this$tsUtil <- TsUtil.jm_getInstance_0()
    this$abCrypt <- AbCrypt.jnew_1(JR.get(KeySpecFactory.jm_getInstance_0(), "DES"))
    invisible(NULL)
}

WeakCrypt.jinit_1 <- function(this, key) {
    JObject.jinit_0(this)
    WeakCrypt.jfields(this)
        jcaught1 <- tryCatch({
            JR.send(this$abCrypt, "jm_init_1", JR.aget(WeakCrypt.jstatic_keys(), key))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), this, "SuperCrypt(key)", e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
WeakCrypt.jnew_1 <- function(jp1) { this <- JR.newObject(WeakCrypt.jclass); WeakCrypt.jinit_1(this, jp1); this }

WeakCrypt.jvm_encrypt_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            crypted <- JR.send(this$abCrypt, "jm_encrypt_1", JR.send(this$tsUtil, "jm_getByteArray_1", value))
            return(DatabaseEncoder.jm_encode_1(crypted))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4("Encrypt Failed", this, "encrypt", e)
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WeakCrypt.jclass, "jm_encrypt_1", WeakCrypt.jvm_encrypt_1)

WeakCrypt.jvm_decrypt_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            decrypted <- JR.send(this$abCrypt, "jm_decrypt_1", DatabaseEncoder.jm_decode_1(value))
            return(JR.newString(decrypted))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4("decrypt Failed", this, "decrypt", e)
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WeakCrypt.jclass, "jm_decrypt_1", WeakCrypt.jvm_decrypt_1)



