function checkSales() {
    if(document.frm.store_code.value.length == 0) {
        alert("매장이 선택되지 않았습니다.");
        document.frm.store_code.focus();
        return false;
    }
    else if(document.frm.first.value.length == 0) {
        alert("1분기 매출액이 입력되지 않았습니다!");
        document.frm.first.focus();
        return false;
    }
    else if(document.frm.second.value.length == 0) {
        alert("2분기 매출액이 입력되지 않았습니다!");
        document.frm.second.focus();
        return false;
    }
    else if(document.frm.third.value.length == 0) {
        alert("3분기 매출액이 입력되지 않았습니다!");
        document.frm.third.focus();
        return false;
    }
    else if(document.frm.fourth.value.length == 0) {
        alert("4분기 매출액이 입력되지 않았습니다!");
        document.frm.fourth.focus();
        return false;
    }
    return true;
}

function res() {
    alert("정보를 지우고 처음부터 다시 입력 합니다!");
    document.frm.reset();
    document.frm.store_code.focus();
}
