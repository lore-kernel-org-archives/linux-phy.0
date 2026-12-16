Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25683606A31D
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F1Yr/yvy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2YnQmtH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGfgVoaE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1MInIWyXe//xEqtRuU7K0C/qL4VNZ/Qb8V2zX9rVPMA=; b=F1Yr/yvy60N/UhNQUcN9Q01EdI
	j3lVfaht0wT8lQAM88utYnQqZr4xKbor8kGmVXq5sQ81wf0QYpNuR1pl/x13wD3rGAzRF4+7PeeMV
	JctAhvM3O4VJrP2K8yAac71YHOwOqwJ6svBNIEj7O9SNP8Kem7IlTKbOnRD34KW3w/MmbQ5/Ng4wP
	/O0/sIah0km6SPeLh4Dy1jm2YFZRDpGyziQ00dAAapv+Gfb8v1k16Tvgs7mimKDszi1hH/1yuQh41
	9EdH6tjQ3DapMOasnoTdXdro6q/bybbg5Qq8tAFAhdIp6frukS1jjd4/7ISSqEmVcBNh3ae/XCsd1
	YE3jWb8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcrG-0000000BwZn-3fyV;
	Wed, 16 Dec 2026 00:27:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcrE-0000000BwYc-0DSF
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:27:01 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGr9p2376153
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=; b=R2YnQmtH3p6FJrpT
	qCdEqhzvlxdB8mNfRBHIpS9pXjvpRosBBZ20t230nOBNNqMKYhwikKmgj2ah88tT
	2O8gyWbYgooJxfOpfBlax1Byiq8TSCBEsmuhVwhJKz7OzmOu53+s/M6x+qeTQpN5
	PL/4SsKILfSTyQrCwMh9szFhUz8uH3mK6BerB92cZXp1i9Yk+uSZuEgRo5bIjWS0
	PdGZhbhdDR2OTqPSQyOWuy0X+ygadOoBwdjsRKnzInG1t2oBniC5aa8Ip+xv3hsC
	rLK1iEemIXSP+LL11nSW06A0l/mKq9xouEBD0ZoS7+MmQ8CagR401xN58Na4bFB8
	d1tWzg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f1323-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:59 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9241fd763feso27004816d6.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380818; x=1797985618; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=;
        b=OGfgVoaElTIgQz+mHcZEOk5p97PvNhd8UUcZvVh4HZZLg1tfhXMZjAdU/wyudyUGwv
         A+Lb9O4l9CgDcrYmE07FBDHEsrjctZVjEGD6StiE2ZZnTXMHhkzjwinX1wMX3VM8Q43b
         Md0JtnSaaRzdOywBpScO2nAB5lPN18SkXH9VeQaawMuSUk/SqAFf6CQaQtRYADkLLZT/
         EA1teI1YtFB9+cDYLjzBSd/6ZcpNbzomWBBgRJk98HUDpGsmWhYfdgLAhopJDQVDr0iZ
         5yA4UxDAcmC1X7zhV4aYVq7iE9vRdvQr2DQ4laortyr9yxDYmlP9UnjofD1d86itbYq7
         BVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380818; x=1797985618;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=;
        b=rcqHMxA6ZiG6s7s6wCyKHq+HtZaIXK5gNiDC0EZOy7IWmt923Nf9wRN86svsnD6T/I
         Sv4o1edkqdhlbkpXWr/JBuO4AuCesL0PUJ1EotNWXhmvqbBhfv47Gh45ytYAFvppzcgM
         UTqNipn9GmsZngwDVH+Dhg+KwxmM3tYkKuiJVkqh2IgZ2Hiv6YdirTXwWbQJizwPS7V4
         j6U+EJwdE2GB2Hca/lgNT4cJlq3Ob7RT4sT6E6eUsaGG6m2cQ+UnQNAhXzs/Ov2oQPB+
         15mRBC1vH88IirH5NDrIHkkl7YhW0jmg7ZJRSxrVCf8pKUZ+OQOHZJyLq3Aq5ZZJTl7L
         Iw/g==
X-Forwarded-Encrypted: i=1; AL+hErFE91I6wPrdPfdpSXHtLUd81sgaiqE8j/YO7wYV0Revrf+Pf13Xf8RAKqj3UMd8aDTHuS8b00//RgU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFJU8yPmPQ/dajos42sutfOXyMOzOnauomY4BojUbmkPnHVuWue
	12Up6IYrROq5XcJrvlWvKY2diMX0EdwljDdwQ/5K60Tl+98nRJo2qYpo5QJHWTCtSmalv3UaKEx
	rQuHiW74eCvM9JRZjJlPwYtW+1KFEbp89+Sv0H/LNVowWZ5x48fKPglssmXFsah5x+I06
