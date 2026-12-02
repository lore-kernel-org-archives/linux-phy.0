Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D8C606A6A0
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XkJus+lU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTCA9tQu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5DLedWB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dN6TrcghuINrijPGO6AuCx7Ido3TAqziCoSjKzzBokM=; b=XkJus+lU2Vdle8HnYpmMZcR8dn
	dK6DXrxqQ/5l+MzaIJ29Ffn0WZnBGRsCDZ+95ffK0PT7O86IthT7qHP7UZc2Rl1KAvKY0tXxj8IF3
	B3kDjnvuVPIt+NUpIupUvHi3SoiLwvfFs+Kxf4ZizPAKa6UJFSfc27LewXrbcbYMyTQPed3An8LzJ
	nGL9IYOMRsekWaUoRhfyhhwzxgBPVxzYQg48Pvu2Xi6gSIk/nZJ92Vqrfo695Rnmg6NxP/llc8u7w
	tnoby82CkilT2ibsI4KQvjAz5DxX7GOdUKtRSapbq7PI8lj/uZrIF3+jAMaBEyJhIUnKcC+FBLSxk
	oNgpdqJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAb-0000000AzoK-2Vun;
	Wed, 02 Dec 2026 10:02:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAZ-0000000Azn2-07ak
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:02:36 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMhN672626
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lH0qSuMAjY7vMi6y1j6WLXxlun1SZA/7kPXEvqCw7R4=; b=GTCA9tQuu+HzMb+X
	6lzxhVY+KVUCM7BLuwR5D9RkshGRAK3wjMzm4MCmjkdgc5RCcA/ZhtDIawUCR73n
	OtgctsaJEvH5kii145Cnr82j88JHtmYAyro7gnj7+UGV+zLvY1FtRFZ5zmulA2hY
	haH6n5c9j/XKfblmIO+eEYsvE1Sq434YlNu1t9IVFp0YIxmSTwXD0Pahwj/AORHL
	YbSxTQAS4KvKu8mq6sibdHo/HTV9A9ZCAipVspFqEfOr+CqHamZ9SYdKvWTZ3Mja
	nH7rtHkhR6yorFf0w5ZPZ6CTnGrjI9yQiDbAHz2QkTUjYYq/p34tH/YUtPAy+6kl
	ZS/yGw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2yjp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:02:33 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94961511b61so2036947885a.3
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205753; x=1796810553; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lH0qSuMAjY7vMi6y1j6WLXxlun1SZA/7kPXEvqCw7R4=;
        b=H5DLedWBW0GfWhW5EYaPNVTc7CcO+5DiVIDQLq0jxS0ODCIAbaxB+yPV+rrKduMimK
         8sksNVB84k9/vSfCRtBuLr7z97jpECDmQjps8qk6KXL5vgynSEOiql6e7/GZIRmsEY4P
         GGkt37CdN4mVjakai88vF9K9UuiP+aq1pAEZBR6NYZtEpXb+2KtSsyUOBPPSH5bkFFLr
         65yzFfTRsBz0lfKh+cYoaOSAGhIVMylinpk51Ou70VsvPGCOy22n+XfBTxgrp1aT4COn
         ZYH2vL+MGG68mIJzOEubW5fBJjBJiY08TEO85PBDw4x+lfLE9KzyVgdpIkXP33GhP0yW
         E4bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205753; x=1796810553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lH0qSuMAjY7vMi6y1j6WLXxlun1SZA/7kPXEvqCw7R4=;
        b=IxGLO8cjfzGGl0oqqCgFzFjkTT31Ew8/caZ7IzCSum7vBvzHDkKBc3rGbBGfxssBxJ
         en9yc6y7xiV2jDeOYE+W9LHJnY8TrzAhSLmsA2tAwG1tkh8VYj68wkwR+0acd+oh5zKc
         8TOVPqpCjBQy0RYr2q7xNqqlknb8rySkbkMhNfnMFR+Cx/+m9EXYlyLYpg9yDCy2lu8+
         xdxdiwv2aulnUSQ4eW1jjAHRcOsec63diGW/rUCEEA1ktFkZK66CvW2cngweNsWmTwaG
         ibME1fX4n71M0Z8L+YzxinR16Gur3pq4C+kryhN4Ru3mRgjnwzrmnZiSbuok4MzDQMXZ
         t9RA==
X-Gm-Message-State: APuU4Z+0S5UodOFdBVKT0Am7GnhoNMqLtI7Ylr+y26jWa7tR/5quEQU9
	/DhcYzwTM4PlWfDEAeKvK5aDRV0KUdPkhKS1YM3iOdTCdHddGUojd6g7RCvJ3/uIH/Z9HZEbFZW
	vSLN0Hi3JWTNWMRYIempKUZ8BJg4qrawlQVrQmYVrqqZc9g/9aKF5nNYNrJXrfCgBJnfN
X-Gm-Gg: AZFdTZd0r06RmCk5VTl05KRgZcbOd3b4eHTc04GCHlI0uQGtsWDrSryXSPvbc9LU0a3
	CQSFbCgsXo9IQ5lPNi6+vHv1P3j7kPb/qHBjsijlJkbpr/e11h9VbdEVJgSBh7WEWuhBcer1Kfq
	r9mRXoO7U4emzwIdevGkkQ17Sd0tpQ//bHMtY9uQibRCPCkEp4/Pkmc+ogB57j6ZqY4Hp9jfNE3
	qXJmu5XzTermQP0RW0crBYyyvptSzhw/d+Co7CoKLPiIfXpBE/VsPflZAvh6iqOJltXHPTkqXp2
	Gyjv70+B0GQMhzo/2d+0X/48rGmyNYvDljwkx5N39dMBYJl+wnFXQcsABRqdKCKZuvXzCx4ULj4
	aTiOIVZ2bfbv1QF1EUTXJ89AKACLe42Iaf3AQ7XcwO9tm6wCJSkoZ0PFq5gzc5JFmOW9FRvRwMK
	qwMGBrtOXRrWkulIv+qYON/ElajJjWmRHFA/me+mlclQ==
