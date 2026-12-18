Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C44606A331
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hKnW5cwl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qy9PCEmE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+bhzro4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FUpf3VKwuWye2ml+K3WbA8U0L0lc8jXAY1rKZ/HMi6I=; b=hKnW5cwl5J6bX0qPJ6bFFjXJum
	l7Abjfsb0bHKjiw34Olf6A1fsMn7e08u9NR3RiEInwWXCwQGELIw7iuMX40+X3UbmGS33rpE+GVoy
	DhBZs1on+lde8lQtUzAt5peeEDY46VxivzjhhU9S4w6VHP4Do5vQ79PdfWIlBHwgxRfdh5CQHmAai
	ciIEpVhXrG3QN5GPvWp7XkeQ1l3wUVgnTa1PaCZTDChd+2bGwMORCfnKKv8G2G3mXB65HPf/QXK6i
	sJeIpV5ESFteka7UmCyUfKM5rYe1LKbc1/k6ZEtRv6KZtClOnNDLWYkTPLUeUdaLs/7o0ocTlzrq2
	iVR1gUnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRA7-00000001HlS-3Lsv;
	Fri, 18 Dec 2026 06:09:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRA5-00000001Hk7-01Ba
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:09:50 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bhxq2598659
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=; b=Qy9PCEmEaHxwKVlq
	OXZ4eEKEG4fRbiGfmJ8dFPY3zNBXXv31jFqFPkoHTAU+CAakhL3I2iW44JtvOrOy
	OMIKTwWTly4B0I5Dg9ML9uSlEdb9bq8cQO0LzVn2G3XAuqsTezWUp6zh5LQNf1IR
	MvSf0pXEfoSGDWrOyP9I7Ljwbsntk/fA5aSqiqYTX5iBmbTuooplDkZ1PUvAn2lz
	N7GaGODlmXxLPUpuDSKDjBP+Pndgn9StY74h4J/qLNPyGG9UeKu93uRZaECBHs9f
	SqCo5PA7md8tN6C5M0CrRcGVqHGtS0jjdApZTG4To7Y7xgOA2+jaTyHBnaZeOVno
	YLNRBg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunvbw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:48 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so344798685a.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574187; x=1798178987; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=;
        b=f+bhzro4WWqYDUn1ylYqWucuriTGpEsGqLG2Ww2TYfOPVnRBJ4jX2Cvo+S5M8H6dvH
         LkOfCN1lGId2YwMdDa+38fwn6Tpjc1yDXNcfMjdbwSR43hpoejCc8K1C2a03JYyVtrUn
         hQHwYPS2RdynxNWxR501DVCraIPWZSuGp78E75APRQjJmYaZi//tY+bZ010VOpH3k5U9
         uOYYdz/QzjQ/rlPWrCypOhqs6SqDo9assloZ2/ijJ5IAXXM+mGkrpyeSn4VAgSYZA/fI
         BFTTsZmtvNgTKEV1d40QPO3REJgjbk7+D12RK9/bUH9UA4COoOdA4+Y541RXjOGAVpxa
         Y63g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574187; x=1798178987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=;
        b=LhASKo7FMIZT/h+Q1oYZ8YF/A/cbZA3EyAQaLGBsJe49PDesjVCyCXWNmWOYZseb+5
         z0MeqCyVFISvWzdCOltVZcmZrUpUWxioWnoPErzl43ALOxL1Um6wThDiA+C8VzoJFXm+
         chCoI0e/vxLnqwJBkts5I7QfTN98oKyYCVg25OfCmkQ4dpHnzc5YJgk5WPW1CxvPIDlz
         9+64LoK+spJ7pqWB9BslrSFfwvZyBQhXwUdA9f1O8+3M3aZjfpH7hnTGRkrorI12YRSJ
         GK3wHzBUKLyrRD7QORXIz8P6Jlwnzsf2jatuW1ojOXGh7NQr6M2unQ2D2dvYAYEI1vMe
         XPbQ==