X-Gm-Gg: AZFdTZfpkB8c7kP9JmKeaA1Rwo96Y8ZgPqrIGeTu1pclNDnCTb+eb6Z9r7cemyG0uwK
	PBLG47sqcO2G5z5sU8ZiKeFdm+3m4LJLclZWz+tb12MXMEeh6mUZPxuyspbIuBObz7atuP5FJqx
	gEGyL4uTLDy+2cgqgKvqGpb4ZI3mvH1jsNYC/Ts332Yim0TcR1fmF+/jMXvEDX+T9XpOm26xXG8
	UkvjfVPM123XXxxknu2tl6f8KoTY2uzVcWaE9P2+Tg+m3UgR1P3qQZgv5VZFDJFKMP8xunTaOYu
	r556c+raKUai80BktCMgY1pnzhJkjUh8WwL5z9UuYX4ooVD0iRQLCa2PIBk6lfy8obBCYR3LW2Q
	iYnfcY33jp8mReV7RMH9mrEBv0OUfbmb7bi2REtGX6HqdLJDPj81/ARhiAqYXE4Zf24MrWE4C8F
	ezHJPcQ1jA5p+CELhISNan7w+VdIgFFsvloJUZZROws2AVWzkzbhnHP2ODBfieM7UKsEXfMufE
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr20250701cf.25.1797380818265;
        Tue, 15 Dec 2026 16:26:58 -0800 (PST)
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr20250361cf.25.1797380817802;
        Tue, 15 Dec 2026 16:26:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:24 +0200
Subject: [PATCH v3 17/18] ARM: dts: qcom: msm8974: add the USB3 controller
 and its PHYs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3713;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=N9MHP/z+g/E2xmT3yQNpZpAaqQELM1EtOQjZj/cmffI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdquLBjfO56MtTHUMmNsUa6SrnJq50DHdAnG2
 Q89xAVsRp+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHargAKCRCLPIo+Aiko
 1SC8B/99STxxvPBKvZFXRDS36z1xu0FtjarMjLjVvZ1xcAeNpfRoAziEc+fDCQpiRcq6ufa8dXq
 Du2azK88EZgA6OMjl8q+Wp0+ZxG9v00AK9E9wjVec2k7KsRYqbS+E+AoxkEBLFUItRmqnZY8s2r
 Xr26b7zhh6tyoKMO/nEOEnt1lH3JdjY1EdzK1dqhMnY1kRoXXQUbSzWwMdjk2WYsZenVnKRiwR9
 t60bK1q7Yle++taSZ4nHAtftZtogD8bVJTHQHK9dl3zz/NmLgz8tU36V4RssN6O3RMliw+mQYor
 UbVjL4rO3v+frUelRxC+RDX5Vk4iuxg7KtB9YiOn8vplGyGs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: AOFsjnbX9V7ZsnYW6hw0XW-41-Xf9UO2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX/CBdfxRxL+UY
 yEvqqJidbGrP/zylbfpvpkv7mLp62KBLUtF+EQEOvKeW1hKCrXVdITIqpTiwOXoC4JrvdC8t21R
 y917Zo/DD+vi7IWlfRNA6dnYr0dvWn5h33tyoD+2gsW9y3WqZWcbLQ5V8oSy4MnyAEVZ7uRUA4a
 DZFd6QkIQquMwhkWWStew5iywsrhM+bvQZrirFLUARqJ4qljZ6lSSVtqEe79zz89CRZwFd6DoOi
 p/X1kpOHeJ2/7Yyb7AFrkQHm2f/oDBMN1zpnVHr5DPrm9T6vs8b2tZ09Qrbb0tji8QUjoWzAMLh
 MOVg7R0qBvxEP1JGsHkW1QIrXvfV1G20pJ5MdSjIwkXpqx1bWspRNIHWR5z5w/GWfvBHD/eDwT2
 +JT8jFOve5VdCM1MAw/Oa3uAIN4JVf/lFnF+WIlZQkxh//G6MtsJC2QoufmtIkNXyV8dho95hQI
 A/vKvW5dRQYXcpzvG0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX9o2s+bqnccO0
 ZVri7eMeFxNMsYdAsyjyOm2yXL1O7EgqmhPQi3FXVXRb20K+ODe/0XeDtdj1FHAk23Gvgbn9IU2
 1XD42LU9+tbMzL5APZVvmQ0k2HWgdkw=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dad3 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=QnswvV2fMJ7hIk_PukEA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: AOFsjnbX9V7ZsnYW6hw0XW-41-Xf9UO2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162700_102311_514EF5BB 
