Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299CF606A6B7
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KYcbXiBW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbBgl4kJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yLVDamJvQ0ndWDQeEF4Eu8h/5+uCptuO9V1Qi7tRwwc=; b=KYcbXiBWYp9cVmzuBpktV587V4
	Tl1qb9eZ9ZJRPzHEu5wWf0i616o1aa7oByMZaaeqAy8WJPs7WGKE3rIbnUCsOfG8xU0at2WqDsa3W
	MWvfA2f/ZT7IjIDp/9mw0aoy5VsqdxsR55HPIZ4BInlV+iIoya0XvAHfF678rKYi0fw8WuAp8JKqq
	LwULrMC9oAXZ/KdA0ig2BLX0mVi6AwRV1PI5TeJVoDpA9bfIlVJWTv3DrEdLOa+e7oL7BAFvxPAW4
	o7fkWhUPGmwugb6xOk8HScfPNGKMdQU6pSOVko7Q5Pe5WoN91dKtzBE/PgmMIk2qJZSltBBMOhZEq
	UABikxGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8G-0000000Ay51-3pFP;
	Wed, 02 Dec 2026 10:00:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8E-0000000Ay1c-28Hq
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:11 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLUG3193177
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=; b=i5BQUtC3bqlHPcMR
	nj9HwO1Y55AyXhZcotXdAgGDwyOpYkvkSksxZIn/eS0M+cXQE+k74n3iq0feAiOM
	hFa50VVBh4LQPzetqzLi2KVVvxk5ZR7bRdsxGpMSlEGVQMjXej1UnQsqtTnsMTEq
	odYHY6T/AvvOtSgR23NfclwufIzGrbaAmI2vSGr5CbxcnoHixQC/s8xPSgaRcF3S
	NyiyPG/Ke6HS+zgVm2ydmwdwJQISSsXL1XUzDL4VNt5wnpbfFYzAXhZ7gy5Og+uh
	RoxMztT/LkJYU0fiRV5l5RHGzq6W69oGBDqgkFF46VJGLYlLexYpxC7AMQ74tPHt
	+b7Uvg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m930ku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:00:09 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92109408212so55064806d6.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205609; x=1796810409; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=QbBgl4kJoe6jFO7XUfxRXXwo+q1NT1jKsdazvTLrqMjQDqH76QJ4K3eVbNQthN365j
         xnz+Dd2Zt8aOKwtjuAjEHJs8fvtxcgY4xSAhXiRgW4RXvIZ4xCVdJc54Z4dJKBi26j1N
         iEoEYL9yXSdL1B1eY0qKt1KiDi51O74Y8TPSD94NPiJhFx8F5K9fWjdpIW+dYFNCd1ff
         dS3V9KTis97tPcrChVff5lOazMBuBbXkCG8QnFbtjqgLmrTFPU6zp+zJjkMe30GdYfQX
         JVJFy6WiYfbBhGvk4vluLpcRPlOAqwQJ19aTa4Im24ifvP4yUHZh391q+dzfEeZrB+i2
         vR6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=KSg0QclUJjB6R74V0BRMJuyCCaEUZ636U+JCae4pJVa8gQF20jd5UCdrYkTpOHDjYN
         BPeqsS5p1Y8HAssc+h31X1Bf2Hb/GhC+2r6FlZtu1+Km/kYwzcb8t/OnWxTocs21D4E4
         5OZpKAs1fp/1Q7xaaimLQc9cJjCIghTTF2Ry44nco127WD6DuT///fKjLdnanRYhQjkV
         NqOObdhRAg5w2mstHwcrGuqhVgQqpK6bYyTWhldeHCu/Q16frvtMzyoBJ9BRvIlfNl6v
         +w7izhmQ88YPhBlYuULS4hBf5n1lOlL2xu0wliLyzsfmZNyGEWBMCaliN/qyBl33iG6r
         bvng==
X-Gm-Message-State: APuU4Z8kfan13gJ8M7S2GC9rZGbBgTwsyjXngZzQEsCSofNBT9htzKCL
	w15AVwaW0Uc5xFrQXRuK5OBY8v6rT473Pmk3sVEFYHHiRyNt2wm1X2UrD2MYlYatmJ8VPf9SzWg
	F/Qopt24nBOEZIp3VaRi22PYN7rW+AVtu6IruULEztWrv8iuZnjMprLLA5zs1WKSanxHh
