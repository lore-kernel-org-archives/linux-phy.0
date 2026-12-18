Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D8F606A31D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KoqAtm30;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=USpvin4X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SQB3oViQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zmXgsTYeEs/AdPDlfBOnNnT5qpFMgDRkECGlv3ixz04=; b=KoqAtm30kdk0tJcC6lVKouNJzB
	/dyOzKVHotg95JYKNPSG6RomidTV/csPgVEB3AQIHj9b1PAdfidfySHYddpysppfpX+tjU/iB92WB
	Lqzwpwwp+3khVyoanzBeTk+Vvac9RnHCJRT9KnyAs/Id7K0OxwOS26negHhPbBl5QWO+hUi7Uc/f9
	TOub3PIrup46E3/IjqsU7zGDSnSdOUpmWMfHBuXQn8xYYsm/TWJtutnck2aKAsS3lxqV21XovK0ng
	BkBxvcImHGXc6IIB5ezVN6XCgQ7inuCEVB4ZuY/1rWlqX60NGQlF6/HarSfbVo4Tq0FQbOicl9Vpg
	yTrRfMuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAQ-00000001HuZ-2COU;
	Fri, 18 Dec 2026 06:10:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAN-00000001Ht5-1Nba
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:08 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bEsI938516
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=; b=USpvin4XYgj49xmD
	0nnAAG8w0PRNtoz7HOq6cTrZpQsUNGyrLWa/eX2rluF6OF/USSVXM+T9GIgOacPh
	NgPQ0IlanQMkDl46Flr4+2+0q3stjWD+grwxWrZZpSPTckp3lKEgbM7Ey0fKRBir
	R1mDz2ypAjacypcc/8m8bZeHWsfHYR0PTfN644xqwkZW/BnlNAKgAenPiIdyjhdb
	S/sWZh0Xv9g+CNBS07pSeZOUch1bEA0yDcZSy87mcc2iNbcV5NPtBtRmJOViGb+J
	1j1NFhMvCDbN1h6HqDc+6hYa+JucEOdghqH2AsdGbdaLjfB+RW5OF5n3not8+etL
	U2VhfQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58tmj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso80680985a.1
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574206; x=1798179006; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=;
        b=SQB3oViQXorZAoObEj0E/8Rr8XIWp+cI+hKw//NpP2s5oPbMM3D+Qh6XxGjmmWwhBp
         zHXo9QlYJZRvkush39COynpTaxCyckDzCm+d0+dxh+F7SbAMAxGUG5QalvZtdZk1OVeA
         eZhR5SvH5bvG2r3ilPEgttx7d/qv1dhHhzRvVd0kPT7pIBerEgLjKpgk8IYvl+H595P+
         k9UtkRPI7xr1jDwttNtDz/+Yjh4yCrw5MoVkkGSggyvslRj5gLCZCtl7XuxICq+XUFPY
         QrFZCUOl7ZZrGwX2MLX2Nz/h9SHnsKO/vLrC5ycjUsCvHTW1qMLVKYSHlMVp7VF4RF1d
         ec9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574206; x=1798179006;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=;
        b=T44OE1e/DC0y60EFc1HSiOCPj+J4xZfQHliDbUc+ez9mP8AijwFXfx+6VgsP4n2Zfm
         lREgur59q1dHsqpHWGSf5s9LDxjo7toNyKG87WuDY438PCGncOe/ibBxLUUlABV+frd4
         IL3PItI7gf3RtuFA5OuXaR4UgKGwkz4+DO5PJit4qoVF3ERaEQsKmiXcXXxQ7uaSX7/z
         Ohzn6nqVtIJ8sckVPS4ObJrKKov6E5GycwAcHER4qQOcRfZaZgaIlqv/S1j9OraIQ1PB
         ksUEglpYQW0Sq27oz1QAaqRItpxBGZIIiNbbZLoZtb4bupg8466AAhovJlRWyLt8jZXu
         FPvg==
X-Forwarded-Encrypted: i=1; AL+hErFfg/ZVeEc83J4FDhVm+E80vw4I5mLni0Ifk+YiYY+ArejWSx+47AutO5AWoe8ZXjwYed+wwfTwqbk=@lists.infradead.org
X-Gm-Message-State: AB4q+uG9fTDjirW7Z5h+Kknq5AE6urRJ57AmJQZm2hnGoxzIjusAehnZ
	W5LmCrL+LO4H18yp7Ww2DTFAaBNfX8vAxrBnteeZqmv3p0JAczKUIOikUldsepGIWpd/5+RjDrF
	A88AJ3gkUV+7wTn+BSk3x/el3ns3VsNq3ch2+5KRcUDkv0mAZq9UjBADgNktH029MJEOF
