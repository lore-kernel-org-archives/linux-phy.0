Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49496606A32E
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KX09Eqej;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ETPIeadi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KG+v5TeM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MBh9TicsOrNAy0lcOLNpoJRvrYCRgunsEFnwabb02g4=; b=KX09Eqej3J6t8DZzuXVngvOv9V
	sUQG+m5mpF82LrNBaYKDVUoowe4JBMY9x8CW4eHWmTiqEn0lJvFsKzInJFKbnHRCHjBCJ68dN7F6s
	ZmgfHtqATfwyFmcbev0zuUv5evAj3UlLYz7T3PX4382L+h9nhGi6xPRTpmfi8FLWu8lM99udSnCL6
	J34eqYQBzBSZz5Q5rXGhdB6Aj8KhduFnx5UC6RW3eJGVAxXQss3nVQC5FfMwcezc61f1TsDDq3kXU
	7MrYMk7RkYlzA1Ry9DK/C/GuEiZ3dTY23XfSIt80PKEiefj/yS9IAXtCq/wiJxi6SO6f/4CtqA3SX
	1btqsMbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAY-00000001Hyg-3yNA;
	Fri, 18 Dec 2026 06:10:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAV-00000001Hwj-017g
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:17 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bS7f392673
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=; b=ETPIeadiBB5vta8K
	hL9VMVKURYX1FQCiZyp5dOh2GTNZqg9Ma4n0e/Z9OVVj1NTBho6Ctl/9g4VXywnw
	/sD5QNx5jeBaeggAj0cHUp9f7maRJkK+FeOlwjRuOtx2gC5iWG2fP1BwwBIVA6Q4
	7L4x6DCxhBy/mgADEgwo7T/SRcHKf5Djy3j01J8LA+3KOBi6UrGE3RMz0hVUQPTF
	mZlFm0OveqgWM3N0NxO2a2WBicg6U+LqVb/jhqpHRWiLEAUw+c6CkUtGWY+UsamV
	MnasuuV+Kb49GfADGCKmiBV3PYlRU3b18RQEsRfwiEKMHGAcFOd/d/nVSUgeVli5
	zsBgzw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5ht4x7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:14 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923f6e829e3so23275396d6.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574213; x=1798179013; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=;
        b=KG+v5TeMGPSof2AATG8YnNxmGkypJbOCRDoAGKb1Bq9l/hxto7k6a7+JSEcggdUmlB
         mJvtSmY8bgBfZdohy6Y1mu7rPHNc+lUdkQID2i+W8jH2CUse0rBCEuM0/fZ6n+xYtFMQ
         4Z2VBQ3HBBSzsCJ1DasqLQPeSxinZj5/DEN2Jfmxq46YlnV4GtT3SyH3WpxNl4wkp58w
         rjeM5ludXVZToipvY0S2fMqnYMTAd0yxDvZN0927cY1vIo//BFHL3PYpkIBK1GJR0kEj
         KON5qujZoK2U+0oKwlLWKQAp2M3x4Wa9123QZeIpKFzr58ZHza+L6RSdZ8YWa15hhH/0
         8tGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574213; x=1798179013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=;
        b=lR8lLPiblNKPhANksv8+oSeKMNDFV8tbh+FWBop4+gy1xtcLgR16Mp5BtIUc5hreDh
         d717pTkba2Dfgqm5fAq3iFTBEG+itnznhBQ52Tk3p5ob2RvLmQlYphAhPVUasqPQ53+/
         EYz5SD3A3LBJMsWeJVtj4faUkqQzZKO9JxIC/pYDLWLhPWj6JU+Fca13k3v/BRztMSoe
         MesGWPFVfUbYmTqLp04vIUpIwcd0FrpcOeESp12G4Z+Xnk9T0s7ZnP1T4f8cxqDQZRkp
         JxAViroeuA5s6gVIDXQILsh/3QFeCS9zQGXSK5WBV+l0HUJVYAdYSSgumUXHQpBbovj6
         v1jA==
X-Forwarded-Encrypted: i=1; AL+hErHUqADicOMrBJxC2voS+xWvqPhKIaA8nnW/qd3RzXjEyydh30YGYAz0/M6kwpTMHEXi5VQ5iLME6yc=@lists.infradead.org
X-Gm-Message-State: AB4q+uHubi/JLB4RoOIuRiy0EKsml10NNCfYhybg3welFhdbEAE1333n
	oINjrCHGz92+45lXshidVjrNOdRPIbpQIaZ3DFHb/qJgnjJFk5Q/+Fjpd0fAJug0KSM+f7e+cK7
	h/cMVUQFaz9B/ZII8jZBMiq0pWbigIX1q++7locPTpKjG+1OsGqR9r2uHxixtFgsqxA2p
