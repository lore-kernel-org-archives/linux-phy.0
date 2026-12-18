Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636C7606A333
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HnnJ96r8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lwBCsrsr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LlUZXfcB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3i8LOUkWIHUI5fHmmpOtrUAh+S5zugvrvpbKRSHG7Lc=; b=HnnJ96r8cmNCgViPuywkoYoIOr
	nz3Ao715LQk9sDB3YQ552gvS2e7Gd1Cjb1KmqU2bdO0SMFXHWMdLnRWev8d2KuQl6imAYHtBhzgvI
	dE/ktb3ee3n2RPqmnayGtnEmC3C/OtM9KkuN7fIL24azw+4hybmijzvQ/ugMS8Zug8YftP0Et2C60
	MfegGvOFMjg27ySZUm0b9F7ByV0rS4a1fFNnrXsEtghm2YWPZixeT/j3DVYZg5PU3/omfSs7/QP6T
	+Snx2pKXb7ft2zKqYkDwI4DvuQKrvqfQ9HS6062jxLS+0ULx2FgcvDrkwl9OKVum/MX4SnlnqC1jj
	iSqQRDrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAZ-00000001Hyr-0UMh;
	Fri, 18 Dec 2026 06:10:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAV-00000001Hwz-3hrJ
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:17 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bNrQ2597895
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=; b=lwBCsrsrnNOz8qim
	KkQ8LW/NWr4S3/tR27Ru47ukGcC6RbgPd25Jlhv/R6sK+82cRzwiqowznp+P1uC4
	b5/m8KuGuZizh11QZKdiWaTD7IVqSS/tCdXSkfrJteIuNp5ut9HbQQxRSpAmEcpe
	gi4gC8BMfBrC8/Ko+9bFa7gDsis2DmKuz1PR/nu+z1r6fpjMUvYzQAkeADgDUPvD
	v2qr8r3hgPpksVPHY2wseoi4TAZQMKSa/+VeCIOFyA8S/RJ9n3i1u2xz8Gp5OE5O
	FO6KVKilBr5smb+BOJ54AkrJ1W+57+BeR2anxIOKEPvZ3/vpXkItTToYXayqCPX/
	8TVKZw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunvc0g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:15 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921e4a71d6cso22393326d6.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574214; x=1798179014; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=;
        b=LlUZXfcBspXRi6ZRS6PraOfq1KPZ/lB+fju7n0tdrfzNyI9We+tfWAD0q+urX+BBJo
         OkyfDiaGewifM2+q+CBJLnQpdCP9hJBNLjdhD3fCdRX1HSG4g08CykCia8xP8MdwJsMO
         ciUENxcOFpDMtnRK/BkPc+qThFWNR8duGsiCHXHyZIuewVhEyxeaj8LLPoTzmkNIeCGY
         zHe7EewaRY7ktay8dO1OVYTjjGEfcaUj34APL320GZ9b8jc4CLnCXvtCbIXsJrGZbhTP
         MZsCjESLKVaTp8c/RFX5RDaqgpqC6CJEoUWz4rHmi9Ee7E+Dlrq4O5VXj9W0vCBdPUVk
         NqDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574214; x=1798179014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=;
        b=EDQq40/ENgIuZJTUyOEImtSzDzpQ4AXJQ3AhCuI4vdjTTIq1FU1Mb4TKBRjE2grF+Q
         YCEGr38XYG4UM6e9e/shu125KgNE55Y+YAsv8Mnt2+UHaIRnmr+z8Q+yCzHQga4yRDxs
         +8tvu7mPYbWkyjpkwXv2rAhzB5ClE4IJgbsU/u951FLs3rykWXuNHMBBP5Ymi6c3Doby
         A/NWrM9ePd36MhJAM26vvSUk1CF9IYj7BZ1BzCKjWB6aijpn3+eR9ioVpPWsxddY+PCW
         fals4iI1DQkwY1RMB5/TbFdhDz7ig2OVvBTxwBcspTkXasL+ROcOEIrqdPmGhW83Wghl
         Ig2Q==
X-Forwarded-Encrypted: i=1; AL+hErG24ELE33WKQYqNyW8TCTdIP5UcmUsnt2MDcLlnxfeOIf6viWZPXC08GEa1C+USpTD3GpupOMQzmrk=@lists.infradead.org
X-Gm-Message-State: AB4q+uECygJh7ik6RXGk7vWMCsEB2te+SrL7u/vZoUa25JogSiNeoSRY
	HkRHRyS+fh00mEu2KQ6AJA2MfbkeXDVnkKEIHDTsuhty8dQCOscRXjPWwuP5ZTV9D2+MswnYrjc
	nkFUX0PCI747fkpi7I1ku8174/ODL9DIKHG38l1xkUII4b8bam3I8H2cJmyTtUhTIzmhK
