document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll('.faq-item').forEach(function (item) {
        const questionRow = item.querySelector('.faq-question-row');
        if (questionRow) {
            questionRow.addEventListener('click', function (e) {
                if (item.classList.contains('open')) {
                    item.classList.remove('open');
                } else {
                    document.querySelectorAll('.faq-item.open').forEach(opened => opened.classList.remove('open'));
                    item.classList.add('open');
                }
            });
        }
    });
});
