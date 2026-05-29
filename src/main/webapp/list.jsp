<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="dbconnect.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>개별 매장 매출액 조회</title>
</head>
<body>
<jsp:include page="header.jsp" />
<section>
    <h2>개별 매장 매출액 조회</h2>
    <form>
        <table border="1">
            <tr>
                <td>매장이름</td>
                <td>1분기 매출액</td>
                <td>2분기 매출액</td>
                <td>3분기 매출액</td>
                <td>4분기 매출액</td>
                <td>연간 매출액</td>
                <td>창립일</td>
            </tr>
<%
try {
    String sql = "SELECT st.store_name, sa.first, sa.second, sa.third, sa.fourth, "
               + "(sa.first + sa.second + sa.third + sa.fourth) total, "
               + "TO_CHAR(TO_DATE(st.founders_day, 'YYYYMMDD'), 'YYYY\"년\"MM\"월\"DD\"일\"') founders_day "
               + "FROM tbl_store st, tbl_sales sa "
               + "WHERE st.store_code = sa.store_code "
               + "ORDER BY st.store_code";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    ResultSet rs = pstmt.executeQuery();
    while(rs.next()) {
%>
            <tr>
                <td><%=rs.getString("store_name")%></td>
                <td class="td-right"><%=String.format("%,d", rs.getInt("first"))%></td>
                <td class="td-right"><%=String.format("%,d", rs.getInt("second"))%></td>
                <td class="td-right"><%=String.format("%,d", rs.getInt("third"))%></td>
                <td class="td-right"><%=String.format("%,d", rs.getInt("fourth"))%></td>
                <td class="td-right"><%=String.format("%,d", rs.getInt("total"))%></td>
                <td><%=rs.getString("founders_day")%></td>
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
