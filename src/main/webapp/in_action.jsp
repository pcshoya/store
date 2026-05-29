<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="dbconnect.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>매출액 등록 처리</title>
</head>
<body>
<%
String storeCode = request.getParameter("store_code");
int first = Integer.parseInt(request.getParameter("first"));
int second = Integer.parseInt(request.getParameter("second"));
int third = Integer.parseInt(request.getParameter("third"));
int fourth = Integer.parseInt(request.getParameter("fourth"));

try {
    String sql = "INSERT INTO TBL_SALES(STORE_CODE, FIRST, SECOND, THIRD, FOURTH) VALUES(?, ?, ?, ?, ?)";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, storeCode);
    pstmt.setInt(2, first);
    pstmt.setInt(3, second);
    pstmt.setInt(4, third);
    pstmt.setInt(5, fourth);
    int result = pstmt.executeUpdate();

    if(result > 0) {
%>
<script>
    alert("매장별 매출액 정보 등록이 완료 되었습니다!");
    location.href = "index.jsp";
</script>
<%
    }
    pstmt.close();
    conn.close();
} catch(Exception e) {
    out.print("DB 오류 : " + e.getMessage());
}
%>
</body>
</html>
