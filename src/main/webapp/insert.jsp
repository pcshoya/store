<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>매장별 매출액 등록</title>
</head>
<body>
<script src="java.js"></script>
<jsp:include page="header.jsp" />
<section>
    <h2>매장별 매출액 등록</h2>
    <form name="frm" method="post" action="in_action.jsp" onsubmit="return checkSales();">
        <table border="1">
            <tr>
                <td>매장 선택</td>
                <td>
                    <select name="store_code">
                        <option value="">매장 선택</option>
                        <option value="100">[100]코엑스점</option>
                        <option value="200">[200]판교점</option>
                        <option value="300">[300]울산점</option>
                        <option value="400">[400]일산점</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td colspan="2" class="td-center">매출액</td>
            </tr>
            <tr>
                <td>1분기 매출액</td>
                <td><input type="text" name="first"> 만원</td>
            </tr>
            <tr>
                <td>2분기 매출액</td>
                <td><input type="text" name="second"> 만원</td>
            </tr>
            <tr>
                <td>3분기 매출액</td>
                <td><input type="text" name="third"> 만원</td>
            </tr>
            <tr>
                <td>4분기 매출액</td>
                <td><input type="text" name="fourth"> 만원</td>
            </tr>
            <tr>
                <td colspan="2" class="td-center">
                    <input type="submit" value="등록">
                    <input type="button" value="다시쓰기" onclick="res();">
                </td>
            </tr>
        </table>
    </form>
</section>
<jsp:include page="footer.jsp" />
</body>
</html>
