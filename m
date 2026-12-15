Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752BB606A322
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q7PakOxx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvGIRZec;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMs9YI/a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1h3Cw3sXfbK9DdQx0ApRVzihLYBjPOe3QfLo8m/4dh0=; b=q7PakOxx+RtuUvH0unUMLFDEa2
	n6z+TFLITNIyZsjwTTf+88nTx3tMd0ntv4kC2PMXIhs3dCbWVBaMAYKqYA52UwNhcroc9XfuXf0lF
	cyIL1ROUbZzk2FELafWqAArdEXMuCVO+ElFsPtxnf2yNus/H6yMvp2wVXS84ty0MN1/guFlejW8bZ
	C5/uVoiWM4aojpeaIJeoBZBiG6J5RoppIIFlSI1IWfoRRS0as1UQX1Go+fLo1a7WIK1P//9tlvXmo
	2RELxzxRaYGjUApm49Uu7qRD7AMIZpysuOtleI2tLLgeh62wIbC93Q1gIIt1UFnWImdXH4YMbxh86
	iPhcH5yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7k-0000000BFdK-0F4P;
	Tue, 15 Dec 2026 17:15:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7T-0000000BFZb-1lC8
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:24 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwVSb604367
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NnFalApsB617wgmQR5juv1TbNx9AcZ14fnX3i7zhbM8=; b=FvGIRZecHVs0XsJ6
	m93OE1QYzyuxNTifnJgTavHvd7Ub51oX68ewV7wIoimRTdLMmbf5w+oelhK83rJ8
	Qw2DvwD5U5oP64X/9oQ4GNFJL+PLOjrrSQCZf+ntipQE3N8+lN32qUewmjavQ3s9
	86f3QL3cU7x9cD29i/QcMeaZAEBDwy/qV/LenhZDt6s4WcbeldwH+SrbWTREh/SP
	7341l0XFATeb4P+Q+AEdqm4kDuFqrgRGQu5an7n6+1ztBgt0yTy9x+/GkHGMGBLA
	MtwSStBStzHrxikw8NE2/w8CuUAPtbIO7HhtamzxJpDdxclglaIeZC7cQ6oJ3Nny
	6cTZhg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53gr7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:18 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db196d1845so650628137.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354918; x=1797959718; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnFalApsB617wgmQR5juv1TbNx9AcZ14fnX3i7zhbM8=;
        b=gMs9YI/asAW3j1hdCUXHurrYcoeEiXy/7+/+Z+x0C2qQ2tqOOcoBM/BF/72SthUSqQ
         CY3DM6PuGE1qaNhjqrzxyMYICfEXEBXaj+U05LroLshZk5aZ6U/+L9wnAO15HMoe3Hpk
         Uv4aDZmh6SdYevHzH534tOwNNtSPlMOUg0kz6AxDWci9rEzeR3wcMs+8Vycnjco5pj9J
         cCNr2O8AuJT6f1TKsjqfFsCsaSGNsBvnTFHIFKiIGnHdkjhD/OdaRgH7Ql5B9mT7u3q+
         IchgvyFkAAgLle72dZgdCz1ojxh0VIDcct8ZiLWv1wZn8JACbcEhZloUKRDD0KfxFp90
         GIkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354918; x=1797959718;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NnFalApsB617wgmQR5juv1TbNx9AcZ14fnX3i7zhbM8=;
        b=h6khyG6GYwmDPLx/sVuXCtNFVSUjjdOBdNThEZJ8h2CC3wWqBCY9iUlysc+Jvhzxiw
         pcJPAo3TGO1xrgyM9OljmElmUB4dTHthJ8fV4o/lojidsHscW6O7sJWvBkEQtXQFXJv4
         W4nY1LwW47wE5JXiaQg9mO9yXrVYXSo08leDBNnpruWlThTVv+w4ggE088FtYBW1ApRJ
         gEOURKETuXjm1ne3x6OE/XLUgXtMNH8ZBoytNmglEPduO+4qDgPgtzABRHp029EjMUk5
         5B74TflAg9dOZB7XK+KclQV61PGukQWelrvgbe2yblawlDWcsgJ4+ggDvNGw2UavpIdF
         r6Bg==
X-Forwarded-Encrypted: i=1; AL+hErHjMt+8y/xTH5AyFCxKknX2XGx3oRCC6ldPqVCLGIOrcuEfojYbSQLUhz9O/WmNfyYcqtI2jApO2UQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uGZMKCrEICH7EqLevtkz9+lIG7ZnwM7/qqpIFENOEL5QxtriZeM
	Ftb0w+ewsdSAtrbbEWPbJNmGYJXbR3ubr5k70VAMuALu72G3KwCSRWbcqV43hTRcjTeHRwpoCay
	DyQSvFrgeF54VZGsi3StBT72QkA8N0OHKduP89SFUFGcB4W1ZGmk/KM2PAogDOHzdrJuy
