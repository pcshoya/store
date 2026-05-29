<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="dbconnect.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>전체 매장 매출액 조회</title>
</head>
<body>
<jsp:include page="header.jsp" />
<section>
    <h2>전체 매장 매출액 조회</h2>
    <form>
        <table border="1">
            <tr>
                <td>1분기 매출액</td>
                <td>2분기 매출액</td>
                <td>3분기 매출액</td>
                <td>4분기 매출액</td>
                <td>연간매출액</td>
            </tr>
<%
try {
    String sql = "SELECT SUM(first) first_sum, SUM(second) second_sum, SUM(third) third_sum, "
               + "SUM(fourth) fourth_sum, SUM(first + second + third + fourth) total_sum "
               + "FROM tbl_sales";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    ResultSet rs = pstmt.executeQuery();
    if(rs.next()) {
%>
            <tr>
                <td class="td-right"><%=String.format("%,d", rs.getInt("first_sum"))%></td>
                <td class="td-right"><%=String.format("%,d", rs.getInt("second_sum"))%></td>
                <td class="td-right"><%=String.format("%,d", rs.getInt("third_sum"))%></td>
                <td class="td-right"><%=String.format("%,d", rs.getInt("fourth_sum"))%></td>
                <td class="td-right"><%=String.format("%,d", rs.getInt("total_sum"))%></td>
            </tr>
<%
    }
    rs.close();
    pstmt.close();
    conn.close();
} catch(Exception e) {
    out.print("DB 오류 : " + e.getMessage());
}
%>
        </table>
    </form>
</section>
<jsp:include page="footer.jsp" />
</body>
</html>
