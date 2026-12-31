Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA38606A684
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 15:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pmddwlHo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHz+xL1u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GrT1+KB2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CjWTCorlqAyiukStlZucHJGAQZ3kta2z9MHD/vUHO2Y=; b=pmddwlHoFAJTMehgBlLrg4rqjS
	Q1PmyltJi0REvIZW5e0r8U2HKm8m7vEZ0tGz4TIQJdXPMfEpzDRiw5JJUOOgZqlC2EZRGQD1tXjWN
	Xkhrb5jWwJA22wbZM7jAKaH7ih5kI0i9zJVrNfVsT9VbYnhEfolYeGTigutx1FKDqGkuVL3mXgrNe
	jCTkNjJcuVCzP+qg8cGCqqeqvuBIih8Ea361laXmQn0BhU2p9yvIFJZolDMBtdLs5Wvz0t+s//yac
	tGwtAKOw183qaxXedf4k+RI9HJViU6hIbEoZcHvNSJzYa7BxKSttL+kMPNeW14xdAH/EDZQ/EJayh
	JdEt6+UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxV-00000000FS3-2911;
	Thu, 31 Dec 2026 15:20:53 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxS-00000000FR8-0UCb
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 15:20:51 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfuVE046501
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=; b=LHz+xL1uYxah9k1g
	HmWKlCSwwTI9Hkz0IfPMlPIJJU/L6DRsHkl0UyyhnquboR0PCIAMfW/8VJ7zAdik
	TUJ04LlOiF1gMwmfcF1GibM6VOAsWrA0eECl5Y816VNc+dqlN4+UZYa43x+qBcI6
	+uTYCphT1Xi5rDWaUampH4i7qPPVgmbpB1E1t1ow7ONwqiispOsmUAVcx5dqJdQn
	WYh4wpjiJp7ECUR90CNpV9E6foGIauEepOxRLAT0STkKM3cZTqGnPrySbspOv+3V
	WSBtZEcRgPRRlHx06PX9exxjbk9ShehyoEgw6OIpZrJiuaSEzDVOTrVZAP6/Jx0e
	MpTrQA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu41p8m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9528b562a8eso1148253785a.3
        for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730449; x=1799335249; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
        b=GrT1+KB2xxMg6ebQllg11VMb//AP7gmmtlNuEXKeXvmRLE2OFM+QLrljWBs5kPJLtU
         Uq/Jj8WWi9bq2ayu3h3LWr3ejgQP3cVeOpS28yP+6d22hNvbvfjvNeG0RkyasZWVuMiK
         nAS5WBVJRHhwJpdlK4oISscNtmW2StjXH3OQVrSwUDl6Xd1cFAIHR2qfsXU9t0/j/vu2
         uWzbntbzJBz46iNt8QBAP+lXxmU0qE23tTq+ZHqjx4J2TEk32UyVZlk+V6T1vmLc104O
         qFTOkLUBlgBxG72R3jmba4pT8l7k98FznrGntjSblUgKhWfNPr/0qeShwXRrwVAZUs27
         WaDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730449; x=1799335249;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
        b=EEVYYfOXv5g3d4VBQdIpfNrMIzaW8amo7KUqQxDGgHQwt2AqjjyMbiue7oxVYYByKH
         pirvThZnhHSqplJW38QGlsIEC8XZT2eiIGOMMi1jwLHuYzKC+qX/78jLgey9If9Uagbd
         zgwE3f4M25bMH3gFuXGsfZ0br0pGCvxT/iubiUvM+RiiMBLMUpwxtRW+Fg4faqcrO+rd
         dIN1tFhhhY5wrzSG4qNqdBvS3btAI6w3lf95gRtx0avCDtnXv/sy1Ls465YpMlel6pJz
         lgMRHQEZZen4ZF1x+JOOEqJrdHSi0HQXyUtQeQ5G2YBLXQg+vdgpI3oUaz1uBBmgLa1M
         pySQ==
X-Forwarded-Encrypted: i=1; AL+hErHTTMtEYeFLa0xUCJUZyN1lw4/Wv3Je//2ffVxISKRfzLCps3Angdmh9531Dl8JeA5YLtgJLgdjt18=@lists.infradead.org
X-Gm-Message-State: AB4q+uFiFO+t34R1MAY4TrPkSUi+7gKC8xP0F2AG39v6MRsL5QIzYp/p
	Avt3XfDOTaCXSG4fwImu680vuyV4A+Tb83PH3AYz/rTmqEtEIDsPKTTC/zQWNgvwDenigmoCJQq
	HqY147wuvX99b2dFBqSuRNtPUokSwyYJAF5c6KfpL/XVthS9QagKJOSMMUkUZ17zwrZY9
X-Gm-Gg: AZFdTZcixYZgBI/r++JrSU1rgIAyThZXfLiZGdvjzfaHx1Ol7AjqIpYUcWqc1JpLpx/
	Aa7E2qezV/eEgwdxedvHXOK/ARHM/94fx2T7tZV7LXW04ydd6snx/+uS+HGX5UeFYmtFv2W/G08
	EtOZGTOnzw7DT49mtKQ3wQuvICNr2tqPLb94jbX97FnxwVjbd6BFjUqgBzxk2jrwXdaeGT3ykKc
	s5+9AtWIuddRglaHBqFh4663BRpF7WiDYTMWNB48cQTmcz42L/xuzK8ob7WYvN8HPlwtszeTmkI
	6Zk+97JkYz1OQh0nlJ6SPdD1zzcjZG0DPsC1T62zxlEsEBU66SLQq2/2/m/WcyAhXTd0ZznSXMu
	AI+U9vmCxB4/O6nGpkZd5XQAT4WjXfhgaV/SFxROto+TjufY0AFP3aMthaD/eiMkO3/FoPjGyVe
	8ZptvEU81VesTAzPhJaQQJf9/rveoGFfLwD9C04eLvNY7VnYiewSn+e6CQ8ih/ZZqexMKqxLYN
