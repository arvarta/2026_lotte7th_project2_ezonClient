$(function(){
    // 날짜 입력: yyyy.mm.dd → yyyy-mm-dd 변환해서 전송
    $("#qna-search-form").on("submit", function(){
        function toYMD(str) {
            if (!str) return "";
            let arr = str.replace(/ /g,'').split('.');
            if (arr.length === 3) {
                let yyyy = arr[0];
                let mm = arr[1].padStart(2, '0');
                let dd = arr[2].padStart(2, '0');
                return `${yyyy}-${mm}-${dd}`;
            }
            return str;
        }
        let $start = $("#startDateInput");
        let $end = $("#endDateInput");
        $start.val(toYMD($start.val()));
        $end.val(toYMD($end.val()));
    });

    // 날짜에 숫자/점만 입력되게
    $("input[type=text][name=startDate],input[type=text][name=endDate]").on('input', function(){
        this.value = this.value.replace(/[^0-9.]/g, '');
    });

    // 오늘/7일/30일 버튼 클릭 시: active 토글, 값 자동 세팅
    $(".qna-date-btns .qna-btn").on("click", function(){
        // 1. 버튼 스타일 토글
        $(".qna-date-btns .qna-btn").removeClass("qna-btn-red active").addClass("qna-btn-red-outline");
        $(this).addClass("qna-btn-red active").removeClass("qna-btn-red-outline");

        // 2. 기간값 세팅
        let text = $(this).text().trim();
        let today = new Date();
        let toDot = d => `${d.getFullYear()}.${d.getMonth()+1}.${d.getDate()}`;
        if(text === "오늘"){
            $("#startDateInput, #endDateInput").val(toDot(today));
            $("input[name=period]").val("today");
        }else if(text === "지난 7일"){
            let d2 = new Date(today);
            d2.setDate(d2.getDate()-6);
            $("#startDateInput").val(toDot(d2));
            $("#endDateInput").val(toDot(today));
            $("input[name=period]").val("7days");
        }else if(text === "지난 30일"){
            let d2 = new Date(today);
            d2.setDate(d2.getDate()-29);
            $("#startDateInput").val(toDot(d2));
            $("#endDateInput").val(toDot(today));
            $("input[name=period]").val("30days");
        }else{
            // 혹시 다른 버튼이면 전체로 처리
            $("#startDateInput, #endDateInput").val("");
            $("input[name=period]").val("");
        }
    });

    // 입력창에 수동입력 시 버튼 active 해제(선택)
    $("#startDateInput, #endDateInput").on('input', function(){
        $(".qna-date-btns .qna-btn").removeClass("qna-btn-red active").addClass("qna-btn-red-outline");
        $("input[name=period]").val("");
    });
});
