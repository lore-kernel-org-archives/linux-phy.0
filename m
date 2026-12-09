Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE5160A2607
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cu7UnU2+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVHLukF7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XtHRdZWF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wrac1yy+zBHux+6RCk5kamg1oHRVTaGBNRM5jJUlzkA=; b=cu7UnU2+TNYus1+V6IX5G45Ccs
	LpR3jq0KZ/EuvdXchooxzAzxkIibzfQvBxHebPHAvVseqFHFBm2tdo//WXoa+vHfFVjpETpPY+4TV
	7NRQo8Dj3m2APv8a1SkATdTF2wP/lviELFSAbfDeCvgSS4gsGSxZvQylJ3rdpQSpmdeuDQt7jgkSd
	ZcgKr2egzuyZZlRgcAm1qh3ZJ5Uw8mAfUL1WvWmJkD5rfXz48AJRGd+BKZ186Ck+X5OkAw8AkcEFo
	D++IfVEH8fF1vQgWgplE0cJ5xdbedEAYoLRyiKTBEMwXVrtc4afwWxi6wYAPF6IZ5F8zpwGpSbA5W
	nGR995Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqu-0000000BpLk-3All;
	Wed, 09 Dec 2026 11:28:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqr-0000000BpFO-04xa
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:28:51 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASYbi3721563
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:28:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=; b=gVHLukF7JNpZxnsc
	iK5QwKD93pn+4B7CY0T/H8TSiYfHgFAdTY12Zx5UA05RvIovKHWaBPat2eQmZpTU
	anU1ARkEiAdVfper4XwSb3bl/EmNIG/dcrZ2bSkSMVg+tsSynJRv59VkniGnpFsn
	v9DlVCawyw1jbJoNt8g+f7VzFS7l71rY4Uxot9Zusljvw9f7rrVDQ+FHBON/weKa
	AJiMpvT7ZsqaSPejMaB2Sg/r5lV5KhT6hrw84VqxU/vXJwElVvZabmHHo7XjgvRI
	E4fQgB408oaZ7nXBTGFRmUiLukiZMBEIBER0LkumjwF719Aebu41i5QQuTEXfNmH
	RpPgKA==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf234xk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:28:45 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cc89e86e9eso1017023b6e.3
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815725; x=1797420525; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=;
        b=XtHRdZWFziduCmf6cDoKDO4PT7QUgepl1DGQGuEBUKx01xmNg4h9QVuLItF9mRcI5O
         3pVTY0v2uQdTdRieYdR+yTWtCdtrsptMWS/OT9SjaZCU9rYlhgbvkoziJFIWOz6+7K8g
         s6jHq5OBX00l/76JpbOPCrGcweRV4Kprx50iDLfg+nqSxNu/Vco0nA3j6VrXFUUUjcnZ
         d497KqD1AiiWnWVVQmFz9mdqMMOCSsmUVyxCYsSh5zobGviXwaN8cEZkFW+zTuL7IDbj
         AEJVMHHQDTvIAZhdw9glRkGYyweTD3Lee1PZg6DINYYQ+S6LeRr6TE5nDrVw99G91kDO
         i42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815725; x=1797420525;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=;
        b=UQDHtZ8hbhqvufGd4g+RoC3G9zbPRMxZFJMPPPGqKWO7kesK3mgApQSacjbRSUEqxr
         sSyaoC7kU1esbrJaWRJ4SSSYyeb3BcnJb3UBxoijZ4X81xdfLVyekFmL4IJ06iiwhi8u
         5Y+JNueISiT98HyOlyj/s3jZJ76p0qNw3kDkLTqEiLyd8wZRhPToY9dQvDbmsetr5bRG
         LDE+B5Efrf/WMbjccPDADALKx9EvLAS3z8Krq3Efrth9PuwTyD4zRKD5MfpJCDWymOnS
         +GUQe2JnnzvvZu5jzIqy4bkFaD3Jb9XYUsa7/MVi+Nxa4sAPFYtn2nexFXWzFJKY6kPf
         N+oQ==
X-Forwarded-Encrypted: i=1; AL+hErFgPGNj4oO1ZGvTu1sIKglyU1m8lUZOhModEohxLRgUZZ9Vv8XzXvz+kVoq8O+QLyH5k3ub5aoerrE=@lists.infradead.org
X-Gm-Message-State: AB4q+uH76/Oe5aLkddRksd8aR/fhAlisCMhfN6/dWvo/EKJcBqrzJK5g
	WW1mUWglW0uhyfrBUAAbhaE56Ge8AJM/J/oWkVewSXCuoDPK79pv0W6B4dCy95RoTdGW5GVU79+
	gd5o9MKA/pFbWTYG++4M+7Bqx5Ro9M7Sj0C1kdSL7pA5kReETJzFfKRydGcLq4u0fru+aXL2OSL
	Bo
X-Gm-Gg: AZFdTZfwY9eR/B7H6k8/KRB8PJOIFElsIb9MgVJwMtH93AJ/7IR5ktFqHN91yT94dID
	WNkRDcvCMleA/c7+xNQTtdPIs2/5e9aG5l4Ss2ZImhQDz8y5F83tj0TRj5KXnUtl1ndwLX16+Ed
	aZe/C++JCigrq+Fe1fR1JctPzczOh0KU5NOD72MsqvpPv3467OkUL5PPaeZzbwOhmOvLGsRD+4X
	HX4gX1ykNXxeNEJne3WBPY20BlIhFrBop7iTwZ09rbstP4r6KU2PDtXt4s2qxt/l9EzxVhU3Kwg
	t4f04j0t4ybtLBB5+FD4NRam6Ws0z0AUo3L4rXgoqQXNz3qgG6W4pGVCcvv5+aflBkni03SgB3v
	tbj0cUXFxna3uhS/JYeJGRhnstz4ikZzFISNXBPBXtGjezsnuqq+CwJgmJ3gBOiISrnG+Ffz//u
	14lya7sscw1AyRNu2gJDY1