X-CRM114-Status: GOOD (  14.93  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
Qualcomm wrapper - is not described, so boards can only use the two
ChipIdea controllers.

Describe the wrapper and the DWC3 core together with both of its
QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
SuperSpeed PHY at qscratch + 0x30.
The HS PHY reference is the 60 MHz mock UTMI clock plus an RPM vote
keeping the XO alive; the SS PHY takes its reference from the pads,
driven by the PMIC differential XO buffer (diff_clk), matching the
ref_clk the vendor kernel hands to the DWC3 wrapper. There is no USB30
GDSC on this SoC; the controller and PHYs run from VDD_CX, which the
vendor kernel keeps at the nominal corner while USB is active.

Like on IPQ806x, the PHY nodes overlap the QSCRATCH region of the
wrapper. They cannot be children of the flattened DWC3 node, whose
child nodes describe the USB devices behind it.

Both PHYs must be described and initialized even for high-speed-only
use: leaving the SS PHY dead does not just cap the speed, it confuses
the upstream-facing state machine of at least the TUSB8040A hub on the
APQ8074 dragonboard, which then connects but never answers enumeration
in any speed configuration.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 67 ++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..bc90520d5247 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -497,6 +497,73 @@ saw3: power-manager@f90b9000 {
 			reg = <0xf90b9000 0x1000>, <0xf9009000 0x1000>;
 		};
 
+		usb3: usb@f9200000 {
+			compatible = "qcom,msm8974-dwc3", "qcom,snps-dwc3";
+			reg = <0xf9200000 0xfc000>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 180 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 133 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "dwc_usb3",
+					  "pwr_event",
+					  "hs_phy_irq";
+			clocks = <&gcc GCC_SYS_NOC_USB3_AXI_CLK>,
+				 <&gcc GCC_USB30_MASTER_CLK>,
+				 <&gcc GCC_USB30_SLEEP_CLK>,
+				 <&gcc GCC_USB30_MOCK_UTMI_CLK>;
+			clock-names = "cfg_noc",
+				      "core",
+				      "sleep",
+				      "mock_utmi";
+			assigned-clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
+					  <&gcc GCC_USB30_MASTER_CLK>;
+			assigned-clock-rates = <60000000>, <125000000>;
+			resets = <&gcc GCC_USB_30_BCR>;
+
+			power-domains = <&rpmpd MSM8974_VDDCX>;
+			required-opps = <&rpmpd_opp_nom>;
+
+			phys = <&usb3_hs_phy>,
+			       <&usb3_ss_phy>;
+			phy-names = "usb2-phy",
+				    "usb3-phy";
+
+			snps,dis_u2_susphy_quirk;
+			snps,dis_enblslpm_quirk;
+
+			status = "disabled";
+		};
+
+		usb3_hs_phy: phy@f92f8800 {
+			compatible = "qcom,msm8974-usb-phy-hs";
+			reg = <0xf92f8800 0x30>;
+			clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
+				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "ref",
+				      "xo";
+
+			#phy-cells = <0>;
+
+			status = "disabled";
+		};
+
+		usb3_ss_phy: phy@f92f8830 {
+			compatible = "qcom,msm8974-usb-phy-ss";
+			reg = <0xf92f8830 0x30>;
+			clocks = <&gcc GCC_USB30_MASTER_CLK>,
+				 <&rpmcc RPM_SMD_DIFF_CLK>;
+			clock-names = "ref",
+				      "xo";
+
+			resets = <&gcc GCC_USB3_PHY_BCR>;
+
+			#phy-cells = <0>;
+
+			qcom,rx-eq = <3>;
+			qcom,tx-deamp-3_5db = <22>;
+
+			status = "disabled";
+		};
+
 		sdhc_1: mmc@f9824900 {
 			compatible = "qcom,msm8974-sdhci", "qcom,sdhci-msm-v4";
 			reg = <0xf9824900 0x11c>, <0xf9824000 0x800>;

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