X-Gm-Gg: AZFdTZeJ2ekrx1RBg8CEaVh2HHTi4lMuurvIYyFqA9giCkBOyHg3QW40mAi4R6s5Mg/
	SD7r6Dd4V1RtID1DfaIjdZUH6jK7B3NicoTWdawPA/N9gW8eSn9f/DHiF1NGtvs3l8gfhgYoVgk
	3Eo6FwVV5KTts0oiGPT6Gpg1+HhaTv5XKg2KbFk482Z1Q5hFHvoAulPhFOtDaSF6n4J2ZKjIevQ
	MG1lC4wWQ+D7Tte4B8XY4KAqClMPpvGv2OJODn9nUOKb0+BQcOz3QJsfikrT0Wg6ZqlrTukdVTx
	BqK35uU8/RKuRsrKSF+Idg+VnmNrrdqtQ/JuKOeksavpR9of3sBqIVPPDU3P/vMmMkMS8M0pmm3
	GkcRovd9VZen8/U5NkMCeWUy7A71FsMq3wGiH94RpCSOoFOz4IBdzIZgnm47m6TaBv11/4UBZAr
	oxfY0zwlUT+DZO1pOK7x1x6bF2PjeUaOnjdzU+QNx9Vg3NNrDD8gjd4dcMoVN0wx+R+4Tjtjhu
X-Received: by 2002:a05:620a:458f:b0:949:2fca:4a82 with SMTP id af79cd13be357-94e6df0d4e9mr1183443985a.32.1797574205725;
        Thu, 17 Dec 2026 22:10:05 -0800 (PST)
X-Received: by 2002:a05:620a:458f:b0:949:2fca:4a82 with SMTP id af79cd13be357-94e6df0d4e9mr1183441585a.32.1797574205147;
        Thu, 17 Dec 2026 22:10:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:32 +0200
Subject: [PATCH v4 11/17] phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4867;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vY8shyDv79/kwJgshvroZlB0828cfq0+gvU9sEMbWHU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4hR5xWVYRU49fOpx72iDCqJTtr5PiAjtsuI
 f2KGcWRZpaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIQAKCRCLPIo+Aiko
 1fiVCACXGOctwT0KXnABkvhK90hkAmlUsps5LwtpcD4/1OSA1Ev3Fc1b+v6E7iCtDFK+KUig0z4
 m3kUjQ7/1KVGZuVdNOf9txyyQ9t5/DgSNdmPzsD9sJvvbUTlFjtn9G6za37VXQSb4SFcn20G+zM
 IkUPcOTu8wuj/uly7lM9o1qs2lOeC4XwCrsC10XKZs54Qqd8XispBo+MjEYVbAdiW/UmBm2VGBH
 c/QhJlIa6Yw/CYT0HywXBYGpPfDhEMODtiOzEwIyPsQh+1UU+dicAgOp8JD+1eqrY32uraTPAiD
 Afax8Cd9Z5Fu4SY3KbD4no5LxMDrbwW4Q6oQEB6TQijtpuG0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxUNhPIPu4gLG
 /RCMAPqgjJwZdabdrTbJu5gblU2PTqyQg+qOb6A2uE0r3hBoZ1o37qNaAWr/VFqpmPUOpwm+KMb
 FNDCGKsrbxKjXxNYg37/qtoCPm0elG8KX6Ch8AZApS0dSySvWAM5dfyeVBC9kbxBtTlC11M+Gyz
 4fRzeu3SCvQrmO5qIpPn4XB7RU9pJX9ZqQKRoB1C4evUOBUfOWlHNZcMCWXg4/FgVCaogx4Mo9+
 +ChtoVMJrmJs8ZZDjOjM/UC189gqsFKO7LHXkAZ/8zan/LFWVMQOGbK0cuuGphc9Cb7z26BbbYv
 2KV7dQ57wxjmTqPJGX+JaU0wXDovLrNxppCMg1SNHdVvUT2j+hlXUsnVsOpWCskEy2+FtixnCeU
 agGiMVmCW5e5i+zH0xWblPmqQ/MRuhuVuz2KrOx70GWDZ+rwkZnoRKy6aUIoxMQUjzHfPgYLPuC
 qW/VNZ3MmM47hRuVBqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX80pgPhqKc35y
 toRrTO247sFaEr7jLcufyaA/YJYv1IaetbNeg2o2e49V17TRhavnWmsO1GBZrAiyIWBZZnpiXXw
 Kjyhy6R3eWCSp4XCGYcHWBYLwWNKfB8=
X-Proofpoint-ORIG-GUID: vOa_REJ3adjcioz4Ug_WwrxYWnyK6YPE
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ce3e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=-gC3t1Fo2FXkLmGSf_YA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: vOa_REJ3adjcioz4Ug_WwrxYWnyK6YPE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221007_785468_22A4E665 
X-CRM114-Status: GOOD (  21.65  )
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

