Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5CE606A325
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kJuaNMUd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOrCtULK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wq5s0SJ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DRZveF2LCqwEu9/kyUMp8gvCwywvTS7WMC2gYQNXaWk=; b=kJuaNMUdUnQHoBqquUNemlw8DK
	7uW7rfT1xjjXvP5DITuCXNl7Y52/Rdnq8Z+9lLNEojX6Fs6ypUTJSg5Mym1Lm0rQUDxxTTRoIdQHQ
	zNOqn2Xmt98HhWqrSftvmGt7E/NJmwcTqSFAJBN9vTUFB/Ej4VMjOCszHZ71uFJ7EDt5nRsBZ0iQ/
	XMFGgyLAAHGZCEgUiKWefc9FPTinMjbv4MITeHuHi8Cj6rfDQe3dO3OLPofumryRymZ6D3qGJQJLH
	LkaK0eJ6q7sNTBfewbREaz/pPqmvq0mj+WkfR18/h2TZBlrmBy7Sq5m31YpfDjLn3/+Tf5PcmHeEw
	US5wW9cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAF-0000000Azel-3oD0;
	Wed, 02 Dec 2026 10:02:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAD-0000000Azdi-0wN3
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:02:14 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2QQ3576110
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:02:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D3jZBhafC3XSx0rQTeGdPidU6vE9igzbvZFWqTQrj78=; b=YOrCtULK+oTkaWvH
	8VIvrobSAY4/hyYzuZire7dZunSdC4GnexVAQqx5lfYgjvXq0Ok6yBU4aSvD62b/
	PHymg0RW6EHctdncwlDkaZbJFSeWSvEVi9EULTjrqq0jjjpbNcv73cO2ZpzdNfRl
	uxbkw7AsI9VjohajoewpA774gBYn//FInJyutOsqlJvpOpataUKHguBK8276B1Zl
	27qSYT81S61RMmUr5E2cVf6Pq99F+eA3gyRiMK6wBn9hFU2mb3qHnhgTuOFoO7Xx
	bdKZy/QxFFgw6b5nXnltiLwLjN+NCy5AF6ljjSHzmUI4FFT8TzUBORaRpt3Ekiuz
	8AyDDQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3b9c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:02:10 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91c6c1e082bso199028256d6.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205730; x=1796810530; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D3jZBhafC3XSx0rQTeGdPidU6vE9igzbvZFWqTQrj78=;
        b=Wq5s0SJ+fLe5NJqi4rOEYzmPMJahSXbqDNsqWcqnocc5FSEIaBKhMyp4EH+3nV0JW1
         ZNso/dG12DIqI8shei2EpLqJcr1gyt1THHma4XrLMUT0dcA+chTWASaqPC/BI9O74tIH
         Ezj16iyhh5iESuotOyVEVTBKboIG6ZLd2ImlcbkrUFuy5lLQG0ziC1hKl0pYUPjUxylT
         CkRczhpLrmzJQOtEHuxQmNeuwpIiF9anOyqOjJK0GuGPOAcfWy0725cwSuW9qFu9Wesx
         kpsQoqzJCz7Iyn95mJq5RHToxIlyOTAUuLTa2mFRfTYhuQV0AqigjzpIoNVSWAaR/aF5
         dYdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205730; x=1796810530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3jZBhafC3XSx0rQTeGdPidU6vE9igzbvZFWqTQrj78=;
        b=vaBIpb6Ixw2RVy4c3Ubef+ObM9J1IP17WnRyNAVTFMLzmdJOm75njCGsl+kG9ygMEh
         vLm3cPplGtxlQYS+4bIB31RmxzwGI04ue/UFWX0gFQCkwi1YQ7y2IytQNFOh37Je77TA
         43qfccGBftLSACaNMjv7v0FRA5ev1mxBFZMn3CbWIYSU+6GoIFcyJ7WdmMdS7SjRf6Mi
         emMqVOewY/EgIsbm1oomUvSgioS4cuFPWUAGmSXiNUtRFJ10fetex40GWu7JhYdRoAmm
         b7MTPoCCGra/P9bf7W884l3xuJw1mR2qiywmxAdIpCJye72IZp7OjpL5PMbTiWboSS6A
         TF2w==
X-Gm-Message-State: APuU4Z8s+p+/PQff6y0zeo9dl0rk55j4vjuDDWmkiHwapQt6pMAgVldq
	bXbBahuGy6xYpnlqj2DnSmYPa2I3/lKL8J96R4Xq5Xtg4ffPUC5MYAt5WKUtS1StmMCFmj/E/Xv
	lp4Cf56sHI9OBoiw+aNK4b5me1DhayPeWPLge2CY1tRKbri4u8fSVfisyHD3Gy5sveuKs
X-Gm-Gg: AZFdTZcG4H7sqqRhv7NY3fxoEeJQrM2mQH9mUFokI8r8VqRyvqdpV/QTK/5HMPpxlXW
	BZjv7vcBpm3J0uX18YXeFUvMxsvM8yJQuPoAnMhQNswgb1x5Y/RfS8Vc7drMk11kAt+Y9fvkCoG
	Ux7+CrkDXZ32KR8hzIjE2vkLXYZ8MXinQJyKLUuiKdDUjK1XhYetiuADaGVNFp3SoeIPaLnAQ+/
	KZFAeEMyfgan/aBkbLIng9n9h0evbHruaBxb2giZHjkLwvyLZB6n9zYE2pQG7bJlTuq0ipM4Tyw
	LRLZJNlUBkYMrBkpllPv0hYw9u/XKfOkBqvIGph5OcuHHSYq7j0judmut0gUVeDmC5/dYrBLD6z
	rY6y8vb67QYUtvtMWQ7fDAL2p4wKjtHqiY+9KwwrO3auMwSyv+iLR2KKVj7DDGfU3G1bMSWB+C7
	mcCMmUOwPaYH6vH4HaiFcANEZNOjooa43w3ItiBwhf1g==