X-Forwarded-Encrypted: i=1; AL+hErE0SuCVI1WJ/5qGBMMbdjECU3eTNJbFnxZZjpoZYTui3jUhueyD7CSW2ugyBpxYg51biLsIh+aue3A=@lists.infradead.org
X-Gm-Message-State: AB4q+uFtp73beeVECMc8Aomvb02oQetY48PAp3ELNzP6YFhlw9h+MyOS
	fi/iBhg0G7yWr6zoWLn+Nwg0ZsgveLynfxdqe/js04o2gmTvmswQRSgIiMRyv7Qf+YNIkvazWsL
	a6AT5lZGcJ9/eoCmTEmhXLCt+5dxN0ZE/pVEBOx16vdll/EtrAYuZ4nuKYLyQMiMSns2V
X-Gm-Gg: AZFdTZcCxTZG3W15GYekLb0QQ64ITcYIiIlynZpkyxmo7gV8JDIBsvyGFUg1HWaBl4b
	zl0wskN7zfNcpJbQg02OOfqYEV46Rb3F3LFYj6I8HbyGmJbuUPBpxDLE1ytDN3BvUKrOChwI4NR
	+xq43kn8pjDE4+zM0aeemY/VzJFkeS5rn69BUWOdsouagDPDPXVZipQbr5i4OYUptZPLtWlDBex
	7yvTJxd5RLoiIE9Z71dUGX2S0wHBWpTphU0wE0iwRr9dCKCbdiTXLo0Vd11TtgCZd69A2LU0fiD
	tFAbAgnIKJ7GaYocteTVYNo82EVmFmAiPsJkGCkaRtz/CO6VVlDoHXhDG1DnBm6mqpZjLwvwlsf
	NeTQHPUTCv2uIUXWqVfH0sVYuAso4/c0TBP3I9z21xBiWI2C7I03p7MF4MN7Svew5JR8qfp2R21
	QCFewVs7A1LtGiD19LEVh90XI6wi8pYLYKIa/ciUDkk0kDQ3bq4C48klMW6Zg/XyY8OvW7FcqL
X-Received: by 2002:a05:620a:298c:b0:94c:b4e5:a911 with SMTP id af79cd13be357-94f0e97917cmr746522385a.8.1797574187408;
        Thu, 17 Dec 2026 22:09:47 -0800 (PST)
X-Received: by 2002:a05:620a:298c:b0:94c:b4e5:a911 with SMTP id af79cd13be357-94f0e97917cmr746519685a.8.1797574186996;
        Thu, 17 Dec 2026 22:09:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:23 +0200