X-Gm-Gg: AZFdTZcagsBz4QgjuzqDUEfIXK1iR2ZOtNhr6j4IevJ0i1RwQU6Sh+FYs1bgGqGV34Q
	p6/yzr6e8tMwljBUWzoT1MQTRmFvsAbPMVKafeGMsErH8c6ABpvhXbS4HqrF5f6IlFLitZRghFx
	CHcifDNNK3jsP8enP0XcQqB6IXGTOm3vn+UiDpDuHZvx9x+BTEm8BxjsGVfYuvzd8pK/XG5XBmm
	IX/hVKNFo/tBlVSIdU2On9sqGQsRCMI71qkLTpcMAMlMm6l5C4LgTZhBuDe9pcSyBYS1f5GYMHS
	zcN0W1Bj6m0tVd5xwgRqu+7uF7FvLQ2qpdHr1sm80DOQtl7SdQUiru2HHuRF9e7ghRbl3hGcYMQ
	tfr2G8kEPq8TxeX5sbWQxrDWcA84i8WL8UjS8IInwR1myan1sTC1YNmYh6F9PK1YFxPGAPBzl5q
	u/wFfPFws749d/zsyjP1pT02tb2JF/tPWWLX3f/zxKrb9MIPlmepC5q2kVV9wKAXiBd08j+j/P
X-Received: by 2002:a05:6102:fa1:b0:7db:1584:498b with SMTP id ada2fe7eead31-7dbd0373f2emr56631137.34.1797354917613;
        Tue, 15 Dec 2026 09:15:17 -0800 (PST)
X-Received: by 2002:a05:6102:fa1:b0:7db:1584:498b with SMTP id ada2fe7eead31-7dbd0373f2emr56608137.34.1797354917060;
        Tue, 15 Dec 2026 09:15:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:51 +0200
Subject: [PATCH v2 13/14] ARM: dts: qcom: msm8974: add the USB3 controller
 and its PHYs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3588;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sF/x+3IKMUnXSO6RV6vALFogHKSGDpJmjhvucTyIfog=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWJqp3dSiS9i842zUCR367xx3kI2Yxggagkr
 E4YlwgXRiOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1iQAKCRCLPIo+Aiko
 1d5LB/9xo503j+eFHSLizMCtvERv2xV5XvMrmQBFXv/tdbQfR2h793X0Umx3uos9x6xP8LB/6l/
 qPZUZtH7C3GnL6jjtiX6jickuTfmP63uPGUE3NzneK5kzxeseJ4JzfEp9tRvXRtZWZMPG0sdYVr
 C2HZrbBPZllnqUr+vKzdvR9bzYdd7Vd9KbqwWpbk5itTKMZ5oiAmqVoiB/lGnRu48T7mBF1WDx5
 4sT4fCEshLzi/RkoE4QzrD03+PQlA9vbpyejiG9Ci34cgqcfZFvmUYWxkCidnWsFv7RwBKcR57x
 Z3qep17Ra2UEXeY8rg45d1FgAQxlA+lDxCWmIBv6orOadGi8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2175a6 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=QnswvV2fMJ7hIk_PukEA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXzvHgs/lbHtqc
 P/PZaaCec8DdVmpfOU9ZQIVdceBA5BXlDK4Zvavjxh+YtwFXTKnhMVkezCVkDPz22eTJDnIJSR0
 o3scowGAgGskFr5/aVOvYhautyDLhMN86Gli35tvHd0gFGMij+Xu2g+K9PqjFYF3Pd0CoGjEu8U
 gUqrboG7xDxvntCKK1pZQMOe/znVn3QfZzXDfGkGwgfTk7+3Ag39XVb3bmYScj/oCd2cAHvsvTc
 dGW2lqYfp3jDDccnbPFjkHjSBvUIooV+yih8GmuQq5y4z/93zxQXRmnNTPhJIdpBYBtap8pL1Pd
 Lp3jJz6HL/gJGpSyZe5hln52/sesQEMpKgecckfc+3PNdkAtahiHN1w3hzOGD8Js4CA6IZkJ8mc
 frS5IZB5XcbLNLsmYNo1/LzZGWkvvjSVAbAegWL4dwaBgt3ekj1UaRz1+IIn48OBkKjYib6cimP
 2a7v57AzJh0iLZzNAZw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXyYqy0acAUAzR
 K2XudNJg+lFHFm/FH7suzTaJPmYfN1Ls/1OPsDNWi5wqrYu/GJw1EBh6pSYIxSmva3+7vXSLji+
 eOvynVOsjtotF1WILHYoocdNa4yG6/M=
X-Proofpoint-ORIG-GUID: mgT7UXWyFsHa5IEEEt64hYPUW2fqs2f4
X-Proofpoint-GUID: mgT7UXWyFsHa5IEEEt64hYPUW2fqs2f4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091522_010434_E6BAB87B 
X-CRM114-Status: GOOD (  15.01  )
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
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 65 ++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..f427c92eebb0 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -714,6 +714,71 @@ blsp2_i2c6: i2c@f9968000 {
 			#size-cells = <0>;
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
+			#phy-cells = <0>;
+
+			qcom,rx-eq = <3>;
+			qcom,tx-deamp-3_5db = <22>;
+
+			status = "disabled";
+		};
+
 		usb: usb@f9a55000 {
 			compatible = "qcom,ci-hdrc";
 			reg = <0xf9a55000 0x200>,

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