X-Received: by 2002:a05:620a:4506:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-9562983dfb3mr5140932285a.6.1798730448606;
        Thu, 31 Dec 2026 07:20:48 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-9562983dfb3mr5140926885a.6.1798730447979;
        Thu, 31 Dec 2026 07:20:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:20 +0200
Subject: [PATCH v3 7/7] ARM: dts: qcom: apq8074-dragonboard: enable the
 HSIC host
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-msm8974-usb-hsic-v3-7-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1982;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sRkbT4F1d/1vC+U9g/w0b2nuDYxttY9vzg2u2aa1hV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK+yXEcf4wSKSiF5SSvgImZsWuHmiji/ceI0
 nGGtNotXnmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvgAKCRCLPIo+Aiko
 1S/rB/0T8K+XoSXaP1HrMpR2ReAyOQnt7MTzL3ZUmWd+Q/vpINrXDmu1wd6YZoUbMQlyq/JeJih
 LmxSuYmaqGaRaFGEAFOzpRRe1MHIueojdYjLIZJYcQ47ZRQOOC8L1K0sDCwev5lvnHJozTbQXQl
 nxvDJ/y7d8HHu3Pt5N1NAceRnXo9GdtqsT74J+pjjwaWsUhWOEPXepdGeyWusETDOnHSc06dVE1
 6e2d9uqm1GMmtFedWr0HLpOXxT5lNf0e75hO8BypJISW9eLtDca9RbuYuPH/XAunk0BS+iIwXWv
 D1BR7ZP1jT3gBnEA2tSmUEro9l55eWI4bjBtczXl4xGgOtD9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX0nNkSPRtPV0M
 MxAfbDg3fp1dnwQ+vBfzamuE2O0z9lKMSkVio4IQ6dKz9e5k9Z6ajR8cmDAXZn9Hdzl6gXgFmzD
 Yc/CyzzcNAyqDTj7/3NqmnxEgvtwIXQ=
X-Proofpoint-GUID: yJXdKhwR0ivf6noqipzGNLQLlyDPE0Ue
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3672d1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VFyZVMh9rlY2QtTs7IkA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX5e3dqsWKMvSD
 l2MHEvyNyvLQTbfR3IRtp4Lot3IMiDAn2MXMyy0BHVbTBdA4p7mjyR/uVgDpWLAN5FYQJZya1mc
 n5pHtYzqe8XvK0sBLPMYV4JHro5pyRr3r0nJEQ5IQbzk0kgSB63uMsMDLdylCDYmWoa/PmdIP3X
 Cb5ewxgeWI4uwenu/efkw1/ebfLegbdnf035QfXhUjz/2ujJh+NtCujQ3ZaAaTGXfNAXWjtNvtE
 BMItytk/qBe0Atz3A+hi6sHzFG0XMHyOgMO+cQJMxRB021TJnXApLemo5mzWbjMlsuuZHsNsNPn
 wGL0TSPx9buZuGuv0BE67BoZknxLLjF0TEXHxhecJi44RYiqKZfBrzI5nJKFqGWeZ9EqsHVTwaY
 44Gx3vs+YTCVdISJpKnVZWbtW22M4mE3diztFd8+pezZ1YTRf/ktsn1KhpCR4XZULW+OfJ2g/Ly
 G8LDc3KjBUnzjsiv2fw==
X-Proofpoint-ORIG-GUID: yJXdKhwR0ivf6noqipzGNLQLlyDPE0Ue
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_072050_164880_EE398239 
X-CRM114-Status: GOOD (  12.60  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dragonboard carries an SMSC USB4604 HSIC hub, but with the HSIC
controller undescribed the whole HSIC-attached part of the board is
dead.

Enable the HSIC controller. The USB4604 hub isn't controllable through
the I2C because of the board design issues, so reference it as a simple
USB device, describing the reset line and the supplies: VPH_PWR feeds
the main supply (VBAT) and the 1.8 V S3 rail the core regulator.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index 96d8f7eb6e86..acf1bca818f6 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -208,6 +208,14 @@ &mdss {
 };
 
 &pm8941_gpios {
+	hsic_hub_rst_default: hsic-hub-rst-state {
+		pins = "gpio8";
+		function = "normal";
+		drive-push-pull;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_MED>;
+		power-source = <PM8941_GPIO_VPH>;
+	};
+
 	msm_keys_default: pm8941-gpio-keys-state {
 		pins = "gpio5", "gpio23";
 		function = "normal";
@@ -548,6 +556,26 @@ &usb_hs2_phy {
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
 
+&usb_hsic {
+	pinctrl-0 = <&hsic_hub_rst_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	/* SMSC USB4604 hub, standalone mode (SMBus config not usable) */
+	hub@1 {
+		compatible = "usb424,4604";
+		reg = <1>;
+		clocks = <&rpmcc RPM_SMD_CXO_D1>;
+		reset-gpios = <&pm8941_gpios 8 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&vreg_vph_pwr>;
+		vddcorereg-supply = <&pm8941_s3>;
+	};
+};
+
 &usb3 {
 	dr_mode = "host";
 

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