X-Gm-Gg: AZFdTZfB8W+TXN0AbC8TUkeKaNF7OR/oRZc3tr6CmHL+XJFBVrn1xiwCwwBJE9OlQOL
	MDDlZjEnPzDbpuho3p81+778ZkhAd3fxTbRH8TtGHh4SMNBgQtf75lBU5aKF40v+MtYIWj4PvAm
	fMy3wx4JYHiALiLN4tuJqV3dfAhVTidfpeiMjyJPiqQ2/LZ2laLuQur6iMfF8FPm9yPUUWScXSb
	4ptKzr5YR/yFQsYWvZrAligNAIY0bGolglCvvcbdL5zBes+WeddOgg5UV9VMI67RrCfBzO6wXc9
	toC3e4jOFD7svP6j6Mq6YTdnZLvF+ik9kMZIpHj30yg6b8/UDKgRWu5gC+GCItu4EEZmlO/yU+s
	nvUWS0odNT+NiXEJ4sz3E2Epj0wcoYRBIkbqO05tCG7UKo9srhR6VVV7B1fSnLrLTE1d9SgV+X3
	zGrONy/wA5XEUfEQSo3lK5J/cbynAbH78s/S8GqT0v5MASrD2ogpXuIQLoudUXRoBa3paHRDQb
X-Received: by 2002:a05:6214:85c6:20b0:924:56b8:ae57 with SMTP id 6a1803df08f44-92456b8b3c5mr52731766d6.35.1797574213332;
        Thu, 17 Dec 2026 22:10:13 -0800 (PST)
X-Received: by 2002:a05:6214:85c6:20b0:924:56b8:ae57 with SMTP id 6a1803df08f44-92456b8b3c5mr52731276d6.35.1797574212626;
        Thu, 17 Dec 2026 22:10:12 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:36 +0200
Subject: [PATCH v4 15/17] phy: qcom-ipq806x-usb: enable the MSM8974 PHY
 register clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-15-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5158;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=XT28CjGyDdV41oO+C0GyGGBvhtPbr/bsmg1SkzT8Dnk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4jkVP0mnys6ZuHrv3sc2mLnE+HHWdH1+lEn
 faf1rI6n12JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIwAKCRCLPIo+Aiko
 1QyaCACIQ5EJUwcjb98VLCcgM6LIgCbmjX7/dyegSmgdz+jF8jHRomDIJ5FzboU9Wp6rs4lW+1t
 y+QVrPteMHRHgb03tSMgvIGi6qPBjbRLXmGSdgrd7+09N8dW6YOEb90amQp97gpvmWJPR05vqWX
 tPbMI0QwBu96s9GQadhy+jWvnB/Or9ecI9uVBDoEa9igPUKXLwlHhTqvDwh/v8i8W7IFP3eCS60
 +u6t1P/y52sTOPLE3ceBxxV258LVF1ISooUSiKMS5gBEXtC+vQMj3Tr7Pwtay1Got1/y3uNCpfq
 Knd8T+Vtkh7zcTdz6+NsrdOZWJM+5PBquqhoAd3jgZIl+v8y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24ce46 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=j2z6W0jMeAudpi1D-KcA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: 2U_GSkTqsZPJ-WzPtkdkRWwU5PRFbHhO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxe8rS8IGvSmu
 l7rMNSbNnEWsI1G8Yu8rS64TnW7Zhdf1PZ36D7VbQ/eYPpAFuwslKYE4ua3mnXHadK8sKSJGjMY
 ylj1GoIuM+JvnjdXBcfdj3TTYEqw2JLX8gczxirzV6OpvHTFu/iA+aikev2TdS01czJ5DO0iDli
 PlwZilfvIeuR7QHy3Wn5WjTuIDprHc/MDM9aon17zCtxjCoFcOHvbo3oWx+EQPS7nf8vAlIrsHT
 hFhQPf/dyH9IhOdVSATq2aovTBWl3U4FX1mL7CX3A0VI7ke4Xh+Mg4ZkNZhfN/IDLHvqxIkXD+p
 ZcWvdIcCLhUZKGD0bucGuM/0+tyaVr2HgYpjYjVHuZj42dVPrhuFBlLKHr8pAgcSbJSB8yfUYJL
 pj/xUlYEndkXo4GvBikaMRta2KRhyCRX3QLC1T9+xHe/IbB1gxgEHadS98Z8JNt2RZi/HFn0fFX
 qF8yeTaMSVPXRslaOoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX0yzqjLCHQSA8
 6hpSPyKGgwMrgckO0fxrODFj98Y8UbQtgBsBpauuLqhoenQh/07GDEDDH2ITJRz3esR9CPTqszJ
 yNxtO+4wPafPvVTZsCC9OtBe+nFou5k=