X-Received: by 2002:a05:620a:46a3:b0:949:7069:3fab with SMTP id af79cd13be357-949bab3e9aemr7863094185a.83.1796205752897;
        Wed, 02 Dec 2026 02:02:32 -0800 (PST)
X-Received: by 2002:a05:620a:46a3:b0:949:7069:3fab with SMTP id af79cd13be357-949bab3e9aemr7863086185a.83.1796205752376;
        Wed, 02 Dec 2026 02:02:32 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:31 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:51 +0800
Subject: [PATCH v8 19/23] arm64: dts: qcom: eliza: Add CCI definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-19-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=5382;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=IyBXZ3VRCJPnxxP1oWbeplSc+T3cPy0QL8fmLZDQsUw=;
 b=VU6aCBmqJUdL14PRVhT4M7arefUINuRR1rLwIAKZBzP7KRITIo3v8VOvJaYorX2PR3OYN3c0T
 ko08rpeV6LXAFhzbDsIqY9+nBc1M/KsgoJd8ynQd/GmCIsqAMHgGEhu
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX41WND21jiqEQ
 tIxOKIZkekeM9bz9DFCnc8tfDU/9okyI0mDRQjLB/tf2ViQoYaVMLptzeph3w52XssXqF0Y8nhV
 QKH0Ed5D5xfyVLEzimPzFajYUiUv8Zw=
X-Proofpoint-ORIG-GUID: jukh_hifGze_s4ve469Wx_-UwChJRZos
X-Proofpoint-GUID: jukh_hifGze_s4ve469Wx_-UwChJRZos
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX03ksO8IJys7c
 UIyaRnJAAHCe1XGcrw+PPJo1ytMcxTPyaI+t6m3VbO1oH+9xQ8NIA41/VAbQy4AZHzYlWtQMGvL
 KpnYOfRnIVINEwkO6/pHZC3cxi8zIORhyMpnp4zIs5mz2LqrUW3h/mhzmO/lgN1qaX9Eo45IoCm
 dQ8aZqV/SbD1TTvSKzmRDddk2n8/ukOggDxuKHa/h7MtcvEDkPWZvVm4Xj/jkqg/5IP1Tffa2zr
 FteRRcN2vEQw1SffZb4qJyqeLF/BaKlsgqrihfetbVGUc6RVlOoxIg48c6gROUTEch3kWT1UMxS
 zK8++jqW60I+hEQvwVz0Xz9ddbQCD8dNQeHIHlulRgQlin9bHGLkPWT1X3xEW1J1gGyIOl0/ijg
 kZP5ccJnQRozVfV3BxFZBnS6+1ld1WNCtQLEPCp3kAhfs/CHYamAP8W/QkgIcnvl6LIvs5W4MCt
 fZvkX8FrAwkPglbyjUg==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fecb9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hcSdZqVZxIdZ69JYko0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020235_198056_7747C171 
X-CRM114-Status: GOOD (  11.49  )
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

Eliza has two Camera Control Interface (CCI) controllers, each with two
I2C hosts. Add the CCI nodes and their pinctrl states.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 202 ++++++++++++++++++++++++++++++++++++
 1 file changed, 202 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index dd21cc4d267787db3d8741f8a8970629bd20d0c4..3bc3c9413f57546c981622f139cc533d83a030e5 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3592,6 +3592,80 @@ camss_csiphy3_in_port: port@3 {
 			};
 		};
 
+		cci0: cci@ac7b000 {
+			compatible = "qcom,eliza-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7b000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 426 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_0_default &cci0_1_default>;
+			pinctrl-1 = <&cci0_0_sleep &cci0_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@ac7c000 {
+			compatible = "qcom,eliza-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7c000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 427 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_0_default &cci1_1_default>;
+			pinctrl-1 = <&cci1_0_sleep &cci1_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@ada9000 {
 			compatible = "qcom,eliza-csi2-phy", "qcom,x1e80100-csi2-phy";
 			reg = <0x0 0x0ada9000 0x0 0x2000>;
@@ -3953,6 +4027,134 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 186>;
 			wakeup-parent = <&pdc>;
 
+			cci0_0_default: cci0-0-default-state {
+				sda-pins {
+					pins = "gpio70";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio71";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_0_sleep: cci0-0-sleep-state {
+				sda-pins {
+					pins = "gpio70";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio71";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci0_1_default: cci0-1-default-state {
+				sda-pins {
+					pins = "gpio72";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio73";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_1_sleep: cci0-1-sleep-state {
+				sda-pins {
+					pins = "gpio72";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio73";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_0_default: cci1-0-default-state {
+				sda-pins {
+					pins = "gpio74";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio75";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_0_sleep: cci1-0-sleep-state {
+				sda-pins {
+					pins = "gpio74";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio75";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_1_default: cci1-1-default-state {
+				sda-pins {
+					pins = "gpio76";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio77";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_1_sleep: cci1-1-sleep-state {
+				sda-pins {
+					pins = "gpio76";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio77";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
 			pcie0_default_state: pcie0-default-state {
 				perst-pins {
 					pins = "gpio78";

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