X-Received: by 2002:a05:6214:2683:b0:921:9ff4:40e3 with SMTP id 6a1803df08f44-9219ff443c8mr238135156d6.0.1796205729836;
        Wed, 02 Dec 2026 02:02:09 -0800 (PST)
X-Received: by 2002:a05:6214:2683:b0:921:9ff4:40e3 with SMTP id 6a1803df08f44-9219ff443c8mr238134336d6.0.1796205729134;
        Wed, 02 Dec 2026 02:02:09 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:08 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:48 +0800
Subject: [PATCH v8 16/23] arm64: dts: qcom: sm8750-qrd: Enable S5KJN1
 camera sensor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2812;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=xOC56NRl1swihc22jIPckbzKy4vcXt7Gt8FEmMC2R54=;
 b=cPoY/bBNOmzEBaV/T3Miz+bzydrHZGfnOphrJE9a2Ljh71/lBsN4t1EU3geRwnfRd5OTqRdIH
 lwnQARdr1PPAJmct8k4QeCUnvvwyrnS2K6ZqfO2eIBx0h4E45fVVGt5
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0feca3 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=PZ7K5mRLkSf_sBiQP3sA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: pZeYC6BlvWp9r6GBbEzpGDTcTb_S1Eou
X-Proofpoint-ORIG-GUID: pZeYC6BlvWp9r6GBbEzpGDTcTb_S1Eou
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX87YHGEdMV62B
 D+mx1EntpoIW9L/nLQYlea8JPzzwO6I6jirQtCUdHyR01Wl0NJLRrh1HCSTz0bbCNN6UwxV2Z34
 c2bhPsJGKOhMRcoIdECTu4NNp6SUmqA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX4AHCcIgITpgj
 XVVR6jCrmtpESe9k4lEbIiaHZJG5AWCAg96hQEg0DPfTYRs/FHi4HE4y6+cMOQ6qpj7C4BO1GtP
 OLdaxjKWfpDt6mvOmXk3zDGTl0NyYgk5GttAlfzBtaV+gFUFzFfn2UW0SUTLQgi1XJ+2shOpFDh
 vm7FFLjb1hJTXTjOveocdMp9tVkhdV9XDzDhi28ibdD1nrSk7x3DElZB1//e0ml6PZ/D4ZdOGp0
 s17P7tquSpuIry8EXqt0tnbRjYgWyUvlcFHs0ckkRzshs50Z2HwzftMe2/1vix3WVuC6xdVYXbG
 MBEVl+vv94hQLLV2Gh+ocX08hvRekKRz+PzIqGk31D1bd4I5fXyWaI5Frckdsp6IQJPaZ9W/JQo
 oAHBHVEiPPzN0W/RO+W8RIfSihUur5QMMfL42h9V63xcn1OxKNYsGXuciIp3DeJJ+wg5qzjJ5Nh
 niRfzEZcwpVaUp08yOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020213_282711_32C10555 
X-CRM114-Status: GOOD (  13.06  )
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

Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 QRD board. The S5KJN1
camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
connects to CSIPHY3 over a 4-lane D-PHY link.

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750-qrd.dts | 71 +++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
index 75927e1f7b9ab0316781c64dbcc82d3394c414f6..020652e2b892e5dffaf79bffa139c1f997256f7d 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
@@ -7,6 +7,7 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8750.dtsi"
 #include "pm8010.dtsi"
@@ -858,6 +859,69 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy3_in_port {
+	camss_csiphy3_in_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy3_out_ep>;
+	};
+};
+
+&cci1 {
+	status = "okay";
+};
+
+&cci1_i2c0 {
+	camera@56 {
+		compatible = "samsung,s5kjn1";
+		reg = <0x56>;
+
+		reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		vdda-supply = <&vreg_l4m_2p8>;
+		vddd-supply = <&vreg_l2m_1p056>;
+		vddio-supply = <&vreg_l5m_1p8>;
+
+		port {
+			s5kjn1_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <700000000>;
+				remote-endpoint = <&csiphy3_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy3 {
+	vdda-0p9-supply = <&vreg_l1f_0p88>;
+	vdda-1p2-supply = <&vreg_l3g_1p2>;
+
+	status = "okay";
+};
+
+&csiphy3_in_port {
+	csiphy3_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn1_out_ep>;
+	};
+};
+
+&csiphy3_out_port {
+	csiphy3_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy3_in_ep>;
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -1081,6 +1145,13 @@ &tlmm {
 	/* reserved for secure world */
 	gpio-reserved-ranges = <36 4>, <74 1>;
 
+	cam3_reset_default: cam3-reset-default-state {
+		pins = "gpio109";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	sdc2_card_det_n: sd-card-det-n-state {
 		pins = "gpio55";
 		function = "gpio";

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
