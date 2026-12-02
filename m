Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336AD606A329
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pW4X1wjx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0xifhuA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gm8N2Q3p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gje+XUP8QIzdwzw/7gDIwOvQm3NhpEBdYQVBak87Jd4=; b=pW4X1wjxeWkBVp1NMcZIy4XuMW
	/q83OncdlQKEqwdRyh9OdwDrFBwGCaGZMUv27pTJGulYrOXykxL8AroOpFlJkn8BGcGZYGplGCE3f
	UFnZxND986pvocW3d+teTytrldI/rL+20MQ8Ba5SXm3Iw3a4vmfWuxVpRbzqLxB//2PAqJK2n6eLL
	BQgKi48zXDiXk4FLQs32OutAd4wyEoa0xNJfR7T8gi5qWJqgXQX+sd1wmDNjLrBlqpQYGA2asI78i
	Mip/koMeLTMyFPkg1V7wTen1fzHww+MfdXsoIdU0uIEl0lcGPq4ojBs7elth+y0fUDvA6f/egJDvt
	34EXMTvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhB6-0000000AzyA-3uqv;
	Wed, 02 Dec 2026 10:03:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhB3-0000000AzxU-2zam
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:03:07 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMpO672553
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:03:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FXCUXNOm9w0SX0nUwvucCMVxWe62WtXCs9j4sNVCfUM=; b=b0xifhuA2W7QWTfv
	spLUEDdc4KX7fllIGQfKIGyIlTjyF4X+/jsjuM5Z8duSGbndDtEogiyQNj2ypXxu
	eSGEVBT63a4J22ywZbc5/bnzCyQm7bFpeyGSWME1K0/MKkzuid9f1wzeTuSIb1PX
	oKdfZWe/utg4+vC2AlKY6KvYp4v/2QFKuuiilqnm94k7qzxJ3T315t1e3q4lSEJy
	VhLjezz+xOzbBiSQpGNESAJ5l5T8KO5egjbk1hjDxR+h6lm9x99Lgup8dh1aLdQp
	mCS10GNooXKRr2zLG6gLZVTOYcYZO5AiirRYKDh0jfTHUMUhPIfSi5k4jr7t0qgJ
	+AJ44w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2yp5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:03:04 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9211d51dd37so253431626d6.3
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205784; x=1796810584; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FXCUXNOm9w0SX0nUwvucCMVxWe62WtXCs9j4sNVCfUM=;
        b=gm8N2Q3peiYnrGU6tGsZfjtKcmwRFbYSEQ7oRVRf8neqbehwDVFTrsmsk9bOEfGB9d
         kDeMgkvlmK5gm0wo/Pyi+rZeUcGGL2KvfMEXItVuv24ooKzRHRidGDFSJ/qtllL0EWc3
         N/PKUWMHlmwFZHyChLJ9Ksw+y7vwTAbD69YtfId6rl3Nk7f2uz12F3ectZXW1VEQs0Ro
         XSvB2qiLalEytQHMscrT5Vi7a4aSzpVI2dvxsT6OEJhddDFbdTfft99lpsoVMAab1NgM
         UOASvEp+zHgQHaebku69RcSGpxnejglzKgliDkFtFankrq8ubZF0M8ky7JLLug5uVMAV
         bmhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205784; x=1796810584;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FXCUXNOm9w0SX0nUwvucCMVxWe62WtXCs9j4sNVCfUM=;
        b=BAEdcVUh12QmYRSBd/ot0YTMHeQP/Li/vxuHaWtzimu6U3f6SgtEKYqZm16Y6sBY3O
         YAka/xHYte/7EiIjrYkdQT2FzvDMhK2LM2qDlrHQj5r/C0si5azNdcuCO/ZBG3aqy15k
         y97CrCxBhdzZkBM7WOianidE7q2EsMUva+fXa34mS3aX17AMs6uvY++Lzow8hO0GFa5B
         xlb7ewJ5BDcySJCJe2f7vYLMA2oyAm37P85s/uL9F2F6cnLaxYFm0zATwMt3JchcC5GC
         8B0sX+tT8cGncfAzNtaAXVtI9NO/FcFgrcWBBoblOF31HKFo+VQcJrQ4Oz3IJbJ9k4dv
         E+Nw==
X-Gm-Message-State: APuU4Z/AeWgi9Gp+Xtb58mkh3wrz9pOqVRxBUX4xV/iDGuIqICD6vCyD
	vc8JAKeoaUBxC/XPzok1bUhpo1o1/2IM3BmSOont4dS5KrOJjaZQ6C+iew/Jt2vbaK0fpJCPPz0
	kvXe3ZplhjiURGEeAgof8FdK75vBlk38tbOVANUBxQhsG+uNyKTBLEZzO9p573TFRZ0Mp
