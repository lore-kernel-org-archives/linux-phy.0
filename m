Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A892606A32D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pqZ1ia+W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=POFBcBps;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E/pWofdA;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+XUZ6yL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VDfQk8BSzp1RiZXgDMFl4MQVmgKm9WsQWiO7zU1xR1c=; b=pqZ1ia+WkhsvAJ3ERQcrS/z2b1
	1K6dEr4INdQ79ltzeX0JynWrvOnYfuqJLYka8wjbQ24jJZTX1Fl4xLSpsqvK0yIm3y17h7ld1ScDI
	uo1zhTfic1Mn8LeGI8qqRDwJllTQ/3acif23TkgbcbIIPuvpL1T65uU8G0BYCYqTSyXZ5asIk4fZn
	xi4cJdYtCYE3p4qlAG5s3oIdaOQ0CzrE0rVSUzF4Y2V9mC9P3kAk9u6ILVa99CyNzL480J8ZY3w5c
	WtsOB58N51p0XC9WD4gD1r/5v4OdFfeFG1zNY35wwg2ytT9AfgmDFkv65CX8VgqmwNCUOTKGhApUr
	Z20PLxWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrC-0000000Bpb2-3Hay;
	Wed, 09 Dec 2026 11:29:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFr6-0000000BpU7-1SYy
	for linux-phy@bombadil.infradead.org;
	Wed, 09 Dec 2026 11:29:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=; b=POFBcBpsm7MftWMr6Nfkg/PiW9
	uT+G/+1eC9abEF7FtEucGITF/d+8AnVIwUVzXD9edHIP3ED6o8RbSyCNl5ccjMRgxqiz6o4kfzmVY
	H+84dg7PYwMKAmREppxGcvwAy1NGJkZ0/5h6Ji5TkA98APN5KCQDB00zo0Z/06Q+7f1APlizKQ1QD
	FafcRos+Y0sk6F6Acgja2snzzrL9Zmf3MhTEHYynTmuBk2aTu8JZIvO9orYj8UGHEVelyMqdd/rDc
	2pqvPFTD8byv4dXoPGYPkza8YH7M4tX6nDM6foTVz/u/T0luWXrRXXuMR5gctl531zq6JIN+30/2I
	Q6gmP+uQ==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqw-00000000dYU-26BN
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:29:00 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWDs1407237
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=; b=E/pWofdAzDIFHjpz
	WUhHkd8PFEOSZjlBGs5n760PoqVPRmzDLRRdiwrNhI09+OGzkpfX33i0V6hHVWzN
	p2Dbi0h3r1lPV23Dq1r+dUhS47OVpatvxAajD0M1YmuU7A5MvvCTprs9XnsModZt
	T2h31vV0bGAVAXhdtYy74v8BcqyqbpF1t7vsFFB1qkAWZh2HoaLvtfM+RaO//Gmy
	s95dNtF5BHtwvarlrufk9BiAemhP6nDlVjrTtqI0OU19i+W87pN4Lb2cwi654t+r
	p/j8vW64z+gpjxUvEtlO9udWqiaLwhkuMJIZvbe2blOmf9OTcWN+qFRXJbknrBBp
	zSrUrA==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresb6mn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:28:52 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8520e83f715so912039a34.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815732; x=1797420532; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=;
        b=V+XUZ6yLGuRUCk0rNZHdb0VgZz+YaKRzNRHyJTRx4t+CM2Dzt9l/kFOU7TpmNVsk5m
         TQRbrxFnauOZmUTdp10vMyvytJIB6mC67n+WSCTGNjE0y/OyQRgOuLEVjZEE1Y8dEmRr
         fk4cbRmr8zmBXbqb+0s2DmA/GhBBUbwB2D0bNkpmBS5NESiTXCb5GAqCeeZdOKPZlnaZ
         unc7IpxC9T0y9TZ0vwfoip+Eh18nQ7L+pmx9d++pOPXCkrG3aeyhjF5ekk7F3SYROVRF
         nYvLJ2WOgZ1E4G/2Wd8jq+W5G6FQFiDms22KGPKS2IIloKNlGzTgwE0EINBXYRJWD9sh
         RmRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815732; x=1797420532;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=;
        b=E3xzJ3+7KbiHT1YDHFEQTcMcJ0e6NkPRb4UsXipwc+eS63P0uFeQlopFXKO4XwAgLB
         lPJDjYgC0EM4od6dmCKjcIsMjLcKE1HLp+7rQcIIG/sk/1LOzOXnrVZQJGSWpzKQs+tW
         dp6Xu4gcDLylPFny84LYAwho6haNGMB63A89bdLmVqvsk0Ea3lm3opvSmnMvwbszDoGv
         xLe44VhhHNa+rz7QryaA8HBYaBig4MKsXohYNvIG31yEd+qLedGfyjcLUUdlplz6M36W
         74DdA1U4DsKTS4V7U+yJksUbpFEx0wFKajaApNK2k3UZqOe/VcZIj6vxEo5siiHJeXBu
         qVpQ==
X-Forwarded-Encrypted: i=1; AL+hErFcMhleovlhI6EEnEMWrrF3FqsgLceorcw2Gf72QwFboGHXJZUaeCk67xAgI2HXNeTeYO7/T6xOmZE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEiVipRVIb8pt7RfDY59Ci3s+arHYM8v0tM5w3XKAwYySVoT6E8
	lZOtFxAyCqpcT2tF/v4XJDvfhr/y3e7j4hyI5Bhmlw+wm/f/4b5OM+sUhiHWW4zJir7h4Eh6daE
	YJcQhy3BDCTI6knkRjahJwRYjq/BTdiPbj+7Enkxugp7qXmY6CQdGMfLH9M+SRZdAVSbE
