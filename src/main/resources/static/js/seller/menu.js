document.addEventListener("DOMContentLoaded", function () {

  const lnbItems = document.querySelectorAll('.lnb_custom > li > button');
  Promise.all([
    fetch(orderUrl + `/sellers/${userId}`).then(res => res.json()),
    fetch(settlementUrl + `/seller/${userId}/total`).then(res => res.json()),
    fetch(oneToOnesUrl + `/search/seller?sellerId=${userId}`).then(res => res.json())
  ])
  .then(([orderData, settlementData, oneToOneData]) => {
    const orderCount = orderData.statusCount || {};
    const settlementAmount = settlementData.settlement?.settlementAvailableAmount || 0;
    const oneToOneCount = Array.isArray(oneToOneData) ? oneToOneData.length : 0;

    const cardValues = document.querySelectorAll(".seller-card__value");
    cardValues[0].textContent = orderCount.paidCount + "건" || 0;
    cardValues[1].textContent = orderCount.readyCount + "건" || 0;
    cardValues[2].textContent = orderCount.completeCount + "건" || 0;
    cardValues[3].textContent = settlementAmount.toLocaleString() + "원";
    cardValues[4].textContent = oneToOneCount + "건";
  })
  lnbItems.forEach((button) => {
    button.addEventListener('click', () => {
      const li = button.parentElement;
      const isOpen = li.classList.contains('on');

      document.querySelectorAll('.lnb_custom > li').forEach((item) =>
        item.classList.remove('on')
      );

      if (!isOpen) li.classList.add('on');
    });
  });
  
});