X-Gm-Gg: AZFdTZehu7WicLWhuXtjbCVrDMKt+WZBkkyN8yxurhyHfvdZp5gBjWrnhyaLueqR7xY
	dVS9U3FL0VLnmSWk/ZkEFXOw99ZNdcwkyiOapSM4hAVmIIxb0k7oXsc6Ceq2aOx+z9C/+C6wlkk
	aFAekRLkkfLNnIuWtFypuo7a6axZNTDAf+LO4kgSpRyUVFCyUwS5GaFiXzBVRXswTaVwsIn++a2
	QrOS8rQ95FlWyPu16dH2QPkQwPACg4sdFi861zbVBxFnxJVDUi616jIAdNzCTHG78ZVJizWvLoU
	ppyndcVWJFonADZ2PBkhYZtbG0JwVDfLXHq+HZszRHdQcpbOb7e3J8rlG+39XtSWN2X/1ic07Cz
	jL71zu2yhO5PTzCAMGkDdbqpK+XszIcWL5LDTpmWHZcVz4rq77JSAkJ5b06ouTk/m90He2kSiK3
	RuqipYMdU2YEhV4RTBjLAipm1oz1PSZlRLu2ywR8DidA==
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558906d6.44.1796205608651;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558036d6.44.1796205608090;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:07 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:33 +0800
Subject: [PATCH v8 01/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 SM8750 CSI2 PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-1-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1148;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=UtqWZfvD4Lv17tWYfe1DiiYXNAEKktUYhuyrhZqO0Xc=;
 b=YHDC3i1F37vNk12xu8UatDGhOuxECl5VVoHEZGWTtF5AIDwPhvigb8g9mU79ZxGKSVUl57fJG
 Semfbbv1YDyA33Bze4h5FxlRQDpCNBjcVmL2ZzoPB4jvbVC/w/DWDTh
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3GbFycXPk5xF
 d/JKjehzTSnHjhxwceYzAoLixqjFDliYOCMRBZRCSGV1L5r6Tytp3tHaY/+i2marQHK5N0nZqWF
 NKCQRDUI/tO4qbOED7hhxwauIWhsvBBAFV9XP53jLbonYOQqjH8fHOGBbTvyPqHKsURuY0tnKjl
 5+BTm6esAKCDEIpGDX/3PTADPzkK35tOQA6fvfyzwb6Xsclmk9Py0xiXbl8BG/PivkP6vgGzKbu
 oeQrm2tmlF4mhN6lBbI8qEDTZSbbazxpMbqRZP7QB1vcyUDSQUwowJ0CLQq6aE/xdVEAQudF74k
 Srfg1T+MLn2Nm0Qv64P3yjbLgKlKG9V6/bmMs9rcVY5ITrwCz4+WVqfuStizhr1fDptXrz7FNAE
 Tke8Mhyfewe16TKMPJVLg7wJuEghSKjdpgkGe2+1z57oJZB0FcIOIv78TOiO3U9eV5Xri1qYDMg
 zymUpN+qrjjuyiGDdZQ==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fec29 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=oK1T7mypn_F_1zYgOEoA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXzzMqtU3dXtpB
 mVRSBdRnklDMuVV6q9BpdePNgpo3avHDzTsYC6EAP10Tre1AOnzHab2CIpO9Ft+5FzKSR6A7C/v
 V+I1fy/Sjkfxlw/z/77eWuUZLTL89qw=
X-Proofpoint-ORIG-GUID: GMwNJ4SqyLIt4u9lhvDCNztzHXzwwYJC
X-Proofpoint-GUID: GMwNJ4SqyLIt4u9lhvDCNztzHXzwwYJC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020010_569835_5DF81967 
X-CRM114-Status: GOOD (  10.55  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 integrates the same CSI2 PHY IP as Kaanapali. Add
qcom,sm8750-csi2-phy falling back to qcom,kaanapali-csi2-phy.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 0dc8b7859447f378282732813aa6886bdb1ea4b5..d410b8fb9a13ca26ddb99ffd22ffe08e0288140b 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -20,6 +20,10 @@ properties:
       - enum:
           - qcom,kaanapali-csi2-phy
           - qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,sm8750-csi2-phy
+          - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
               - qcom,glymur-csi2-phy

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
