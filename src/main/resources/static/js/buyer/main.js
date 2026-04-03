// [1] 메인 배너 데이터 60개 (타이틀/설명/이미지/링크 포함)
const bannerData = [
	// 1~10: 롯데온 주요 기획전
	{
		href: "#", thumb: "/img/banner/1.webp",
		title: "롯데홈쇼핑<br>상반기 어워즈",
		desc: "사랑받은 방송 인기템 UP TO 15%"
	},
	{
		href: "#", thumb: "/img/banner/2.webp",
		title: "L.POINT 충전결제<br>첫결제 3천P 추가 적립",
		desc: "무제한 2% 적립 & 소득공제 30% 효과까지"
	},
	{
		href: "#", thumb: "/img/banner/3.webp",
		title: "롯데멤버스 카드<br>혜택받고 쏠쏠하게",
		desc: "최대 10만원 캐시백 + 3.5만원 할인쿠폰"
	},
	{
		href: "#", thumb: "/img/banner/4.jpg",
		title: "6월 월간특가<br>쿠폰 받고 알뜰하게!",
		desc: "최대 3만 쿠폰 증정, 득템 찬스"
	},
	{
		href: "#", thumb: "/img/banner/5.jpg",
		title: "여름가전<br>무더위 대비 특별가",
		desc: "에어컨/선풍기 최대 40% 세일"
	},
	{
		href: "#", thumb: "/img/banner/6.webp",
		title: "패션 트렌드위크<br>신상 BEST 모음",
		desc: "2025 S/S 최신룩 단독할인"
	},
	{
		href: "#", thumb: "/img/banner/7.webp",
		title: "키즈 토이랜드<br>장난감 특가",
		desc: "완구/교구 최대 50% 할인"
	},
	{
		href: "#", thumb: "/img/banner/8.jpg",
		title: "스포츠 인기템<br>여름준비 완벽하게",
		desc: "캠핑/야외/레저 ~30% 할인"
	},
	{
		href: "#", thumb: "/img/banner/9.webp",
		title: "여름식품 페스티벌<br>시원한 할인찬스",
		desc: "과일/수박/음료 ~40% 할인"
	},
	{
		href: "#", thumb: "/img/banner/10.webp",
		title: "프리미엄 뷰티<br>럭셔리 세일",
		desc: "화장품/향수 최대 60% 할인"
	},
	// 11~20: 여름 패션/뷰티/레저/가전/푸드
	{
		href: "#", thumb: "/img/banner/11.webp",
		title: "쿨링 데님 컬렉션",
		desc: "시원하고 멋스러운 썸머 데님"
	},
	{
		href: "#", thumb: "/img/banner/12.webp",
		title: "내추럴 린넨 셔츠<br>여름 필수템",
		desc: "쾌적함과 스타일 모두 잡기"
	},
	{
		href: "#", thumb: "/img/banner/13.webp",
		title: "2025 남성 향수 컬렉션",
		desc: "특별한 향기로 하루를 시작하세요"
	},
	{
		href: "#", thumb: "/img/banner/14.jpg",
		title: "여성 핑크 스커트룩",
		desc: "여름의 설렘, 산뜻한 데일리룩"
	},
	{
		href: "#", thumb: "/img/banner/15.jpg",
		title: "캘빈클라인 썸머 언더웨어",
		desc: "스타일과 편안함을 동시에"
	},
	{
		href: "#", thumb: "/img/banner/16.webp",
		title: "여름 젤리슈즈 컬렉션",
		desc: "시원한 컬러 & 트렌디 디자인"
	},
	{
		href: "#", thumb: "/img/banner/17.webp",
		title: "레인웨어 기획전",
		desc: "장마철 대비, 스타일과 기능 모두!"
	},
	{
		href: "#", thumb: "/img/banner/18.webp",
		title: "토스페이 1.5% 적립",
		desc: "최대 10만원 적립, 단독 프로모션"
	},
	{
		href: "#", thumb: "/img/banner/19.jpg",
		title: "여성 쿨 브라렛",
		desc: "가볍고 시원한 데일리 이너웨어"
	},
	{
		href: "#", thumb: "/img/banner/20.jpg",
		title: "화이트 원피스 룩",
		desc: "깔끔하고 청순한 여름 무드 연출"
	},
	// 21~30: 키즈/홈/바캉스/잡화/세일
	{
		href: "#", thumb: "/img/banner/21.jpg",
		title: "커피 타임 셔츠",
		desc: "감각적인 스트라이프, 여유로운 일상"
	},
	{
		href: "#", thumb: "/img/banner/22.webp",
		title: "L.POINT 더블 적립",
		desc: "단 10일! 포인트 두배 찬스"
	},
	{
		href: "#", thumb: "/img/banner/23.webp",
		title: "키즈 래쉬가드&비치웨어",
		desc: "시원한 여름, 우리 아이 바다 스타일"
	},
	{
		href: "#", thumb: "/img/banner/24.webp",
		title: "라네즈 크림스킨 남성케어",
		desc: "수분 충전! 촉촉한 데일리 케어"
	},
	{
		href: "#", thumb: "/img/banner/25.webp",
		title: "여름 커플 티&룩",
		desc: "함께 입는 즐거움, 시원한 커플룩"
	},
	{
		href: "#", thumb: "/img/banner/26.webp",
		title: "린넨 셔츠 남성 세트",
		desc: "여름에도 스타일은 그대로!"
	},
	{
		href: "#", thumb: "/img/banner/27.webp",
		title: "센텔리안24 마데카 크림",
		desc: "피부장벽 강화, 데일리 진정보습"
	},
	{
		href: "#", thumb: "/img/banner/28.webp",
		title: "레드 셔츠 데일리 무드",
		desc: "강렬한 레드로 분위기 UP!"
	},
	{
		href: "#", thumb: "/img/banner/29.webp",
		title: "화이트 크롭 자켓",
		desc: "도시적인 감각, 고급스러운 올화이트룩"
	},
	{
		href: "#", thumb: "/img/banner/30.webp",
		title: "썸머 러닝룩",
		desc: "도심에서 즐기는 액티브 썸머 스타일"
	},
	// 31~40: 워터파크/가전/야외/피서/키즈
	{
		href: "#", thumb: "/img/banner/31.webp",
		title: "워터파크 바캉스 특가",
		desc: "더위도 사라지는 시원한 여름 추억!"
	},
	{
		href: "#", thumb: "/img/banner/32.webp",
		title: "온누리·온통 혜택 가득",
		desc: "특별한 할인! 든든한 쇼핑 혜택"
	},
	{
		href: "#", thumb: "/img/banner/33.webp",
		title: "썸머 빈티지 원피스",
		desc: "여름 감성 가득 빈티지 데일리룩"
	},
	{
		href: "#", thumb: "/img/banner/34.webp",
		title: "야외용 무선 선풍기",
		desc: "언제 어디서나 시원하게! 캠핑·피크닉 필수"
	},
	{
		href: "#", thumb: "/img/banner/35.webp",
		title: "썸머 스윔웨어",
		desc: "태양 아래 빛나는 여름 스윔룩"
	},
	{
		href: "#", thumb: "/img/banner/36.webp",
		title: "탬버린즈 퍼퓸 출시",
		desc: "도시적 감성, 나만의 향기"
	},
	{
		href: "#", thumb: "/img/banner/37.webp",
		title: "키엘 NEW 클레이 마스크",
		desc: "모공 청정, 촉촉함은 그대로!"
	},
	{
		href: "#", thumb: "/img/banner/38.webp",
		title: "여름 시즌 스타일링",
		desc: "스트라이프 & 화이트, 썸머 클래식"
	},
	{
		href: "#", thumb: "/img/banner/39.webp",
		title: "오트몬드 프로틴 드링크",
		desc: "ZERO SUGAR, 건강한 단백질 보충"
	},
	{
		href: "#", thumb: "/img/banner/40.webp",
		title: "블루 니트 스타일",
		desc: "세련된 남성, 올여름 프리미엄 스타일"
	},
	// 41~50: 키즈/자외선/백/캡/베이비/욕실/아벤느/메이크업/식품/립틴트
	{
		href: "#", thumb: "/img/banner/41.webp",
		title: "여름 바다 키즈 래쉬가드",
		desc: "우리 아이 시원한 바캉스룩"
	},
	{
		href: "#", thumb: "/img/banner/42.webp",
		title: "여름 자외선 차단 케어",
		desc: "워터프루프 썬크림, 완벽 방어"
	},
	{
		href: "#", thumb: "/img/banner/43.webp",
		title: "서머 데일리 백&캡",
		desc: "썸머룩 완성, 잇 아이템 추천!"
	},
	{
		href: "#", thumb: "/img/banner/44.webp",
		title: "베이비 여름 상하복",
		desc: "귀여움과 시원함, 우리 아이 필수템"
	},
	{
		href: "#", thumb: "/img/banner/45.webp",
		title: "여름 욕실 상쾌함",
		desc: "치약·가글·칫솔 풀세트로 위생관리"
	},
	{
		href: "#", thumb: "/img/banner/46.webp",
		title: "아벤느 하이드란스",
		desc: "민감한 피부, 촉촉하게 케어하세요"
	},
	{
		href: "#", thumb: "/img/banner/47.webp",
		title: "질스튜어트 썸머 메이크업",
		desc: "UV 프루프, 반짝이는 여름 메이크업"
	},
	{
		href: "#", thumb: "/img/banner/48.webp",
		title: "롯데ON 썸머 어워즈 식품",
		desc: "여름 간식&식품도 롯데ON이 최고!"
	},
	{
		href: "#", thumb: "/img/banner/49.webp",
		title: "BBIA 썸머 립틴트",
		desc: "가볍고 맑게! 여름 메이크업 필수 립"
	},
	{
		href: "#", thumb: "/img/banner/50.webp",
		title: "산타마리아노벨라 향수",
		desc: "이탈리아 명품 향수, 우아한 여름 향기"
	},
	// 51~60: AI/파리지앵/블라우스/뽀로로/구강/견과/NY/복숭아/스파게티/피규어굿즈
	{
		href: "#", thumb: "/img/banner/51.webp",
		title: "U+ AI 스마트홈 센서",
		desc: "우리집을 더 똑똑하게, 안전하게"
	},
	{
		href: "#", thumb: "/img/banner/52.webp",
		title: "여름 파리지앵 스트라이프",
		desc: "클래식&캐주얼, 감성 휴양지룩"
	},
	{
		href: "#", thumb: "/img/banner/53.webp",
		title: "오간자 퍼프 블라우스",
		desc: "우아함과 세련미, 여름 여성 데일리룩"
	},
	{
		href: "#", thumb: "/img/banner/54.webp",
		title: "뽀로로 키즈 음료 모음",
		desc: "아이들이 좋아하는 건강 음료"
	},
	{
		href: "#", thumb: "/img/banner/55.webp",
		title: "스틱형 구강청결제",
		desc: "휴대 간편, 상쾌함은 그대로"
	},
	{
		href: "#", thumb: "/img/banner/56.webp",
		title: "알토리 밤 견과 간식",
		desc: "고소한 맛, 건강한 에너지 충전!"
	},
	{
		href: "#", thumb: "/img/banner/57.webp",
		title: "NY 감성 썸머룩",
		desc: "트렌디한 여름, 뉴욕 무드 완성"
	},
	{
		href: "#", thumb: "/img/banner/58.webp",
		title: "롯데마트 제타 복숭아",
		desc: "신선함이 살아있는 달콤한 여름 과일"
	},
	{
		href: "#", thumb: "/img/banner/59.webp",
		title: "2분 러스파게티<br>볼로네이즈",
		desc: "전자레인지 2분 완성! 이탈리안 홈파티"
	},
	{
		href: "#", thumb: "/img/banner/60.webp",
		title: "바캉스 피규어 굿즈",
		desc: "귀여운 여름 휴가 인테리어 포인트"
	}
];

