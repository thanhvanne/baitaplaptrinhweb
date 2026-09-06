<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ page import="java.util.Enumeration" %>
<%@ page import="org.sitemesh.content.Content" %>
<%@ page import="org.sitemesh.content.ContentProperty" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<%
    Content sitemeshContent = null;

    Enumeration<String> names =
            request.getAttributeNames();

    while (names.hasMoreElements()) {

        String name = names.nextElement();

        Object value =
                request.getAttribute(name);

        if (value instanceof Content) {

            sitemeshContent =
                    (Content) value;

            break;
        }
    }

    String titleValue =
            "ServletShop";

    String headValue = "";
    String bodyValue = "";

    if (sitemeshContent != null) {

        ContentProperty properties =
                sitemeshContent
                        .getExtractedProperties();

        ContentProperty title =
                properties.getChild("title");

        ContentProperty head =
                properties.getChild("head");

        ContentProperty body =
                properties.getChild("body");

        if (title != null
                && title.getValue() != null
                && !title.getValue().isBlank()) {

            titleValue =
                    title.getValue();
        }

        if (head != null
                && head.getValue() != null) {

            headValue =
                    head.getValue();
        }

        if (body != null
                && body.getValue() != null) {

            bodyValue =
                    body.getValue();
        }
    }

    request.setAttribute(
            "decoratorTitle",
            titleValue
    );
%>

<!DOCTYPE html>

<html lang="vi">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>
        <c:out value="${decoratorTitle}"/>
    </title>

    <!-- BOOTSTRAP 5 -->

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- PROJECT CSS -->

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/web.css">

    <%= headValue %>

</head>

<body class="bg-light">

    <%@ include file="/commons/web/header.jsp" %>

    <main class="container py-4"
          style="min-height: calc(100vh - 150px);">

        <%= bodyValue %>

    </main>

    <%@ include file="/commons/web/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js">
    </script>

</body>

</html>