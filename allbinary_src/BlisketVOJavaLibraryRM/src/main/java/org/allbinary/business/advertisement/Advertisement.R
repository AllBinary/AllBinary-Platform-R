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
# package org.allbinary.business.advertisement

Advertisement.jclass <- JR.newClass("Advertisement", function() JObject.jclass, function() list(AdvertisementInterface.jclass),
    list(artist = NULL, artistLink = NULL, title = NULL, dateAdded = NULL, directory = NULL, framedLink = NULL, rank = 0, listPrice = NULL, ourPrice = NULL, image = NULL, product = NULL, thumbnail = NULL, displayInBrowserContraintsInterface = NULL), FALSE)
Advertisement.jclinitDone <- FALSE
Advertisement.jclinit <- function() {
    if (!Advertisement.jclinitDone) {
        Advertisement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Advertisement.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Advertisement.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Advertisement.jfields(this)
        this$displayInBrowserContraintsInterface <- NULL
    invisible(this)
}
Advertisement.jnew_0 <- function() { this <- JR.newObject(Advertisement.jclass); Advertisement.jinit_0(this); this }

Advertisement.jvm_getArtist_0 <- function(this) {
        return(this$artist)
}
JR.defineMethod(Advertisement.jclass, "jm_getArtist_0", Advertisement.jvm_getArtist_0)

Advertisement.jvm_setArtist_1 <- function(this, artist) {
        this$artist <- artist
}
JR.defineMethod(Advertisement.jclass, "jm_setArtist_1", Advertisement.jvm_setArtist_1)

Advertisement.jvm_getArtistLink_0 <- function(this) {
        return(this$artistLink)
}
JR.defineMethod(Advertisement.jclass, "jm_getArtistLink_0", Advertisement.jvm_getArtistLink_0)

Advertisement.jvm_setArtistLink_1 <- function(this, artistLink) {
        this$artistLink <- artistLink
}
JR.defineMethod(Advertisement.jclass, "jm_setArtistLink_1", Advertisement.jvm_setArtistLink_1)

Advertisement.jvm_getTitle_0 <- function(this) {
        return(this$title)
}
JR.defineMethod(Advertisement.jclass, "jm_getTitle_0", Advertisement.jvm_getTitle_0)

Advertisement.jvm_setTitle_1 <- function(this, title) {
        this$title <- title
}
JR.defineMethod(Advertisement.jclass, "jm_setTitle_1", Advertisement.jvm_setTitle_1)

Advertisement.jvm_getDateAdded_0 <- function(this) {
        return(this$dateAdded)
}
JR.defineMethod(Advertisement.jclass, "jm_getDateAdded_0", Advertisement.jvm_getDateAdded_0)

Advertisement.jvm_setDateAdded_1 <- function(this, dateAdded) {
        this$dateAdded <- dateAdded
}
JR.defineMethod(Advertisement.jclass, "jm_setDateAdded_1", Advertisement.jvm_setDateAdded_1)

Advertisement.jvm_getDirectory_0 <- function(this) {
        return(this$directory)
}
JR.defineMethod(Advertisement.jclass, "jm_getDirectory_0", Advertisement.jvm_getDirectory_0)

Advertisement.jvm_setDirectory_1 <- function(this, directory) {
        this$directory <- directory
}
JR.defineMethod(Advertisement.jclass, "jm_setDirectory_1", Advertisement.jvm_setDirectory_1)

Advertisement.jvm_getFramedLink_0 <- function(this) {
        return(this$framedLink)
}
JR.defineMethod(Advertisement.jclass, "jm_getFramedLink_0", Advertisement.jvm_getFramedLink_0)

Advertisement.jvm_setFramedLink_1 <- function(this, framedLink) {
        this$framedLink <- framedLink
}
JR.defineMethod(Advertisement.jclass, "jm_setFramedLink_1", Advertisement.jvm_setFramedLink_1)

Advertisement.jvm_getListPrice_0 <- function(this) {
        return(this$listPrice)
}
JR.defineMethod(Advertisement.jclass, "jm_getListPrice_0", Advertisement.jvm_getListPrice_0)

Advertisement.jvm_setListPrice_1 <- function(this, listPrice) {
        this$listPrice <- listPrice
}
JR.defineMethod(Advertisement.jclass, "jm_setListPrice_1", Advertisement.jvm_setListPrice_1)

Advertisement.jvm_getOurPrice_0 <- function(this) {
        return(this$ourPrice)
}
JR.defineMethod(Advertisement.jclass, "jm_getOurPrice_0", Advertisement.jvm_getOurPrice_0)

Advertisement.jvm_setOurPrice_1 <- function(this, ourPrice) {
        this$ourPrice <- ourPrice
}
JR.defineMethod(Advertisement.jclass, "jm_setOurPrice_1", Advertisement.jvm_setOurPrice_1)

Advertisement.jvm_getRank_0 <- function(this) {
        return(this$rank)
}
JR.defineMethod(Advertisement.jclass, "jm_getRank_0", Advertisement.jvm_getRank_0)

Advertisement.jvm_setRank_1 <- function(this, rank) {
        this$rank <- rank
}
JR.defineMethod(Advertisement.jclass, "jm_setRank_1", Advertisement.jvm_setRank_1)

Advertisement.jvm_getImage_0 <- function(this) {
        return(this$image)
}
JR.defineMethod(Advertisement.jclass, "jm_getImage_0", Advertisement.jvm_getImage_0)

Advertisement.jvm_setImage_1 <- function(this, image) {
        this$image <- image
}
JR.defineMethod(Advertisement.jclass, "jm_setImage_1", Advertisement.jvm_setImage_1)

Advertisement.jvm_getProduct_0 <- function(this) {
        return(this$product)
}
JR.defineMethod(Advertisement.jclass, "jm_getProduct_0", Advertisement.jvm_getProduct_0)

Advertisement.jvm_setProduct_1 <- function(this, product) {
        this$product <- product
}
JR.defineMethod(Advertisement.jclass, "jm_setProduct_1", Advertisement.jvm_setProduct_1)

Advertisement.jvm_getThumbnail_0 <- function(this) {
        return(this$thumbnail)
}
JR.defineMethod(Advertisement.jclass, "jm_getThumbnail_0", Advertisement.jvm_getThumbnail_0)

Advertisement.jvm_setThumbnail_1 <- function(this, thumbnail) {
        this$thumbnail <- thumbnail
}
JR.defineMethod(Advertisement.jclass, "jm_setThumbnail_1", Advertisement.jvm_setThumbnail_1)

Advertisement.jvm_getDisplayInBrowserContraintsInterface_0 <- function(this) {
        return(this$displayInBrowserContraintsInterface)
}
JR.defineMethod(Advertisement.jclass, "jm_getDisplayInBrowserContraintsInterface_0", Advertisement.jvm_getDisplayInBrowserContraintsInterface_0)



