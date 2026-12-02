Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627A4606A6BA
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XCN52RsF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTxSPn79;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XyzcpJxQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pz7iOkUcKsoB74XULGi1/FDrmi87Z3sofSFzoZ6zs6A=; b=XCN52RsF0Nd204NO4YjL+yyiP+
	VSAUrWJrMYCN/GGCptH4pTxV7NSAuEYNYhT8V5ZEvBaT2+5gdLIASbqwHYNAmCcCqYt4SUB1X+STS
	H76uItpMulxUcmX5ygGzblnXbAM/p+CbBp1yk2jkPAAnthP5yjxTFjJJLMPj39b/X+um7VV3fNrEL
	PwQw01C1a1bdin8oKGqN3ULdfRvwK3KQKBWQeQ6qE65nLo+SHDRHVsBH9OnvuWMDGx4H6iSjFll65
	6DtSAJ5fGwIT0E0G98dAIOjtR/K94CFUQ9w9OvgXYTa1Px9PlGjsovlpDiOmrB7VMvkMz4wKe/TQ+
	q+R4CBBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAM-0000000Azhs-0aGL;
	Wed, 02 Dec 2026 10:02:22 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAJ-0000000Azg4-13yD
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:02:20 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pG4J3829926
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=; b=YTxSPn79CArjX/9e
	RnGjB5qiMLVkkgsFfDxrww5GeLGczu7D/G8w7SZs39CZKcizizCmEhShrivB1Dae
	nYVGRu4ogXTxsvx8J2Sot5vg1cGagAeCDiDZVGqURGnRZycsZLOd12hoqXRyRvYk
	2FV1a9DTowGSkKHc9udLQiJoMpEVyoxP1pJrRRBijukZuFnxDeAaYYrGLheNWHk7
	7jfYTtQClyZ3eBqL2EsP1fCW7kIjhIAfnxzizGflXkJ+b+09k3SxR0/M3+3nZws6
	ccW1+yew+ZJNNSmZ8j9lD/n/iHVg7wfEWTL2aYTWnPxc8B2RaSCCxSTaZNFOR6vX
	9wQPKQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jxc8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:02:18 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92106c98714so241403066d6.3
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205737; x=1796810537; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
        b=XyzcpJxQTIP6BE0a97Dt50YTHggRutqZj5SB+OKBGayJn7tVAMnCmU3iobqpOxVQAc
         px6/Br8n2rm8LLQ3nUVPcpq2it88t0VgSoHTmGDkrJJFU1o58kihqHkl7eh2Ga7mwmE/
         MutIz+/XWhWeh/m98FY2s5jC6HoJF4ejumJY+zXl+9XRcBG7XCuG578Mx2mbiXfiswsA
         fWhRPLlkELuvzaaLOIOvtJ9otZtOILEb3SDYvN0EPgNzDCdES2PUQghl38qcsn/GRLiA
         M0KsXNqXqF6Por7jUH10BsTPmTGf4fh78RUX1nBnG7gG51jUcC/fy6jGcoyOjrB5LF+Y
         Nefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205737; x=1796810537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
        b=dSYkZquJ0tufxdx3+ws0OXNQXIcL4hFNxib37/oPmTOvjttyKw3CBCt9duzr1CQYu2
         kn7YldfnyXjyb2/OqQbfIU+ReLUcoZuJOore/USnB+70eBMZ7WBWaCttvErv7Yn63QZJ
         PN2AUlwInbn0vf3alhUs4jh0GgWiECarDayqw/VwkDCzXpDiFXVn5eg5sScdgEOE1p0c
         c6vX3s9el5CB8y0EYA0c+CX/gqGUGl9zcbFS8bptckX3HHq4ZVC9njjaKCXKLi0UvEdy
         gjExqBbNfPaq9ljIYZDzgFkljqAAjVI1FRVwWPCByx5dT5m1lpUCFNyeF1+CJ6iSthZt
         PkMQ==
X-Gm-Message-State: APuU4Z//4fo8QYptGFj6lYJhQbtOooj0+OaLLSb7RVQJlgapbqsEKLdc
	sGwwhsPml+rrhelU1sFsVTxamZugzOFo6hnZy3T/3xGP1ebJ8ZWhj5rH7fZfujYJwB75Sij1nR5
	Ezb5bScB9OIcHdvX2bTIADOzv+mpUcUMnp5uiYEuGBbp/XC+sHpCodWrWwxl0Ao+ado3l