The MSM8974 DWC3 wrapper embeds the same generation of QSCRATCH
controlled Synopsys 28nm HS PHY as IPQ806x, but the driver only knows
the IPQ806x variants, so on MSM8974 the controller runs on whatever
PHY state the bootloader left behind.

Add the qcom,msm8974-usb-phy-hs compatible with its own init sequence,
following the vendor kernel. Unlike the IPQ806x one, it must not
overwrite the whole PHY_CTRL register, as the power-on values of the
reference frequency selection straps have to be preserved. Only enable
the UTMI clock, release the active-low DP/DM MPM clamp, signal VBUS
valid towards the link and disable retention, then program the
SoC-specific PHY tuning parameters.

The reference of the MSM8974 HS PHY is the CXO, which runs at a fixed
rate, so set the reference rate only when the platform data specifies
one.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 61 ++++++++++++++++++++++++++---
 1 file changed, 55 insertions(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 1a0531d5edb8..352b9fa29ab0 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -17,6 +17,7 @@
 #define HSUSB_PHY_CTRL_REG		(0x10)
 
 /* PHY_CTRL_REG */
+#define HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N	BIT(26)
 #define HSUSB_CTRL_DMSEHV_CLAMP		BIT(24)
 #define HSUSB_CTRL_USB2_SUSPEND		BIT(23)
 #define HSUSB_CTRL_UTMI_CLK_EN		BIT(21)
@@ -30,6 +31,9 @@
 #define HSUSB_CTRL_RETENABLEN		BIT(1)
 #define HSUSB_CTRL_POR			BIT(0)
 
+#define HSUSB_PARAMETER_OVERRIDE_X_REG	(0x14)
+#define HSUSB_PARAMETER_OVERRIDE_X_MASK	GENMASK(25, 0)
+
 /* QSCRATCH_GENERAL_CFG */
 #define HSUSB_GCFG_XHCI_REV		BIT(2)
 
@@ -115,6 +119,12 @@
 #define LATCH_SLEEP				40
 #define LATCH_TIMEOUT				100
 
+struct phy_drvdata {
+	struct phy_ops	ops;
+	u32		clk_rate;
+	u32		hs_tune_val;
+};
+
 struct usb_phy {
 	void __iomem		*base;
 	struct device		*dev;
@@ -123,11 +133,7 @@ struct usb_phy {
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
-};
-
-struct phy_drvdata {
-	struct phy_ops	ops;
-	u32		clk_rate;
+	const struct phy_drvdata *drvdata;
 };
 
 /**
@@ -298,6 +304,36 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 	return 0;
 }
 
+static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	int ret;
+	u32 val;
+
+	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	if (ret)
+		return ret;
+
+	ret = clk_prepare_enable(phy_dwc3->ref_clk);
+	if (ret) {
+		clk_disable_unprepare(phy_dwc3->xo_clk);
+		return ret;
+	}
+
+	/* Keep the power-on reference frequency selection straps */
+	val = readl(phy_dwc3->base + HSUSB_PHY_CTRL_REG);
+	val |= HSUSB_CTRL_UTMI_CLK_EN | HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N |
+	       HSUSB_CTRL_UTMI_OTG_VBUS_VALID | HSUSB_CTRL_RETENABLEN;
+	writel(val, phy_dwc3->base + HSUSB_PHY_CTRL_REG);
+	usleep_range(2000, 2200);
+
+	usb_phy_write_readback(phy_dwc3, HSUSB_PARAMETER_OVERRIDE_X_REG,
+			       HSUSB_PARAMETER_OVERRIDE_X_MASK,
+			       phy_dwc3->drvdata->hs_tune_val);
+
+	return 0;
+}
+
 static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
@@ -462,6 +498,15 @@ static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
 	.clk_rate = 60000000,
 };
 
+static const struct phy_drvdata qcom_msm8974_usb_hs_drvdata = {
+	.ops = {
+		.init		= qcom_msm8974_usb_hs_phy_init,
+		.exit		= qcom_ipq806x_usb_hs_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.hs_tune_val = 0x00d191a4,
+};
+
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 	.ops = {
 		.init		= qcom_ipq806x_usb_ss_phy_init,
@@ -476,6 +521,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_hs_drvdata },
 	{ .compatible = "qcom,ipq806x-usb-phy-ss",
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-hs",
+	  .data = &qcom_msm8974_usb_hs_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);
@@ -494,6 +541,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	data = of_device_get_match_data(&pdev->dev);
+	phy_dwc3->drvdata = data;
 
 	phy_dwc3->dev = &pdev->dev;
 
@@ -514,7 +562,8 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return PTR_ERR(phy_dwc3->ref_clk);
 	}
 
-	clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
+	if (data->clk_rate)
+		clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
 
 	phy_dwc3->xo_clk = devm_clk_get_optional(phy_dwc3->dev, "xo");
 	if (IS_ERR(phy_dwc3->xo_clk))

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
