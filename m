Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856E2606A338
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f665Zbda;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5cxYmfK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M9CaLLo2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4QhHc4Oehg7GbU1Exhn17VOjffFHeUEJ+BPHROYDhJo=; b=f665Zbda2hs+ezqPD8Pakq7imK
	npeo0ljggN2Rt6qBNueV+7vENtaPS1jXJO+JccYmASs3m12FquBV+3Jlu19twgSokKAxQ22jFj+ou
	Y1aEcZjGq/JzdHmg1CvequjwTkhe3MBBF9LPsnqKkeT5pM0XeSprgw3YazOflS5l01yhFE99TJoS2
	hDQTKlCwbR2gBB59IsxiXksPv8zyqvSHJAvwG167XKlfEH4/au36+9lhtkTLY+u1UNc3fgJau3rIX
	U8Zt8JmVsijhAEqXPUabNmMwjlqJ9UvHksRmuIVuoEP/hVlcqPHDAJGVNM/yX3fmdXS6Hjm4KNx6Q
	Y5l6S1Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcr7-0000000BwVe-1700;
	Wed, 16 Dec 2026 00:26:53 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcr5-0000000BwUZ-02dt
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:52 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGhja1982971
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=; b=n5cxYmfKI0U/b2PM
	J3yYla+4LTf08agtLIG44xExugR0vRoQKZGAaF9CxS8ntjhz+ANGX7BhOfJhN2J1
	jmEL58PNEBPnLAbSX7Ea8o4fMJDU3GOMz8sYcHe42V106l4F7oIc9XmkCKlMtJkk
	7nj/28FIZfVTvYFS3vaeYxJuBtbjPJssoOVMwDUR7uDuU14dWPcGtRlFHVm//QFP
	MCrE2deVCDDy0+Rv4QpBrELInNtzGkMUUh3VlLqqg7pZ0avT/Fij3dPgDHrWhEKz
	q5ScpXarVh7wZN0NU1VDWzL7FckB0S75Nm7ZYuYFerHS4mREVqZTHYi86z+iXw4W
	aNm3NA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0cfu4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:50 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8213ca4so13968501cf.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380810; x=1797985610; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=;
        b=M9CaLLo2WRBeX/3tqEixv1c7K1pQ1Cwjx/fvRIgO872fcYO07MgoYRczSZmsXpeCeN
         422YitU6NUYwe3CRfWTa3oVrG8cFi1j9slDMbI4CLWX5K9ae0VXu4sHswpdpqcyiXydX
         n4yeMw7VOwxyHVPjDpvtNTUAUFqrc2oZIivw5fWYzUPbxVl7AnnUvszhxV1xo48+rCoj
         sybMqJgvF+3Q6CXtAluPhI90gu7g6stiuBfsCB6I9a8DwV5AU4tCGhFZCBqyQavTKWLT
         dKxvq8GlNk+U2e2ZUtZdz2B0Cm+6F+28qwVRY/89aLZjiF5Svh89dgjTNtpMhv5H9fSS
         W07g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380810; x=1797985610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=;
        b=maKVl2MZ/MqnVz6M7T10rwlroDPAIHoMthDXNuUuWbdWJHAkcY3CwhtNPhq0Vh0nkX
         QKRd0nuZmo6+FdzA2phbJ6hcWBzW4DxOcmIEtZy7fPn6Bv14ocflmuXn6D4KxCoFkv2U
         zYEGd7t/CTIjYGY3/ITi36RNACwiJazHRXCaEkoDWZIRZLIEmybefmdrc7MzME2Zi+Wv
         U9v08av7Hb+lj6Cu/1rf4ufvRMFv/LF3K+iEW+bzjuQECIcaKro1Zyh8Io/6KtMPf6K+
         9AFih8FBipxVPt9mJ/70QKj8RnC28EHVygXpYNOYjo8OSAihd9ZZSX3QhyvA8IsVAhAz
         3AqQ==
X-Forwarded-Encrypted: i=1; AL+hErF3G0KcIEUVUIMXNzc5JWO4qcU19F5LDbnaqPzSAp6Mt9LqoR4Cl1MtiSjT8lu9Rz61tq4jeFezydo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFYBYHlj+/ZXyX1pODTZ3zTu7vIUhLg5wrTWMGDFb1/aW3WH60D
	FVMIraxPR5FHEfVUAKOHJEiqua19zLObD3hmsP0UGj949fn0gmJjjMoZlGKeMYu9DTTJAhVuzCm
	2xoNyGjlBfEmZV1jUKR1lif4/qEGmOD4V1qsuz1dTqknexiZjCpIzH34K1q28RbcKTxy0/Diiud
	bR
X-Gm-Gg: AZFdTZel+svfDVK0yKlH0qKhlq1ftJAKogUt3B7Q4owJW8zXo8F8L1K5QTEsujcyZTf
	uSv+gOn3JIGJK3dV2YbwYaNX6frJYfKcT0zR/g4V4nvFX2issYltEXUSX3zBcstXh20gJdJnzYz
	gQYfBVN3vMEIryqG/HnGQLRXS2ylDnbCU9PRLL/Mt4C/l2NniyAtZmc4/2rTg+mGuOFJoUTCtJw
	eEFEWGxOeMNAMkypBznHHgUn7NpiESxJN2mOBJT/oOTfexsjE8afFsutkgfq8zu0juR87H+hzcF
	XpOkvbUc1T/sTCq7wrH8i4F58ZFHmubafLvUaksTgFt755XAgx/WLYxovO43L06qFnj8ba1937Q
	ETJLWKRaoh0FsmyTvzSjKHkvyBpB1pren5zGEw/aoFJaQfUgZzGZ5zwYCuT4FMtQpkR3MbPD/fQ
	aC3IwVyzL8jaJbhXUL6NKhl8E1sw68eAM/82XwaCcRf9JP/uksHsxB1GuzH+YtsKQ0oqTojbL7
