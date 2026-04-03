$(function() {
    // 검색 submit
    $('#searchForm').on('submit', function(e) {
        e.preventDefault();
        fetchQnaList(1);
    });

    // 페이징 클릭
    $('#qnaListArea').on('click', '.page-btn', function(e) {
        e.preventDefault();
        var page = $(this).data('page');
        fetchQnaList(page);
    });

    // AJAX QnA 목록 조회 (table, paging 교체)
    function fetchQnaList(page) {
        var keyword = $('#searchKeyword').val();
        $.ajax({
            url: '/admin/qna',
            type: 'get',
            data: {
                keyword: keyword,
                page: page || 1,
                perPage: 10
            },
            dataType: 'html',
            success: function(res) {
                // JSP에서 테이블/페이징만 반환하게 (forward/partialView)
                $('#qnaListArea').html($(res).find('#qnaListArea').html());
            }
        });
    }
});