X-Gm-Gg: AZFdTZddQZBgtFCYaeNoqz+oQ7brdDa3AgZyOX7WpG9MBcqRYAJvqwwhCgzXucP0IbO
	zTBlBOUH6fAHwJXddRPQ9QaY7wNRhAN2Qx7cef7Ar4841F9enPBa0i7RtVrRsIhtJxkL1Tec1oZ
	EWwD1yCtPa54E4kNjzkJ8QZQzvlo30uSiIv97ePwU/sZVhf77UAGQKpLFmklyXQdygyQ84t4i96
	ywSWkLiasL/RVAtM7i1viC4UUmAd4ErS6okVvU+rR3YXIwwXEjkCMno7vuXfPnKfUB8lFw9Qk2n
	I56F9TaHAzX/tFFvN/ye2PwMri6ygL677fhL3TdzUtyTSpi54+ioKNJfSKbaDpsngVBmhz8rgxS
	8gOfZEYKXhEmHcYVdxK3p/N1mP7E6weexrIDAmOQ+WbqlUqe97Pyq8q9+Ly5k3GrNx2xY6Fmozh
	1ED7ubKcb/Wu/FXYvzm6OUWp5/+EHZZ+WXVtE3UuEEW/qW3u3TMBOzOhXK09gUPyoKYypLZHMv
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88605556d6.32.1797574214373;
        Thu, 17 Dec 2026 22:10:14 -0800 (PST)
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88605296d6.32.1797574213946;
        Thu, 17 Dec 2026 22:10:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:37 +0200
Subject: [PATCH v4 16/17] ARM: dts: qcom: msm8974: add the USB3 controller
 and its PHYs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-16-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AUyLEdVOhB0QHDbCkgO3yQ/Oc3BnUB5F4dT8DCZXdVI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4kk62Xx07hrRmC7c3w8Umr7YM31NKzwDj1C
 jIEoSXDyVWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOJAAKCRCLPIo+Aiko
 1SwDB/0QFh4HW99860wZoRYYAr1csv/GqH1SupzTcOzatuI1gFqzWa68BpBJJk210TRQqU70mCg
 r50gkIcORCfrxWIMV6gsItaHaFgfO0o8Zd0Cy76CYTxjvut6j/wYi++ZnwVV/qzoVRUI19F68Hs
 B+39wMKiAV7I7en51+11rDqn32/IPcrhRDumhdExrAc3eAs7E/cpm+KpqNudFUxtpNsVcHv5965
 keKcvdWlFJyh6N67NY13ThQ1nSey2arrjRFIEaSeirKo5XiCWhhRMClyEtaGe+aAetUauA/88+l
 dxTqCm47OaLJKZjsyPAAxFGLHnbRO6Pj1M47p3nRll2a3SyL
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX5UDX7mfFM39l
 LvrMOlVeZLvmeOiMUHs+5RGKuLGBpkkElPwst/s+C3/JcjFLH7Hgbi1R4ARFJDUpyooeytFho81
 cIXTPl/UMrwZZ2J8c3C+OTbfZb/PSeY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX5bQGZBeUDU53
 aUlacLemlQreWT553Jgt1r7zWJHZ9u9Gms7qkpP/4leTFJAIHMNTuDh35DyCv1YFUmBNn2Xnsgw
 s7OnxAbvOO2mWhU7I4klx84zjS/+W3svwHEn/UT+221ZFnPG5SlYN8WSBcbJGnpnQfWf6ZJiMpg
 U0VMz+Gr95ZeLtQXFwt1HrsLp2SB6eXTRAizDNxPnCV0hyQl0DwNf1HGxfcHyqeqwDqfkc2/cYe
 B8BpPhpN1VctBPEwH80vmNsxE31Vy73dJQdLO2aJ0UrUS5OInG3ZrwIr0/NnFxGMeNGHkadG7QI
 jgjZ+tV7Aese+yjqTZQI4K5NhZV23LmVteuHJGOW+vHcmb0c0mZVjngKZKjVl/tIcuME9lZ2M5k
 h+t4iW9LaDb5EjoeCLZ0NlzO4WZjYqmXEOPCiXp+9SvMPHQtfuYi3+7HyRsx7uO1N8V6bwSZ9uB
 0bpFDAnLKuMAflAOmjw==
X-Proofpoint-GUID: UDOnEOIzQHDmL8Xv1aLSoNw4ZCLMzPuK
X-Proofpoint-ORIG-GUID: UDOnEOIzQHDmL8Xv1aLSoNw4ZCLMzPuK
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24ce47 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=QnswvV2fMJ7hIk_PukEA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221015_955052_E03C2334 
X-CRM114-Status: GOOD (  14.76  )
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

The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
Qualcomm wrapper - is not described, so boards can only use the two
ChipIdea controllers.

Describe the wrapper and the DWC3 core together with both of its
QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
SuperSpeed PHY at qscratch + 0x30.

Both PHYs get the USB30 master clock, which clocks their QSCRATCH
registers, and their reference clock: the HS PHY runs from the CXO,
kept alive by an RPM vote, the SS PHY takes its reference from the
pads, driven by the PMIC differential XO buffer (diff_clk), matching
the xo and ref_clk clocks the vendor kernel hands to the DWC3 wrapper.

There is no USB30 GDSC on this SoC; the controller and PHYs run from
VDD_CX, which the vendor kernel keeps at the nominal corner while USB
is active. Let the PHYs vote for it too, as they can stay powered
after the controller drops its vote on runtime suspend.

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
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 73 ++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..75ef02f2a675 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -497,6 +497,79 @@ saw3: power-manager@f90b9000 {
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
+			clocks = <&gcc GCC_USB30_MASTER_CLK>,
+				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "core",
+				      "ref";
+
+			power-domains = <&rpmpd MSM8974_VDDCX>;
+			required-opps = <&rpmpd_opp_nom>;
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
+			clock-names = "core",
+				      "ref";
+
+			resets = <&gcc GCC_USB3_PHY_BCR>;
+
+			power-domains = <&rpmpd MSM8974_VDDCX>;
+			required-opps = <&rpmpd_opp_nom>;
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
