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
# package admin.taghelpers

CategoryRequestHelper.jclass <- JR.newClass("CategoryRequestHelper", function() ModifyTable.jclass, function() list(),
    list(logUtil = NULL, pageContext = NULL, hashMap = NULL, request = NULL, categoryLoaderInterface = NULL, categoryInterface = NULL, childCategoryInterface = NULL, transformInfoInterface = NULL), FALSE)
CategoryRequestHelper.jcell_categoryRequest <- NULL
CategoryRequestHelper.jclinitDone <- FALSE
CategoryRequestHelper.jclinit <- function() {
    if (!CategoryRequestHelper.jclinitDone) {
        CategoryRequestHelper.jclinitDone <<- TRUE
        CategoryRequestHelper.jcell_categoryRequest <<- JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "<"), "jm_append_1", JR.get(CategoryData.jm_getInstance_0(), "REQUEST")), "jm_append_1", ">"))
    }
    invisible(NULL)
}
CategoryRequestHelper.jstatic_categoryRequest <- function() { CategoryRequestHelper.jclinit(); CategoryRequestHelper.jcell_categoryRequest }
CategoryRequestHelper.jsetstatic_categoryRequest <- function(jvalue) { CategoryRequestHelper.jclinit(); CategoryRequestHelper.jcell_categoryRequest <<- jvalue; invisible(jvalue) }

CategoryRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CategoryRequestHelper.jinit_2 <- function(this, hashMap, pageContext) {
    ModifyTable.jinit_0(this)
    CategoryRequestHelper.jfields(this)
        jcaught1 <- tryCatch({
            this$request <- JR.send(pageContext, "jm_getRequest_0")
            this$pageContext <- pageContext
            this$hashMap <- hashMap
            JR.send(this, "jm_getXmlData_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "CategoryRequestHelper()", e)
            }
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
CategoryRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CategoryRequestHelper.jclass); CategoryRequestHelper.jinit_2(this, jp1, jp2); this }

CategoryRequestHelper.jvm_getXmlData_0 <- function(this) {
        jcaught1 <- tryCatch({
            map <- JR.send(this$request, "jm_getParameterMap_0")
            categoryData <- CategoryData.jm_getInstance_0()
            keys <- JR.send(map, "jm_keySet_0")
            keyArray <- JR.send(keys, "jm_toArray_0")
            size <- JR.alength(keyArray)
            if (size > 0) {
                xmlRequest <- JR.aget(keyArray, 0)
                index <- 1
                while (index < size && !JR.startsWith(xmlRequest, CategoryRequestHelper.jstatic_categoryRequest())) {
                    xmlRequest <- JR.aget(keyArray, index)
                    if (JR.startsWith(xmlRequest, CategoryRequestHelper.jstatic_categoryRequest())) {
                        break
                    }
                }
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                    JR.send(this$logUtil, "jm_putF_3", xmlRequest, this, "getXmlData()")
                }
                document <- DomDocumentHelper.jm_create_1(xmlRequest)
                requestNode <- DomSearchHelper.jm_getNode_2(JR.get(categoryData, "REQUEST"), JR.send(document, "jm_getChildNodes_0"))
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                    JR.send(this$logUtil, "jm_putF_3", XmlDocumentHelper.jm_toString_1(document), this, "getXmlData()")
                }
                JR.send(this, "jm_setCategoryLoader_1", requestNode)
                parentCategoryNode <- DomSearchHelper.jm_getNode_2(JR.get(categoryData, "PARENT"), JR.send(requestNode, "jm_getChildNodes_0"))
                categoryNode <- DomSearchHelper.jm_getNode_2(JR.get(categoryData, "NAME"), JR.send(parentCategoryNode, "jm_getChildNodes_0"))
                this$categoryInterface <- JR.send(StoreCategoryFactory.jnew_1(this$transformInfoInterface), "jm_getRootInstanceFromNode_1", categoryNode)
                this$categoryInterface <- JR.send(this$categoryLoaderInterface, "jm_get_1", this$categoryInterface)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                    JR.send(this$categoryInterface, "jm_log_0")
                    JR.send(this$logUtil, "jm_putF_3", "Loaded Parent Category", this, "getXmlData()")
                }
                childCategoryNode <- DomSearchHelper.jm_getNodeNoThrow_2(JR.get(categoryData, "NAME"), JR.send(requestNode, "jm_getChildNodes_0"))
                if (!is.null(childCategoryNode)) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                        JR.send(this$logUtil, "jm_putF_3", "Loading Child Category", this, "getXmlData()")
                    }
                    this$childCategoryInterface <- JR.send(StoreCategoryFactory.jnew_1(this$transformInfoInterface), "jm_getInstance_1", childCategoryNode)
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                        JR.send(this$childCategoryInterface, "jm_log_0")
                        JR.send(this$logUtil, "jm_putF_3", "Loaded Child Category", this, "getXmlData()")
                    }
                } else {
                    this$childCategoryInterface <- this$categoryInterface
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getXmlData()", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryRequestHelper.jclass, "jm_getXmlData_0", CategoryRequestHelper.jvm_getXmlData_0)

CategoryRequestHelper.jvm_setCategoryLoader_1 <- function(this, requestNode) {
        storeNameNode <- DomSearchHelper.jm_getNode_2(JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), JR.send(requestNode, "jm_getChildNodes_0"))
        if (!is.null(storeNameNode)) {
            storeName <- DomNodeHelper.jm_getTextNodeValue_1(storeNameNode)
            if (!is.null(storeName)) {
                storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
                this$transformInfoInterface <- TransformInfoBasic.jnew_3(storeFrontInterface, this$hashMap, this$pageContext)
                if (is.null(this$transformInfoInterface)) {
                    JR.throw(Exception.jnew_1("TransformInfo null"))
                }
                storeCategoryFactory <- StoreCategoryFactory.jnew_1(this$transformInfoInterface)
                this$categoryLoaderInterface <- CategoryLoaderFactory.jm_getInstance_1(storeCategoryFactory)
            } else {
                JR.throw(Exception.jnew_1(JR.concat("Store Name Error: ", JR.str(storeName))))
            }
        }
}
JR.defineMethod(CategoryRequestHelper.jclass, "jm_setCategoryLoader_1", CategoryRequestHelper.jvm_setCategoryLoader_1)

CategoryRequestHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Added the following to the Category table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", "inserting", this, "insert()")
            }
            JR.send(this$categoryLoaderInterface, "jm_insert_2", this$categoryInterface, this$childCategoryInterface)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "insert()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add item to Category"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "insert()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryRequestHelper.jclass, "jm_insert_0", CategoryRequestHelper.jvm_insert_0)

CategoryRequestHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.concat(JR.str(JR.concat(JR.str(JR.concat("Successfully Removed ", JR.str(JR.get(CategoryData.jm_getInstance_0(), "NAME")))), "=")), JR.str(JR.send(this$childCategoryInterface, "jm_getPath_0")))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", "Deleting", this, "delete()")
            }
            JR.send(this$categoryLoaderInterface, "jm_delete_2", this$categoryInterface, this$childCategoryInterface)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "delete()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            jcaught2 <- tryCatch({
                error <- JR.concat("Failed to remove category: ", JR.str(JR.send(this$childCategoryInterface, "jm_getPath_0")))
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                    JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "delete()", e)
                }
                return(error)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e2 <- jcaught2
                error <- "Failed to remove category and show the path of the failed category"
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                    JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "delete()", e2)
                }
                return(error)
                } else JR.throw(jcaught2)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryRequestHelper.jclass, "jm_delete_0", CategoryRequestHelper.jvm_delete_0)

CategoryRequestHelper.jvm_viewCategory_0 <- function(this) {
        jcaught1 <- tryCatch({
            document <- JR.send(CategoryComponent.jnew_1(this$childCategoryInterface), "jm_toXmlDoc_0")
            xmlString <- XmlDocumentHelper.jm_toString_1(document)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", xmlString, this, "viewCategory()")
            }
            return(xmlString)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to get Category"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "viewCategory()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryRequestHelper.jclass, "jm_viewCategory_0", CategoryRequestHelper.jvm_viewCategory_0)

CategoryRequestHelper.jvm_viewCategories_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "viewCategories()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to view Categories table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "viewCategories()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryRequestHelper.jclass, "jm_viewCategories_0", CategoryRequestHelper.jvm_viewCategories_0)

CategoryRequestHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "New Item Successfully added"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add Item"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryRequestHelper.jclass, "jm_update_0", CategoryRequestHelper.jvm_update_0)



