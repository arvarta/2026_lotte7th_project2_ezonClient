<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원가입 (2/2) - 약관 동의</title>
<style>
  body { font-family: -apple-system, BlinkMacSystemFont, "Apple SD Gothic Neo", Pretendard, Roboto, "Noto Sans KR", "Segoe UI", "Malgun Gothic", sans-serif; display: flex; justify-content: center; align-items: center; min-height: 100vh; background-color: #f7f7f7; margin: 0; padding: 0 1rem; }
  .container { background: white; padding: 2.5rem; border-radius: 8px; width: 600px; max-width: 100%; box-shadow: 0 8px 16px rgba(0,0,0,0.1); overflow-y: auto; max-height: 90vh; }
  h1 { text-align: center; font-size: 2rem; font-weight: 700; margin-bottom: 2rem; color: #222; }
  .terms-box { border: 1px solid #ddd; padding: 1.5rem; height: 250px; overflow-y: scroll; margin-bottom: 1.5rem; background-color: #fafafa; font-size: 0.95rem; line-height: 1.5; color: #333; white-space: pre-line; }
  .agree-group { margin-bottom: 1.8rem; }
  .agree-group label { font-weight: 600; display: inline-flex; align-items: center; gap: 0.6rem; cursor: pointer; user-select: none; font-size: 1.1rem; color: #111; }
  #agreeAllLabel { font-size: 1.25rem; font-weight: 700; color: #d32f2f; }
  button { width: 100%; height: 56px; background-color: #d32f2f; color: white; border: none; border-radius: 6px; cursor: pointer; font-size: 1.2rem; font-weight: 700; transition: background-color 0.3s ease; }
  button:hover { background-color: #b71c1c; }
</style>
</head>
<body>
  <div class="container">
    <h1>회원가입 약관 동의</h1>
    <form action="/api/auth/signup/step2" method="post" onsubmit="return validateForm()">
      <div class="agree-group">
        <label id="agreeAllLabel"><input type="checkbox" id="agreeAll"> 모든 약관에 동의합니다.</label>
      </div>
      <hr style="margin-bottom: 1.8rem;">
      <div class="agree-group">
        <label><input type="checkbox" name="agreeAge" class="agree-item" required>(필수) 만 14세 이상임에 동의합니다.</label>
        <div class="terms-box" tabindex="0" aria-label="만 14세 이상 동의 약관 내용">
<!--         다 노가다 해서 내가 친거임 ㅡㅡ -->
만 14세 이상임을 확인하며, 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 및 「아동복지법」에 의거하여 본 서비스를 이용하고 회원가입을 진행합니다.
본인은 만 14세 이상임을 사실대로 확인하며, 만 14세 미만임을 고의로 숨기거나 허위로 가입하는 경우 회사는 해당 계정을 즉시 정지하거나 삭제할 수 있으며, 관련 법률에 따라 법적 책임을 질 수 있음을 인지합니다.

회사는 개인정보 보호 및 아동의 권익 보호를 위해 만 14세 미만 아동에 대한 별도의 보호 조치를 시행하고 있으며, 필요 시 주민등록번호, 휴대폰 본인인증, 아이핀(i-PIN) 등 다양한 본인 확인 절차를 요청할 수 있습니다.
본 확인 절차를 거부하거나 부정확한 정보를 제공하는 경우 회원가입이 제한될 수 있습니다.

만 14세 이상임을 증명하는 것은 회원으로서의 기본 요건이며, 본 약관은 이를 법적으로 확인하는 최소한의 절차임을 동의합니다.
        </div>
      </div>
      <div class="agree-group">
        <label><input type="checkbox" name="agreeTerms" class="agree-item" required>(필수) 서비스 이용약관에 동의합니다.</label>
        <div class="terms-box" tabindex="0" aria-label="서비스 이용약관 내용">
제1조 (목적)
이 약관은 회사(이하 “회사”라 함)가 제공하는 인터넷 관련 서비스(이하 “서비스”라 함)의 이용과 관련하여 회사와 회원 간 권리, 의무 및 책임사항, 이용 조건 및 절차 등 기본적인 사항을 규정함을 목적으로 합니다.

제2조 (약관의 효력 및 변경)
1. 이 약관은 서비스 화면에 게시하거나 기타의 방법으로 회원에게 공지함으로써 효력을 발생합니다.
2. 회사는 관련 법령을 위배하지 않는 범위 내에서 이 약관을 변경할 수 있으며, 변경 시에는 적용일자 및 변경사유를 명시하여 공지합니다.
3. 회원은 변경된 약관에 대해 동의하지 않을 경우 서비스 이용을 중단하고 회원 탈퇴를 할 수 있습니다.

제3조 (서비스 이용 계약)
1. 서비스 이용 계약은 회원의 가입 신청과 회사의 승낙으로 성립합니다.
2. 회사는 회원 가입 신청 시 필요한 정보를 정확히 기재하도록 요구할 수 있으며, 허위 사실이 발견될 경우 회원 자격을 제한하거나 계약을 해지할 수 있습니다.

제4조 (서비스 이용)
1. 회원은 회사가 제공하는 서비스를 약관과 정책에 따라 성실하게 이용해야 합니다.
2. 회사는 서비스 제공을 위해 시스템 점검, 보수, 장애 처리 등의 이유로 서비스 이용을 일시 중지할 수 있으며, 사전에 공지합니다.

제5조 (회원의 의무)
1. 회원은 회원정보를 정확히 기재하고, 이를 최신 상태로 유지해야 합니다.
2. 회원은 서비스 이용 시 타인의 권리를 침해하거나 불법적인 행위를 해서는 안 됩니다.
3. 회원은 계정 및 비밀번호 관리에 책임이 있으며, 제3자에게 양도 또는 대여할 수 없습니다.

제6조 (회사의 의무)
1. 회사는 안정적인 서비스 제공을 위해 최선을 다합니다.
2. 회사는 회원의 개인정보 보호를 위해 노력하며, 관련 법령에 따라 개인정보를 처리합니다.

제7조 (손해배상)
회원이 본 약관 또는 관련 법령을 위반하여 회사에 손해를 끼친 경우, 회사는 해당 회원에게 손해배상을 청구할 수 있습니다.

제8조 (면책조항)
1. 회사는 천재지변, 불가항력적 사유로 인한 서비스 중단에 대해 책임을 지지 않습니다.
2. 회원의 귀책사유로 인한 서비스 이용 장애에 대해서도 회사는 책임지지 않습니다.

제9조 (준거법 및 관할법원)
이 약관에 관한 분쟁은 대한민국 법을 준거법으로 하며, 분쟁 발생 시 회사 본사 소재지를 관할하는 법원을 1심 법원으로 합니다.
        </div>
      </div>
      <div class="agree-group">
        <label><input type="checkbox" name="agreePrivacy" class="agree-item" required>(필수) 개인정보 수집 및 이용에 동의합니다.</label>
        <div class="terms-box" tabindex="0" aria-label="개인정보 수집 및 이용 약관 내용">
회사는 회원의 개인정보를 매우 중요하게 생각하며, 개인정보 보호법 및 관련 법령에 따라 다음과 같이 개인정보를 수집하고 이용합니다.

1. 수집하는 개인정보 항목
- 필수: 이름, 이메일, 비밀번호, 전화번호, 주소, 결제정보, IP주소 등 서비스 제공에 필요한 정보
- 선택: 마케팅 정보 수신 동의에 따른 이메일, SMS 연락처 등

2. 개인정보의 수집 및 이용 목적
- 회원 식별 및 본인 확인
- 서비스 제공 및 회원 관리
- 결제 처리 및 주문 내역 관리
- 고객 상담 및 불만 처리
- 마케팅 및 프로모션 정보 제공 (선택 동의 시)

3. 개인정보 보유 및 이용 기간
- 회원 탈퇴 시까지 보유하며, 관련 법령에 따라 일정 기간 보존 후 안전하게 파기합니다.

4. 개인정보 제3자 제공
- 회사는 회원의 동의 없이 개인정보를 제3자에게 제공하지 않습니다. 단, 법령에 따라 요구되는 경우는 예외입니다.

5. 개인정보의 안전성 확보 조치
- 개인정보의 분실, 도난, 유출 방지를 위해 관리적, 기술적 보호 조치를 시행합니다.

6. 회원의 권리
- 회원은 언제든지 개인정보 조회, 수정, 삭제, 처리 정지 등을 요청할 수 있습니다.

7. 동의 철회 및 회원 탈퇴
- 회원은 개인정보 수집 및 이용 동의를 철회할 수 있으며, 이 경우 서비스 이용에 제한이 있을 수 있습니다.

자세한 내용은 회사의 개인정보처리방침을 참조하시기 바랍니다.
        </div>
      </div>
      <div class="agree-group">
        <label><input type="checkbox" name="agreeMarketing" class="agree-item">(선택) 마케팅 정보 수신에 동의합니다.</label>
        <div class="terms-box" tabindex="0" aria-label="마케팅 정보 수신 동의 내용">
회사는 이메일, SMS, 모바일 푸시 알림 등을 통해 신규 서비스, 이벤트, 할인 혜택 및 맞춤형 광고 정보를 제공할 수 있습니다.
회원은 언제든지 마케팅 수신 동의를 철회할 수 있으며, 철회 시에는 즉시 마케팅 정보 수신이 중단됩니다.

마케팅 정보 수신에 동의하지 않아도 서비스 이용에는 제한이 없습니다.
        </div>
      </div>
      <button type="submit">동의하고 가입 완료</button>
    </form>
  </div>
  <script>
    document.getElementById('agreeAll').addEventListener('click', function(e) {
      document.querySelectorAll('.agree-item').forEach(function(cb) {
        cb.checked = e.target.checked;
      });
    });
    function validateForm() {
      const requiredBoxes = document.querySelectorAll('.agree-item[required]');
      for (const cb of requiredBoxes) {
        if (!cb.checked) {
          alert('모든 필수 약관에 동의하셔야 가입이 완료됩니다.');
          cb.focus();
          return false;
        }
      }
      return true;
    }
  </script>
</body>
</html>