X-Gm-Gg: AZFdTZd26lGwdGk/OjK4lPrCw9f6wdntJI7COXHoH0MIrJHZNVNWRIVPqfuCI0duP/2
	zLbxYI8NKtIKJfAxqyoW/A9pOOG007KVve9+UtFSB5cmXA3iek4FAYU80xi2MY1IYTVoYiYrRsy
	FTLZvUqgZ2RkYvBNgZNuP3aQSaZKiz1tjph/JtZE19QKUOHN6UC08/wj5oT2CCneUyLXLeJktcv
	0TnqlK1BJ1N8pPtEZ28e+QM7YuhSdlEkJo2H7QGRZ/dabkg7uLmP9ZNP4jTFSbW8MGhKDMqGg65
	zW+AHGOtUWq8CqCNXVNzhNRkH1RWGoDfL+iKy6LDpKR3cjKZQ13kgOo2JJxrv9MtPhpmAO3QDSm
	rWiEN5qAmUYbXTiSXEZ43Uq69VvVI1PcQx+CptsmofBMAT4neaWmQ+p+TLXWL1t32khaK1eET4O
	SQb2v/ApX23o7dnS1WFb7CCXzLonXiUrBRc/osS+eljw==
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771816176d6.5.1796205783996;
        Wed, 02 Dec 2026 02:03:03 -0800 (PST)
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771815396d6.5.1796205783496;
        Wed, 02 Dec 2026 02:03:03 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:03:03 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:55 +0800
Subject: [PATCH v8 23/23] arm64: dts: qcom: eliza-evk-imx577-camera: Add DT
 overlay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=3621;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=jn9zmweJaJ3sH9YSksxNfftROEVXbMTUE0cBudJiE4Y=;
 b=IbfVUiROCU6OGIfPs2iDUOv2dwahH2tYcSIMQGWMy7AnNHT+gPDQWpC1bIi9cJEEtzZf0xBRg
 endkHhOxTGrBPx7MTLZLjjPjBhHk29U+L+jIXXBMcYeDkzbZaE3u0ZW
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8qIz5Ao0r+m0
 w+qxCmoYlxRuWPf02yqfwYhngC71Tw53sVc0LwWkAT2RqDoCKnUBRTe4zItGnz5R3hfT20Z+fMh
 MFxUqtIhSW6jRW5WoyRxhqqamk3sr/E=
X-Proofpoint-ORIG-GUID: QDbibDnpkAEeOgiRQvWwv_MFpgrhebaV
X-Proofpoint-GUID: QDbibDnpkAEeOgiRQvWwv_MFpgrhebaV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8Q7s0kF6E9F9
 v8B/ureztkom3sJ7IiYVl6abVP+XYlW9JR64BpBLly2CO8HWxSTEJn5wPmC7Gwh/owvnd8ee0yc
 O82DEZ82pg5FZgoZtsH5XfKx4K0OsIH+ytAvFXSZgFCV7qFSrOuLT7/pFgdbwRZjEaA3dWtkXq2
 gDrfL5XuxLRphL1qQ3VqqY2+IHAcu6POL2iho3N9YKtbuCbkd9NKkOMxbsP3tBnPiYn98HufjdW
 Jk2NpIHPsq25ClU8jxC79/YTKop0XzpFom/EJzZG5fkS0R53l1B357aIW5h5E5MzsNLgmmYt4ik
 /dBz5p+W5ZilX7hNmLz+22rCje4fnV9rs7MpAgmx371Q15C35q7H26pOyXiwJoqy6mdRuvu+0I1
 Uw/iSm1jlAsM2L60dSzOay6Mlf0eL1poWQ+JheClyEMxsBwH9LCGCx2DQd+ucWHw5B4/RcdzPR7
 gvvar3Qxe4wLE7vJS5g==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fecd8 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=QD1j_kazhySykC6hTlIA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020305_880765_9599AB38 
X-CRM114-Status: GOOD (  14.53  )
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

Add an overlay for optional IMX577 integration on the Eliza CQS EVK,
shared by the eMMC and UFS variants. The sensor is on CCI0 I2C bus 0,
uses MCLK0 with its reset on GPIO8 and connects to CSIPHY0 over CSI-2.
The overlay enables CAMSS, CSIPHY0 and CCI0.

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
 .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     | 84 ++++++++++++++++++++++
 2 files changed, 88 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d0d9292bd48e5da54d9938ec92deb..e50c01c66e5864ba633f34ccfe6a941282b55a32 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -16,6 +16,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= apq8096sg-db820c.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= apq8096-ifc6640.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs.dtb
+eliza-cqs-evk-emmc-imx577-camera-dtbs := eliza-cqs-evk-emmc.dtb eliza-evk-imx577-camera.dtbo
+eliza-cqs-evk-ufs-imx577-camera-dtbs := eliza-cqs-evk-ufs.dtb eliza-evk-imx577-camera.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc-imx577-camera.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs-imx577-camera.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= eliza-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= eliza-nothing-froggerpro.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-ascent-qn10.dtb
diff --git a/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..6f66fd0b68414548e4b2a9a4bcaf97257368d7c2
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
@@ -0,0 +1,84 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,eliza-cambistmclkcc.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
+
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy0_in_port {
+	camss_csiphy0_in_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy0_out_ep>;
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk0_default &cam0_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		dovdd-supply = <&vreg_l7b>;
+
+		port {
+			imx577_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <600000000>;
+				remote-endpoint = <&csiphy0_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy0 {
+	vdda-0p9-supply = <&vreg_l2b>;
+	vdda-1p2-supply = <&vreg_l4b>;
+
+	status = "okay";
+};
+
+&csiphy0_in_port {
+	csiphy0_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&imx577_out_ep>;
+	};
+};
+
+&csiphy0_out_port {
+	csiphy0_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy0_in_ep>;
+	};
+};
+
+&tlmm {
+	cam0_reset_default: cam0-reset-default-state {
+		pins = "gpio8";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+};

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