X-Received: by 2002:ac8:5d8b:0:b0:55e:af25:34fa with SMTP id d75a77b69052e-5603fd75a4cmr7259801cf.10.1797380809415;
        Tue, 15 Dec 2026 16:26:49 -0800 (PST)
X-Received: by 2002:ac8:5d8b:0:b0:55e:af25:34fa with SMTP id d75a77b69052e-5603fd75a4cmr7259441cf.10.1797380808753;
        Tue, 15 Dec 2026 16:26:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:20 +0200
Subject: [PATCH v3 13/18] phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-13-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AdrohAV2Gb0swVSDYbLUoz9/DqwUixTe5wOcD7TKKSE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqr7FGDwYLQiLUQAPvtLf/J6fXIVlWD8Ao4Y
 ha198TljnWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqwAKCRCLPIo+Aiko
 1SgYB/sGkYXZqPrp/oR2+fi9/F0lfbWMM6Q4r+AcaRY6sdnSWaW2I+LFR4qGJfpSEX20gHzoQ6a
 QqiWvLos86FOhYJq7fX36JD1/YuiA4vRDJAEVNz/rfX7GV7apav1XLZP47dG+Xnha2frf+nLbZf
 Ux8MMjFoM9YrdpiX5MX3Qdp5iHF/oQdvnwn6UmHcPzMyjOj+udW2ePwUcsGtJESsJrfF2+WldCZ
 05L7t7rEKLYaDg0q/vjxXhYD/MxFh8itdTKdONR0rc8P6wZIFt9UHyLWAFqD3BGyLMcGoc9YyLw
 YN/XTuYG014tnCwDE+OBFtZw909Xv/C6AU6tNWS8y3kBf/5C
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX41H027yuNgjT
 Aty5ewF4zeP5lfq2kQbp5nAfJkkpLkMG4dCbjPbrbyBS5/1RLErjf9UEmgDPnrXOgfoIFRyu4Vk
 t5g1XXPdDfz9g8/ixzFWYi0dotA3QpG3H5XjCdIYim2FtVdqsjffhHFtkazz3S+NFyDwGCsUwRg
 /3QmuA7W8kzYLnPadeBO8jZplGRh06GB46IyAEaBce9tm6UgxStUmaavc0GJ8v74ewLqQAiVN32
 VyDMyIaOO/TePG5o9qdZ/p1eo2JK+Atea6ki1dvRPr7XpTUCB+g4b0QeIJ/FjJajvmU4wqq2psC
 SjIVbIeJHiLfXCb9a/ryWIsrDCHp/msYvQZhzJ7I7CauNdb6tjE6kCGrvwIIE8MAHxGkJbYGSYd
 eNzPLtVi5z/XfhPrdzsN6JS4Tp/SHT60qfINvBDxs5yFBARfefezyLm4J90A2LNVlaWGnt49RUF
 drr1W79b41rk8FLxIsA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21daca cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=-gC3t1Fo2FXkLmGSf_YA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX18osDe4nJFvS
 sR7Baa7O4zTfQYYZBNbT+lB3rtwYOzj86dc0RtMLazpG1HbSBj47WrYQWxdwC1rDoelpVPMkMXL
 C25Rx5Kp26CXiQyvbEnOY5hFU1vDuKo=
X-Proofpoint-ORIG-GUID: 8JmrByby-FN7oFkWx9tjPDLxTm1OFpwS
X-Proofpoint-GUID: 8JmrByby-FN7oFkWx9tjPDLxTm1OFpwS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162651_058117_7DC37CDB 
X-CRM114-Status: GOOD (  21.64  )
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

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 59 ++++++++++++++++++++++++++---
 1 file changed, 54 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 1a0531d5edb8..762bd114c174 100644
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
@@ -462,6 +498,16 @@ static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
 	.clk_rate = 60000000,
 };
 
+static const struct phy_drvdata qcom_msm8974_usb_hs_drvdata = {
+	.ops = {
+		.init		= qcom_msm8974_usb_hs_phy_init,
+		.exit		= qcom_ipq806x_usb_hs_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.clk_rate = 60000000,
+	.hs_tune_val = 0x00d191a4,
+};
+
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 	.ops = {
 		.init		= qcom_ipq806x_usb_ss_phy_init,
@@ -476,6 +522,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_hs_drvdata },
 	{ .compatible = "qcom,ipq806x-usb-phy-ss",
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-hs",
+	  .data = &qcom_msm8974_usb_hs_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);
@@ -494,6 +542,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	data = of_device_get_match_data(&pdev->dev);
+	phy_dwc3->drvdata = data;
 
 	phy_dwc3->dev = &pdev->dev;
 

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