X-Proofpoint-GUID: 2U_GSkTqsZPJ-WzPtkdkRWwU5PRFbHhO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221015_056381_952AE66F 
X-CRM114-Status: GOOD (  19.44  )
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

The MSM8974 PHY registers live in the QSCRATCH block of the DWC3
wrapper, which is clocked by the USB30 master clock. The PHY driver
accesses them in its init and exit callbacks without holding that
clock, relying on the controller to keep it running. Once the
controller is suspended and has gated its clocks, the PHY registers
cannot be accessed.

Get the optional "core" clock and enable it around the PHY register
accesses only. Outside of them the PHYs run from their reference
clocks and supplies, so holding the 125MHz master clock for the whole
time the PHY is initialized would only keep the controller from
gating it while suspended. IPQ806x does not describe such a clock and
is not affected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 57 ++++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 9 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e4098e2a02d1..762ca2ba79f2 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -127,6 +127,7 @@ struct phy_drvdata {
 struct usb_phy {
 	void __iomem		*base;
 	struct device		*dev;
+	struct clk		*core_clk;
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
 	struct regulator_bulk_data *supplies;
@@ -301,6 +302,12 @@ static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
+	if (ret) {
+		qcom_ipq806x_usb_phy_disable(phy_dwc3);
+		return ret;
+	}
+
 	/*
 	 * HSPHY Initialization: Enable UTMI clock, select 19.2MHz fsel
 	 * enable clamping, and disable RETENTION (power-on default is ENABLED)
@@ -321,6 +328,8 @@ static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
 	/* Disable (bypass) VBUS and ID filters */
 	writel(HSUSB_GCFG_XHCI_REV, phy_dwc3->base + QSCRATCH_GENERAL_CFG);
 
+	clk_disable_unprepare(phy_dwc3->core_clk);
+
 	return 0;
 }
 
@@ -343,6 +352,12 @@ static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
+	if (ret) {
+		qcom_ipq806x_usb_phy_disable(phy_dwc3);
+		return ret;
+	}
+
 	/* Keep the power-on reference frequency selection straps */
 	val = readl(phy_dwc3->base + HSUSB_PHY_CTRL_REG);
 	val |= HSUSB_CTRL_UTMI_CLK_EN | HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N |
@@ -354,13 +369,13 @@ static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
 			       HSUSB_PARAMETER_OVERRIDE_X_MASK,
 			       phy_dwc3->drvdata->hs_tune_val);
 
+	clk_disable_unprepare(phy_dwc3->core_clk);
+
 	return 0;
 }
 
-static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
+static void qcom_ipq806x_usb_ss_phy_power_down(struct usb_phy *phy_dwc3)
 {
-	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
-
 	/* Sequence to put SSPHY in low power state:
 	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
 	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
@@ -373,6 +388,20 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
 			       SSUSB_CTRL_TEST_POWERDOWN,
 			       SSUSB_CTRL_TEST_POWERDOWN);
+}
+
+static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	int ret;
+
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
+	if (ret)
+		return ret;
+
+	qcom_ipq806x_usb_ss_phy_power_down(phy_dwc3);
+
+	clk_disable_unprepare(phy_dwc3->core_clk);
 
 	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
@@ -389,15 +418,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = reset_control_assert(phy_dwc3->reset);
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
 	if (ret)
 		goto err_disable;
 
+	ret = reset_control_assert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable_core;
+
 	usleep_range(1000, 1200);
 
 	ret = reset_control_deassert(phy_dwc3->reset);
 	if (ret)
-		goto err_disable;
+		goto err_disable_core;
 
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
@@ -508,13 +541,14 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 			       phy_dwc3->drvdata->param_ctrl1_mask,
 			       data);
 
+	clk_disable_unprepare(phy_dwc3->core_clk);
+
 	return 0;
 
 err_phy_trans:
-	qcom_ipq806x_usb_ss_phy_exit(phy);
-
-	return ret;
-
+	qcom_ipq806x_usb_ss_phy_power_down(phy_dwc3);
+err_disable_core:
+	clk_disable_unprepare(phy_dwc3->core_clk);
 err_disable:
 	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
@@ -621,6 +655,11 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
+	phy_dwc3->core_clk = devm_clk_get_optional(phy_dwc3->dev, "core");
+	if (IS_ERR(phy_dwc3->core_clk))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->core_clk),
+				     "cannot get core clock\n");
+
 	phy_dwc3->ref_clk = devm_clk_get(phy_dwc3->dev, "ref");
 	if (IS_ERR(phy_dwc3->ref_clk)) {
 		dev_dbg(phy_dwc3->dev, "cannot get reference clock\n");

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