// [1] 메인 배너 데이터 60개 (생략/이미지 동일)
// ... bannerData 정의 (생략)

window.addEventListener('DOMContentLoaded', function() {
	// 배너 렌더링
	const wrapper = document.getElementById('banner-swiper-wrapper');
	if (wrapper) {
		wrapper.innerHTML = '';
		bannerData.forEach(item => {
			const slide = document.createElement('div');
			slide.className = 'swiper-slide';
			slide.innerHTML = `
        <div class="banner-card">
          <a href="${item.href}">
            <div class="banner-card__thumb">
              <img src="${item.thumb}" alt="">
              <div class="banner-card__text-group">
                <div class="banner-card__title">${item.title}</div>
                <div class="banner-card__desc">${item.desc}</div>
              </div>
            </div>
          </a>
        </div>
      `;
			wrapper.appendChild(slide);
		});
	}

	// Swiper 초기화
	window.bannerSwiper = new Swiper('.banner-slide', {
		slidesPerView: 3,
		slidesPerGroup: 3,
		spaceBetween: 28,
		loop: false,
		autoplay: { delay: 3500, disableOnInteraction: false },
		pagination: {
			el: '.swiper-pagination',
			type: 'fraction',
			formatFractionCurrent: n => String(n).padStart(2, '0'),
			formatFractionTotal: n => String(n).padStart(2, '0'),
			renderFraction: (currentClass, totalClass) =>
				`<span class="${currentClass}"></span> | <span class="${totalClass}"></span>`
		},
		navigation: {
			nextEl: '.swiper-button-next',
			prevEl: '.swiper-button-prev'
		},
		speed: 650,
		breakpoints: {
			0: { slidesPerView: 1, slidesPerGroup: 1 },
			768: { slidesPerView: 2, slidesPerGroup: 2 },
			1024: { slidesPerView: 3, slidesPerGroup: 3 }
		}
	});

	// 화살표 SVG 아이콘 (경로 맞추기)
	document.querySelector('.swiper-button-prev').innerHTML =
		``;
	document.querySelector('.swiper-button-next').innerHTML =
		``;

	// 자동재생 on/off 토글
	const autoplayToggle = document.getElementById('banner-autoplay-toggle');
	let isPlaying = true;
	function updateAutoplayBtn() {
		autoplayToggle.innerHTML = isPlaying
			? `<img src="/img/banner/stop.svg" alt="멈춤">`
			: `<img src="/img/banner/play.svg" alt="재생">`;
	}
	updateAutoplayBtn();
	autoplayToggle.addEventListener('click', function() {
		if (isPlaying) {
			window.bannerSwiper.autoplay.stop();
		} else {
			window.bannerSwiper.autoplay.start();
		}
		isPlaying = !isPlaying;
		updateAutoplayBtn();
	});
});
