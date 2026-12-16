Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D39606A31D
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PfJbkTI/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVEx4SlS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fznrj4q4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=THAy9l7jEHzLc4p0/Zz7wfogHyQfk5ffiEmVuYid518=; b=PfJbkTI/zL6ys0WMtC5mV7syoy
	3k5x0tyu8giv9Ui0lTy/MoodPYLamURZd74EaSyIh6NhmP1Gpq47Wq3YMwinVEXCNNM3Ml1SlP5S1
	VkEyb4/KXk+y99d3I3t/4SroQ+XobUwTGy5YqTJaU3pV/pU74uk2w2rOxi+GXUWtohy3dJ0LmTBMV
	QGwCvHEaCMGTIuNtT0XiM9G1FC6riGCHcnXL9WnJs7piIDoh1lTYnqyzVwO2YKmu8xIvgbbz1yD4K
	9BriybnpolAU30ggc97ch/bc2Slw//CS4WrG9jTEn+coH8OZZkdOTXx5E0glSgS9WvrPyS9RqvGUq
	nnBnr7FQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcrE-0000000BwYx-35kv;
	Wed, 16 Dec 2026 00:27:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcrB-0000000BwXY-0ulz
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:58 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGJ3W412734
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=; b=ZVEx4SlSlsrkre0s
	5GKnLPyzcOcfpMWjXr91UUzrjFsXTIQebmiY8lgjuZe0xlmPZLue7uoU6JFG7T5a
	uoDziMe5jN+TPkrAUcpGQQ8ur3j9J3yndwcr9YMD8OXPjNs23nN+Nqd4ylc4F62X
	7yvSuHgi0cQO97Ls4WB9lk15nSN8E7CvAeRCwcdPZGmoRvpgankdZrbCxG//vrJp
	sBtWsfTPo5MiOe6YfZR7Ok4C5QYoyCk6wKzs/GvFFtbNw4wcnJV+xavW7MY4/Yji
	ud2WLOVA9ekTqZmXPyBG8mcCZaV93eEURfb8ebUPm6pzda2auN3bX8DOGXnTqtVC
	eb+Tmg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn50x7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:56 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd762487so35774086d6.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380816; x=1797985616; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=;
        b=Fznrj4q4kmieOaX260dHAPDU1HgSeyczuWkqIXu7ISDKJtPfEx4Y7Y5+9Ofypc3uu2
         FvOEA2Dmn+UcupiQGC3QCD1bbLO7ch2fPaoNzs9f01dzgrBGBMOMlR1dCMCglHThzc+z
         fyX/lsSVAMbAhsYBTcVh32jsoJOjhmrHYildA2oWhMueIofqDIkEUIjd+TwMY60v35RT
         JYuIT9zi7OVUGAGWo80p9o8Q5ioEyqAhlLLQMEwl7aUxMys+vsGQ3KnuPHTCOxQFOLfj
         RtP/Lsmqs8ci1HSyZv8wQDAzHwuqPcLiCvv1uzShUFhLqUBAvwHwW3hF7GklYTkbXFyH
         Ntow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380816; x=1797985616;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=;
        b=FUNnOOprvFHPMMY7aX2viro39aqHVD1LufMBoXqS+hCRf6qwvgkkA9pH1ipdJHh4LD
         MI39oHD+QHwLevdh1Ow7BJ0bg+44xJsIQKaQCoSc1ANlZN+I5lLjKd8LQgG00HIkbhc7
         tPMME5/sJF8UYzWDsG0mFfYcmvv2nVmcFyBYJiDVFH2kNN72ekaKdOAOhZnvDTagyE0Z
         zXSXWR6XRqqpsPkqvljIdvrljg/+dxMfUAEjz1ehYQBOc5inuivMSsLzGfPjSKt6XsyN
         SdyfskRj/8z+DP1uJZPemGD1dgBNgYeYy3n6esPaHkkSnGlYB+t/aT25ZiFSZqdPE3kJ
         +mOw==
X-Forwarded-Encrypted: i=1; AL+hErH2t3pgV6d0+OTSiXxTY8Q/p149ITzrHWi1J3Q3/qprCjNHu7dj5xhypdstxZyKhoJ9Fw/pk/wSToA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFuPFb0K6Q3ge6rRO+QNZ7CreZ3K9b6mKBKYATpMecIzgNUPU/o
	Og4YLGpoe9RVLH1XIOzge900XgzR0p7rW9yPzlK4vIpJ3F1XW5Y1kyc+cenz1ZFRbxF9UaXBxNR
	9gkbhk9lUgEVOrrXtuvYZ+5m9r+/AcchD2VhXTg3mxM+HNhuA2DuC9sCvTg1Rp/ZH3VmW
X-Gm-Gg: AZFdTZc7/I3zkLBgy6EuTHEo5AzX4o931HMUxSTktwapxI6UevaloSuNB/+6z0smJSd
	9y5bgmu8UhHuejSBDc/VKa3GzF+vtjrLqfCSSu/AgOPaBIGhlIBgjntE6lwUMPVswrWeWuO8nCf
	9uCYDQ/EHayaBruLqekpu/hC5vA2SSXkNHjWsIJVupWgftxBGLFKBaTK4MIu8gMQ4kibdl1v9iq
	pkMusKo6CDccRpeMPBdf4z2z0JpdVlq2AKm2Jm2WvvaVEr6+NEy/Xh43Wv8Obj9K+wnggBOf5PS
	GoX12ewN1X46ECCE/Pa00pIRRuPn/E4JVZylNsEiNzOvfjePjCGrNlYeICIdVC45vi65USdydcg
	+o+fZpNdfe3oyRS6b3YO5P2j64mD1uF7RTiJ1q+LHDHhhvgaQpsBjb3sF2nHa8v4fGmgr2Lxl8e
	Gl9aDDn7LRymVPiLjwG4fZYLQA9C7A2pj4UJ6zmMf/wYXLyNlqFm0a/XZLbDjHcCIfsBSZgbGF
