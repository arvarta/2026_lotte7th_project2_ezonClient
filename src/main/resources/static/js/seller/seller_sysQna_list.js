$(function(){
    $('.sysqna-toggle-detail').on('click', function(){
        var $item = $(this).closest('.sysqna-item');
        $item.toggleClass('open');
        $item.find('.sysqna-detail').slideToggle(170);
    });
});