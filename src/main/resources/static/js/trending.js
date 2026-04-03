// 30개 예시
const trendingKeywords = [
	{ keyword: "롯데자이언츠전준우", url: "#", flag: "", move: "" },
	{ keyword: "롯데자이언츠누리", url: "#", flag: "up", move: 1 },
	{ keyword: "삼다수", url: "#", flag: "up", move: 1 },
	{ keyword: "백화점여성여름원피스", url: "#", flag: "down", move: 2 },
	{ keyword: "누리", url: "#", flag: "up", move: 2 },
	{ keyword: "롯데자이언츠짝짝이", url: "#", flag: "up", move: 1 },
	{ keyword: "여성블라우스", url: "#", flag: "down", move: 2 },
	{ keyword: "롯데자이언츠", url: "#", flag: "down", move: 2 },
	{ keyword: "알루텍", url: "#", flag: "up", move: 1 },
	{ keyword: "스누우피크", url: "#", flag: "new", move: "" },
	{ keyword: "스케쳐스여성운동화", url: "#", flag: "new", move: "" },
	{ keyword: "끌레도르", url: "#", flag: "new", move: "" },
	{ keyword: "롱샴르플리아쥬", url: "#", flag: "up", move: 17 },
	{ keyword: "크록스키즈", url: "#", flag: "down", move: 3 },
	{ keyword: "스테비아방울토마토", url: "#", flag: "up", move: 5 },
	{ keyword: "플라스틱아일랜드원피스", url: "#", flag: "down", move: 3 },
	{ keyword: "나이키티셔츠", url: "#", flag: "up", move: 7 },
	{ keyword: "지오다노", url: "#", flag: "new", move: "" },
	{ keyword: "빈폴레이디스원피스", url: "#", flag: "down", move: 2 },
	{ keyword: "롯데시네마", url: "#", flag: "up", move: 2 },
	{ keyword: "케네스레이디", url: "#", flag: "new", move: "" },
	{ keyword: "아레나여성수영복", url: "#", flag: "new", move: "" },
	{ keyword: "라코스테여성티셔츠", url: "#", flag: "up", move: 2 },
	{ keyword: "아디다스운동화", url: "#", flag: "up", move: 65 },
	{ keyword: "롯데자이언츠유니폼", url: "#", flag: "down", move: 2 },
	{ keyword: "삼다수2L", url: "#", flag: "up", move: 16 },
	{ keyword: "크로스백", url: "#", flag: "new", move: "" },
	{ keyword: "빈폴레이디스", url: "#", flag: "new", move: "" },
	{ keyword: "샌들", url: "#", flag: "new", move: "" },
	{ keyword: "숄더백", url: "#", flag: "new", move: "" }
];

let trendIdx = 0; // 전역에 선언

function renderSingleTrend() {
	const $list = document.getElementById('trend-list');
	const item = trendingKeywords[trendIdx];
	let moveHtml = '';
	if (item.flag === 'up' || item.flag === 'down') {
		moveHtml = `<span class="trend-move">${item.move}<span class="trend-flag ${item.flag}"></span></span>`;
	} else if (item.flag === 'new') {
		moveHtml = `<span class="trend-flag new">NEW</span>`;
	}
	$list.innerHTML = `
		<div class="trend-item">
		  <span class="trend-rank">${trendIdx + 1}</span>
		  <a href="/buyer/products?keyword=${encodeURIComponent(item.keyword)}" 
		     class="trend-keyword" 
		     onclick="event.preventDefault(); window.location.href='/buyer/products?keyword=${encodeURIComponent(item.keyword)}';">
		     ${item.keyword}
		  </a>
		  ${moveHtml}
		</div>
	`;
	trendIdx = (trendIdx + 1) % trendingKeywords.length;
}

// 전체 모달 렌더
function renderTrendingModal() {
	const colCount = 3, perCol = 10;
	let htmlCols = '';
	for (let c = 0; c < colCount; c++) {
		let htmlCol = `<div class="trend-col"><div class="trend-col-title">${c * 10 + 1}~${c * 10 + 10}위</div><ul>`;
		for (let i = 0; i < perCol; i++) {
			const idx = c * perCol + i;
			if (idx >= trendingKeywords.length) break;
			const item = trendingKeywords[idx];
			let moveHtml = '';
			if (item.flag === 'up' || item.flag === 'down') {
				moveHtml = `<span class="trend-move">${item.move}<span class="trend-flag ${item.flag}"></span></span>`;
			} else if (item.flag === 'new') {
				moveHtml = `<span class="trend-flag new">NEW</span>`;
			}
			// ⬇️ 핵심: a태그로 감싸고 onclick 추가
			htmlCol += `
        <li>
          <span class="trend-rank">${idx + 1}</span>
          <a href="/buyer/products?keyword=${encodeURIComponent(item.keyword)}"
             class="trend-keyword"
             onclick="event.preventDefault(); window.location.href='/buyer/products?keyword=${encodeURIComponent(item.keyword)}';"
          >${item.keyword}</a>
          ${moveHtml}
        </li>
      `;
		}
		htmlCol += `</ul></div>`;
		htmlCols += htmlCol;
	}
	document.getElementById('modalTrendingBody').innerHTML = htmlCols;
	// 하단 날짜 (현재 시각)
	const now = new Date();
	const fmt = now.getFullYear() + '-' +
		('0' + (now.getMonth() + 1)).slice(-2) + '-' +
		('0' + now.getDate()).slice(-2) + ' ' +
		('0' + now.getHours()).slice(-2) + ':' +
		('0' + now.getMinutes()).slice(-2);
	document.getElementById('modalTrendingFooter').innerHTML = fmt;
}

document.addEventListener('DOMContentLoaded', () => {
	renderSingleTrend();
	setInterval(renderSingleTrend, 2000);
	document.getElementById('openTrendingModal').onclick = function() {
		renderTrendingModal();
		document.getElementById('trendingModal').style.display = 'block';
	};
	document.getElementById('closeTrendingModal').onclick = function() {
		document.getElementById('trendingModal').style.display = 'none';
	};
	document.getElementById('trendingModal').addEventListener('click', function(e) {
		if (e.target === this) this.style.display = 'none';
	});
});