X-Received: by 2002:a05:622a:8d11:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-5603de22dfcmr16008441cf.73.1797380815541;
        Tue, 15 Dec 2026 16:26:55 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-5603de22dfcmr16008091cf.73.1797380814974;
        Tue, 15 Dec 2026 16:26:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:23 +0200
Subject: [PATCH v3 16/18] phy: qcom-ipq806x-usb: reset the MSM8974 SS PHY
 block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-16-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2508;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+YarUGdKemM27g/JgZxjYEY1u2S+vBAQOyJVes3tbWg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqt2peiETI2TSajBrcdcmQ3tH2SZHXlNGIiK
 ciTo6y5GJuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHarQAKCRCLPIo+Aiko
 1ShBCACy0bv9ew9RVdgk6GPuH2R3peSKVP0NtL83QNxDCrMBnvHuh6DLqSb1Cd52314o8RcjI9r
 5zObyD9/wu9FMBknitY0wcOnGtlNjBQsgSh9mNvelKZLuQxT3VfXH4UyzL8awWd4TrEW94F58e1
 drgKwAlnQkTRoli8UUkj6JP8XmT5XNyNoa840h4SC+Q4XKKXUDNC1nvw82QAeUsgg2DRSGZ9gLP
 vK8ryEXOlQNnNkCPaYzU0MfQkLshftvtyoAzwvKFIEYUU0qyoSF67ANQa68YgG3zGObs2e6HUUr
 52Z8lS3ITx428ixfnpDTlARgNLHklwnpdsK9+D2QuRRTPAVe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 1jB2TJJBoFCnsiCOkC7wuOwMfG7HLNO3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6TPAumwee+fx
 /FbMzVs0abhjoELHYCL/1LT9AV4wzBQOaeFP42XhPnVBw++nkaeIgIi745rsYpuf5hJqbp2bl26
 DBLjBIpFtAEiuRq971mZ8t/guk7q/uI=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21dad0 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=ey8lXQcqHXO8fs53NDQA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX7mg8yPAHv6hc
 GNLcVAEA4kz8Zv9x++lxlZ7hjG6npV1Hr9hoMR+IviTfYWoMhkWdwNYcbFBN9pD6LH6r2KO6Kpw
 a6rrqE9AW4/Yp2pDKYw+FxC5I9DWDNwLaCqnb44v+TKeD3B2c/JrVzmFsIwS5hYOqA7MTXe0EmK
 E9o/D4xqoSJi1ye+uGQVYu6fpejkmIKbzzDde8yIKUNGgAA06Py2FTvwhpugrCPOHmJzXpuvQUH
 EchWb5dustr6qFwZmPSCVW2iO/tpFcfm+MtMGq2Kherq1KFunFOg2qs25WjiSOpKfw06Vp46LVr
 VlE7t5oqTGjwoY9/sfhXW9bNGe9sxxR8IAPmhbKSO0tQGw+xnwYNRBLXzJHbrI5l7lk8S9eXgrI
 bGmttVTbPAgxuH4gywkHy3My9d3nt2ZVgprmMdDZNbEAF2mURocnHr3p6kGBNswTwNWji4VOyYL
 eAj5vlrh0Q9GV4TkYFA==
X-Proofpoint-ORIG-GUID: 1jB2TJJBoFCnsiCOkC7wuOwMfG7HLNO3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162657_264767_5ED945C6 
X-CRM114-Status: GOOD (  18.10  )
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

The MSM8974 SS PHY has a block reset in the GCC (GCC_USB3_PHY_BCR), in
addition to the PHY reset bit in the QSCRATCH control register. The
driver never asserts it, so the PHY starts from whatever state the
bootloader or a previous user left it in.

Pulse the optional PHY reset before initialising the SS PHY, as the
vendor kernel does with this reset on the related APQ8084 platform.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 7796cde9dbb7..4316f270d363 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -8,6 +8,7 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
+#include <linux/reset.h>
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/mfd/syscon.h>
@@ -128,6 +129,7 @@ struct usb_phy {
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
 	struct regulator_bulk_data *supplies;
+	struct reset_control	*reset;
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
@@ -386,6 +388,16 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = reset_control_assert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable;
+
+	usleep_range(1000, 1200);
+
+	ret = reset_control_deassert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable;
+
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
@@ -500,6 +512,11 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 err_phy_trans:
 	qcom_ipq806x_usb_ss_phy_exit(phy);
 
+	return ret;
+
+err_disable:
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
+
 	return ret;
 }
 
@@ -617,6 +634,12 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
 				     "cannot get TCXO clock\n");
 
+	phy_dwc3->reset = devm_reset_control_get_optional_exclusive(phy_dwc3->dev,
+								    NULL);
+	if (IS_ERR(phy_dwc3->reset))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->reset),
+				     "cannot get reset\n");
+
 	if (data->num_supplies) {
 		ret = devm_regulator_bulk_get_const(phy_dwc3->dev,
 						    data->num_supplies,

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