X-Gm-Gg: AZFdTZfserd18uQZg68dYNML9bVSzGfDUGEyBH1MTzdx5hVptFdmHuKGxH8RnUv2dBT
	BjdwsVlXCHl/NgA8I/50hgRJc0GNe3+tft3yoE8DcS/2baDcNKcRR2vVB227j/q5IqzptrEmIq9
	wGwvP+l/OjXqeSRZZKwNYX29fZ9uWAd/A+cPSG93lc50FKwdaDlITOO8ueeSz14dc8Hb7N9XO4H
	ldDOr4GwxCSvm/iILvrtDUK2ndRJtFXQnn7IBH+9BqcdzxHwmd45qGZvH8MSpDG9njd0CtVw9tx
	NxxzH0h95dgXfXmptVJE2Wg4jeba5BJNlgwuNc/rwKGxKgbVQ/cX8t9095JZqP9CJDWOY8e0AgY
	lA0C1lo0ROyOg06pRTgAtrm9LzQVhb4EDk2sUlmJyaT51hCE7fGuvfg3wPR/x158Y5d2vd+GElI
	+YxMFj85l2n9KkmLf5yRHhMRKfNgitbeguO+vP1bUEFA==
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr768868346d6.50.1796205737443;
        Wed, 02 Dec 2026 02:02:17 -0800 (PST)
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr768867566d6.50.1796205736878;
        Wed, 02 Dec 2026 02:02:16 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:16 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:49 +0800
Subject: [PATCH v8 17/23] arm64: dts: qcom: sm8750-mtp: Enable S5KJN1
 camera sensor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-17-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2630;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ydDbbVc2OcV3d79MHnzt/4TrRY/6XS54que98UReiFM=;
 b=4uPs46QF9+8W4LsmOIrRmQoCYM9uy1JifIBh+o2/I3lkGVaA+xPh2ItRNHB/xjgtwy9PEiDyS
 rSrUcl1UXANBMzlB62LsMhZC62RuxVsd0r7MqmG/858FXUnvAXNr3TQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: Y6SKEJih02Xu8iEfJQxu-suS6fDxO0Fe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8pc4ZltCkWC6
 L4ozNn0G3AUzpDjFnjg78gfbbbm9hZOiGwLxONV7gMKGhlKHxAeoMzhsL6h36ZmF+buHkqAtLBt
 +QBxEXTnIg8PbJXaSHg0NT4CzN2rNk8=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fecaa cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=2P3Xd4wR9g5NvcxdGpwA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: Y6SKEJih02Xu8iEfJQxu-suS6fDxO0Fe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXxXwU6M6n9bl6
 BC+ZSzbFQ92PRpsQRfA3/ipKOctmBhdA2Bjx1CGPJzWMO+5pEcLVZ7I2UIlIViBT3zaVXioGno+
 QEsRZ0/fDt+resrpEdVoSNuPLQF2O0u8vGAAjQjbSVnUGUvBx5PXr1O05Y7Wp4GhVpQPnMUZwO4
 uXCs/2HKZvi9v0HdugUq7D5lMCBFmYbnyzBCCAsBefQwDQ2ucSypa2/UKe+d5OLe7h7mimVgcFv
 lIurDvgevCZ0NHEIj2SBIeFd0folvrxlveaeIvO/RPjVjBOFWZTjn0MFjGyw6niBkN4MbfVK8pr
 E6QetxUI0xjaKgnMZpLqjllxknVgdA5VoSmi/G/X2+VLsSW6/c97378EFtfsrghjZtXziLpOUJX
 Zgzg0N0ayG++AtwoARADMC0m5/yZv09UBg54g5kgXE7qRsPYybyr71ck+oiqL1ztOnBz/7fDchv
 IJKSB1gYgBYSvMV3+bw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020219_423771_8FD837B5 
X-CRM114-Status: GOOD (  12.62  )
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

Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 MTP board. The S5KJN1
camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
connects to CSIPHY3 over a 4-lane D-PHY link.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts | 71 +++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
index 64bc1cec612efaef39ae1f567cc92fae12217233..9934c6510eb217417663600fe1862ba755b0800a 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
@@ -7,6 +7,7 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8750.dtsi"
 #include "pm8010.dtsi"
@@ -935,6 +936,69 @@ vreg_l7n_3p3: ldo7 {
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
@@ -1327,6 +1391,13 @@ sw-ctrl-pins {
 		};
 	};
 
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