X-Gm-Gg: AZFdTZdCL8NE3wp5tRiRXEXcmpY2D/of2XxV7yxHw5cIM3YJOomq2gwdMScLtlXOHca
	dIO+f/oBlcKKQd8OWKQFclb88NGcJrAR7d4IF2yEkqtO5Fw1eU55Ncd2cX9DyaLaXNNf7wIfEOf
	tkQxVnX4NBYZHQeF1eaijZ5e76OsSz6S/uZezJdSGMJ14Fw/JqbwroED+6qc6U66lM64LxjuAvY
	4cp4Bscy/cmYZPUxeQYUogw9OWzsZVzCJTPtZptRUNaMx6BzS5gcSGvAEx9UIZk6+P6oK80/dAh
	bv6cc69PmDActPpI7z5t3mDfu8dCmP4l//rMZVrjhDHdlnlipzFDzd8j+WjCOh3PKDLU8+A+X2x
	+iDknYUakmv47RU2c/xGGyHz9y5/xxwNqjr3TO+Nu/6LV34qy6eLQqCs+jGnUQqylE2bhyumIAR
	NaA29l1/XN8GEx2UOK+eK0
X-Received: by 2002:a05:6808:1583:b0:574:17be:1add with SMTP id 5614622812f47-57f93d5df15mr1824636b6e.14.1796815731698;
        Wed, 09 Dec 2026 03:28:51 -0800 (PST)
X-Received: by 2002:a05:6808:1583:b0:574:17be:1add with SMTP id 5614622812f47-57f93d5df15mr1824627b6e.14.1796815731299;
        Wed, 09 Dec 2026 03:28:51 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:51 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:38 -0800
Subject: [PATCH v3 5/5] arm64: dts: qcom: lemans: Add qref and refgen
 supply for PCIe PHYs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-8300_8775_refgen_1208-v3-5-5ec36ece6dc6@oss.qualcomm.com>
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
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=2971;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=gktjcuf5XwcBv/AiipQvfQ+/mrGAVTtNsp1a46a0q60=;
 b=elslVAXEt91/R+NKVRaR/zaX3iQTd1mf5tbsVPT0MjDk6DyVYRN5HUk9I9yv0eaU0pmnnLwTJ
 mmvPEK2DjKWBVvmjjEFw062oZullw5T89vAKvGmNewoMBEmVG2d7nd+
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX9ieBQ/9S+37g
 ez2LN2gOmHjnTzIGIwVOExMefTD8s+F18mHExPMvRMuj30DSQLRt0UwpzyhDjgsiyuVr8wnbFoZ
 6rb5I76WefeclnMY6JKG7z3FIZ48Ros=
X-Proofpoint-ORIG-GUID: IQmCQ5c9nY3aoPik99V1-fYFs_HeU0yS
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b193b74 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=n9hRvNCmDCHn66tdKIkA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX2NhK0bBaVYi4
 SfqoxfBNKClyjg4OkjAI3dKIPuJYZOVJjoduy57x5btxsbHoH2OFgNcDy9HFQp2N7DYogFU77kL
 +GA1E5IUuVhE6AEwb+XjjfbOcR02xEzkKxgnS5TdT0hIsOTne2lItwJDyKqtI3e+Gm2aTwIizGS
 KB3L4GpXDZcwVi/6uYP6mEr9z8snlI8UP1ga2TYEByofRc+AfFIU+T2h9xpb7Bpp2lhGhbFjL9H
 66VYvJVKlcRLGYUM06GHY1siQSuydgHvdFydLyMaHDNB+a8rSH90NzyKvwqcz5lTLcNHP6Q2CPb
 0Ujfu84AfJmCNLMNt4AZltroVOGznW2tcyj0uzGhCbc3LunI3Kuj1BQYXP5Pp9W2L6kec/6G+Jk
 Pf8Ipt9IqLaQXPxgMl2rwUHs0HjGUBMHe55ri0i+ng2tOXii1sg2A0e0YUz/TyMOU/vI7zThoLU
 pquoQSmsFi/Sq700isw==
X-Proofpoint-GUID: IQmCQ5c9nY3aoPik99V1-fYFs_HeU0yS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112854_893905_646EA13C 
X-CRM114-Status: GOOD (  11.48  )
X-Spam-Score: -0.9 (/)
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

The QMP PCIe PHYs on Lemans require dedicated qref and refgen voltage
supplies for stable operation. Without these supplies, the system may
occasionally crash.

Add vdda-qref-supply and vdda-refgen*-supply in the board files
(Lemans-EVK, Lemans-RIDE and Vicharak Axon Pro).

Fixes: a975def376c2 ("arm64: dts: qcom: lemans: Add Vicharak Axon Pro")
Fixes: 94d7d37f6ac3 ("arm64: dts: qcom: lemans-evk: Enable PCIe support")
Fixes: 76326da895b8 ("arm64: dts: qcom: lemans: Refactor ride/ride-r3 boards based on daughter cards")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-evk.dts               | 6 ++++++
 arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi      | 6 ++++++
 arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts | 3 +++
 3 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-evk.dts b/arch/arm64/boot/dts/qcom/lemans-evk.dts
index 603a3fa18994..1edd169d7d28 100644
--- a/arch/arm64/boot/dts/qcom/lemans-evk.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-evk.dts
@@ -848,6 +848,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
@@ -862,6 +865,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi b/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi
index 277666a54470..f2f8dbe72d8a 100644
--- a/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi
@@ -980,6 +980,9 @@ &pcie1 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
@@ -987,6 +990,9 @@ &pcie0_phy {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts b/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
index 430e7eb189b7..313884e11f21 100644
--- a/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
@@ -359,6 +359,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