Subject: [PATCH v4 02/17] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-2-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3016;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=P4RwsvnP5sjtQQ1OHiAZVKhqTZItC50NhIXNG2OKhGE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4cY+H8LQ5rQccweKDaNOcpuykVpmhVHeEX9
 NxRnElwEhOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHAAKCRCLPIo+Aiko
 1blFCACEuj2Z1qSTWTsdGirU7KjBzs+XAQ4nc+dpc1i18p8nVZMjNc0aPnyKjUDsuM4g9b6svD2
 LaRY7HuotH0CLXJSMdPAfny0EYtR50v01kmQ/gTlDXoUHfDTi47LDiFl1CoAwEsziJu1WQGs9+P
 rDHh5Qo4ibXyUYvdldW8RL6ff37v+SdlUypLY6c+N3m4AHm8YnOQVJuIHk3ujNsuIvKckZQFf0A
 tWfp/7qIK5/liJpOHkRW0gEOt5RkwsJbvU6e6BaZN2g7IIjBHXn47PVUiR7dpLKPx5miwDLlpDm
 k58vHfOGFBOSxCUY3DVxVIeQoWzcvu3JXpXFH+OU2+udwhc2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX2myPzV+JNZjx
 +756VVRgnkj4A0WIamzTEg8ZVPRFIjimwBJI1zbu13o1toVhQizsQNQpv7ZczoIafw/YKDvYbRd
 F2O1d7VIBBocP50iWmL97LMTUl7Qc/4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXyMDVsRuKL+Hj
 5h49NuDuYQ07KEbhqBldzqr4kQsEHLl/aA4EXW7wh4lVqhaJjgJ8iaIW92dML/1AlyqDNToxz8V
 hZQ2miqzR9vLoJN66EChpUepBqHD1PFy1zKWB0Ypana8rWMDOQP/lVRAPyYoS+uKB6365lT5LQz
 CzG7iddfyPv0vG71yNfQwuYUgj5xnmK/tBDVzWIbBn9tAb69T5fJUbAsr1/Zp7wlrq3lP8QeFiG
 Y7eIJqdNJMSFNj7Y6ZuYvwGklfRCVxFWLDV5JZZQyIU+9hdpg/iWel1P0fTOST0N6hFRmS2VuSU
 djzrWthANmW5xaB3+g+A1cvFihNXCxby5D/7Z2cEiMbAHah49+dp0enaQAOIFaBkN6X1h7vgqoz
 rfNdUMSWrc+6QWXQ33rOOKrqSu1faBpeindbdy6oEAm2phQVVq4VxtaDmctiMVVbwT6y1j1WC1/
 kOgzSttVOxaoWWDkeMA==
X-Proofpoint-GUID: P5jJgxoi3ZYlEfyQ_-TpiRmGW4T0cVSn
X-Proofpoint-ORIG-GUID: P5jJgxoi3ZYlEfyQ_-TpiRmGW4T0cVSn
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24ce2c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=imSposixiD4wQLy4gMwA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220949_055364_62B7305C 
X-CRM114-Status: GOOD (  14.52  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
identical bit layout, CR protocol port for the lane registers), but the
binding only covers IPQ806x.

The analog parameters programmed into the PHY differ between the SoCs,
so add a separate qcom,msm8974-usb-phy-ss compatible. On MSM8974 the
PHY has its own block reset in the GCC (GCC_USB3_PHY_BCR) and is
powered from the 1.8 V analog rail supplied by the PMIC and from
VDD_CX, which has to stay at the nominal corner while the PHY is in
use, so require the reset, the supply, the power domain and its
performance state there. The IPQ806x PHY rails are not
software-controlled, so do not allow them for that SoC, but keep the
reset optional, as the IPQ806x GCC has USB30 PHY resets too. The
MSM8974 PHY takes the USB30 master clock, which clocks its QSCRATCH
registers, and its reference, fed to the pads by the PMIC differential
XO buffer.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      | 51 ++++++++++++++++++++--
 1 file changed, 47 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 6cf5c6c06072..969c59fb2790 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-ss
+    enum:
+      - qcom,ipq806x-usb-phy-ss
+      - qcom,msm8974-usb-phy-ss
 
   "#phy-cells":
     const: 0
@@ -30,9 +32,19 @@ properties:
 
   clock-names:
     minItems: 1
-    items:
-      - const: ref
-      - const: xo
+    maxItems: 2
+
+  resets:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  required-opps:
+    maxItems: 1
+
+  vdda1p8-supply:
+    description: 1.8 V analog supply
 
   qcom,rx-eq:
     $ref: /schemas/types.yaml#/definitions/uint32
@@ -59,6 +71,37 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-ss
+    then:
+      properties:
+        clocks:
+          items:
+            - description: QSCRATCH register clock
+            - description: Reference clock fed to the pads
+        clock-names:
+          items:
+            - const: core
+            - const: ref
+      required:
+        - power-domains
+        - required-opps
+        - resets
+        - vdda1p8-supply
+    else:
+      properties:
+        clock-names:
+          minItems: 1
+          items:
+            - const: ref
+            - const: xo
+        power-domains: false
+        required-opps: false
+        vdda1p8-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