X-Received: by 2002:a05:6808:e90:b0:567:e971:200c with SMTP id 5614622812f47-57f93eb698cmr1734457b6e.41.1796815725110;
        Wed, 09 Dec 2026 03:28:45 -0800 (PST)
X-Received: by 2002:a05:6808:e90:b0:567:e971:200c with SMTP id 5614622812f47-57f93eb698cmr1734424b6e.41.1796815724644;
        Wed, 09 Dec 2026 03:28:44 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:44 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:34 -0800
Subject: [PATCH v3 1/5] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add
 vdda-refgen and refgen supply properties
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-8300_8775_refgen_1208-v3-1-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=2617;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=tC+DhWy5GrKKQFg66yj3ykUmTaSicdmdOwBoFPrCQgg=;
 b=efyrsW//rPseL4CoSD1xBk7JWcIVDWc8WdkZDaphtkr8BBxIvLrLObifkxKmbcht4GMoISIXO
 zjjhuYffnMrD9e4edULAbwT35Rx3TQSQbm8sbx+pDX5vFZb8iWuGpev
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-GUID: hG5pZv2-uhxYn9lhzBMEEzq8PmIGSmHT
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b193b6d cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=j8SX0d8mYuXCbLkEM1wA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-ORIG-GUID: hG5pZv2-uhxYn9lhzBMEEzq8PmIGSmHT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX41GbAAI+MyRM
 XtDp7xINTl/pmrXBGWT5d9+dyLG55NIIUiKlPelNh/2OQAJERG9cvpE97MhoFnuAx4t4480VpVG
 0nIBX3CAApni+tA0E8RFVPyu8sKhxoOdyj9KpbXJi1in1jKwaHbyUcLzbtgxX2XZn+w55WjiTh+
 9XbY+4ASpl+wdyn5q1wKsMomfFDASOBC3oupm2aB1xq9+jrl5x/pwsapoIJ432oY9wY5fil2t7b
 eyW9m3rTISKHhSrmjCyQlls5OXojIGysSGp3MFW8gwmR2v9xauv4fDBSbNSgfEicmbE+VdvM4T7
 58UMtFcogJFHfX67bu83Jv5tFp9YuicANSyzquITvQYi+PrmBmkp/LuHHBu5fcSlt2ks6ldkwnE
 1QWzk+kY5zwmV2K3i72HES8En5SDTySWlppJhM6jke70XHd4apDLSMvoiCtB28ssRr4BfTyymHk
 zYGv69MdfBF/3Y5TK9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX05lQ2bawtHqh
 j0ceYDlq1zHDy2TL+Ln2h5wvoSR5DtHG37tBo61zfAzCiD1Ayj2F1Br4hAlu8RYBQ15DD99wYIr
 5LRo4JnmodcQJNtmBU59Bo5dxHVCf7g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032849_145728_A0045C65 
X-CRM114-Status: GOOD (  11.50  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

QCS8300 and SA8775p PCIe PHYs require dedicated vdda-refgen0p9,
vdda-refgen1p2 supplies for PHY and refgen supplies for QREF to provide a
stable reference clock. Without these supplies, the PCIe PHYs cannot work
properly. Mark them as required for the affected compatibles even though
it breaks ABI.

vdda-refgen*-supply is required for all three QCS8300 and SA8775p PHY
compatibles. refgen-supply is required for QCS8300 only, as a workaround
for a hardware issue where QREF actually depends on refgen3 rather than
refgen2 as documented, so the PHY driver votes for refgen3 directly via
this supply.

Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
This patch depends on
[PATCH v3 1/6] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add qcs8300 16 GT/s PHY
https://lore.kernel.org/all/20261114-monaco_ep-v3-1-7fe227cdfac0@oss.qualcomm.com/
---
 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml   | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
index 8d0924fa928d..bfce4152e089 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
@@ -108,6 +108,13 @@ properties:
 
   vdda-qref-supply: true
 
+  vdda-refgen0p9-supply: true
+
+  vdda-refgen1p2-supply: true
+
+  # Only required on platforms where the hardware voting doesn't work properly
+  refgen-supply: true
+
   qcom,4ln-config-sel:
     description: PCIe 4-lane configuration
     $ref: /schemas/types.yaml#/definitions/phandle-array
@@ -284,6 +291,30 @@ allOf:
         "#clock-cells":
           const: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs8300-qmp-gen4x2-pcie-phy
+              - qcom,sa8775p-qmp-gen4x2-pcie-phy
+              - qcom,sa8775p-qmp-gen4x4-pcie-phy
+    then:
+      required:
+        - vdda-refgen0p9-supply
+        - vdda-refgen1p2-supply
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs8300-qmp-gen4x2-pcie-phy
+              - qcom,qcs8300-qmp-gen4x4-pcie-phy
+    then:
+      required:
+        - refgen-supply
+
 examples:
   - |
     #include <dt-bindings/clock/qcom,gcc-sc8280xp.h>

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
