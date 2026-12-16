Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D26606A331
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d6d30ma4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+CS7QZf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WQGR3VQ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x20XVRC6loxs9KcQ9jLBRK32AC9vXCdMqLCoy7xqsLQ=; b=d6d30ma403PoELq30PvJRBrgva
	2/bDM0VvtHAY8W+z6TPICRXn81sbqRRc5lLj9RvL9u6H1Ajq57S6YDi7sUzwM3S9zykVDLPSzVFVz
	3zIiPbiX5WQGAxrcAebV3Rg6PvM38zf8wFSNdTyNYz5UEUozL+CTea6GrJvycl5pKZ8GHsNnA1OCO
	+l+wlNBG1op9DT1iCu4Z69BZFQendRIntC/F26V5vo66ZJH938yuNLgN8DzXLKCf/DrCuApe+R1Zp
	yCYqXB/4nQsEO/kBw7yTcLJPtIZNGN1oSD5pNCjpwNBnpvRFNvracXNFDsr3+jdob8fP4ancDBSN4
	snQDhlWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqr-0000000BwOF-2naK;
	Wed, 16 Dec 2026 00:26:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqo-0000000BwMX-223g
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:35 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGDUp412682
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=; b=I+CS7QZfFNb1B2x3
	gxgKk5A61hWLquGBvNvOPs5z9nBBHRmsBM/++CKmCwQM/Q94+bVdj/NhC3wL27gq
	7N5GXq0CXhy+U57mplf8KIWKxF/u++rhCzTIVkglgwHSzAhrVqi7gbSuOr72nBrz
	6wcp2ZnwuuJRn9jXF4RjzFcTrFFyQT0hEA1uj+fHAUTeUjoGZm4MfCUFSdE8mEri
	8jy5/zcIP6FGdZAglIF2QrfGOvbsn8KulJLWzK0slguC1cgJfEcYGCPuaK+1H+u5
	oJkm5AaJJh7nKepAteynTIb3fBSCWgukwc/xSDiHpo5ip0CYwaQAKqVsHUdWuLda
	GrQj7A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn50x30-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536720195ebso26377101cf.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380793; x=1797985593; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=WQGR3VQ8Y4ieRV4SMao4ItlNBD6r67d1My7FxQNmG0rymK0Ikqdmu1ckHC7QmBuNWr
         UvwhbTUU6TukvYD3weNJ/ugHwxwJ8qZp22AC9IAt+J6I7oBjiYdOCe4V38mMY2MeCI3B
         8IhZ5zF79SUDV34GaQAweJhi312s0/F+r9OkwFCAXV2mHLyo6JdCCf3z+6CXXA+NSYzf
         px8P5uC/LXIfBM+Z9YoQGbuT4t0k+t6nUtALmope+l1GTiUh4j5ydhdzbKRIUeRQMEhM
         C3kQ4eI6HmmWo8OGE59rAaJDrBUpyr9mPsfpiTtqMHfAJ6EqfJV+YcoSJfyg1y+l1LN/
         D/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380793; x=1797985593;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=zHOP3bVJob7SawNmKwptv9Pd3qlF7U341yR7pFOPzLcAtkbiR2ONLuB2HhWFRp4lNA
         YntZQ2pNEBRE8ovwMfMgqEWTiX9gDboKhuL/Mobd0bqGTeayoa7cXJwEpd9nYvnZf3Wz
         uJ12D8uuXAstwy+zYR0o8aCpet+HY6ZvUj76CcG/vIUcjoba125orCgKupsyoZuc0w30
         SFZeIEAQc6YLkAuc10SHHGkYjaKvEhq8d5xC0Yxl5QeVKO682+z+TuY1eSqjCW7RRKA1
         xqYPxOFZ+Oy+rfesD3Qrgjb+PVovZFRAH0oaxVfrVG1quqE2BvWMVed1PIovQeOAkrFz
         YKiQ==
X-Forwarded-Encrypted: i=1; AL+hErFDStR7uRz/ty0dw2HPzy/QVx+MyoHAuz2Aax/7r75OYuMCeVcE/Mt9X9KO52SXR51WSdjg4N1GKp0=@lists.infradead.org
X-Gm-Message-State: AB4q+uE+OZmNu/R2r5uzYzTWI1IGGKwaVscGgqDPk0drtI4Y4mPkyAOy
	jRmwbLvhlL/rhIjVl83Cqc3ZC5GutaR7S1ozMDnrmLubRBMbwPS+CEiWamUJHqTr4qlqLQfQ0YZ
	HR+qvjS6GNJxKe/w6IhlL7vdz127GCo7G8xx6cP4aqvFIgCEVmJI9qGoWHNYjxY2G42fq
X-Gm-Gg: AZFdTZdtCz9mcvyDbdVtNHf4VEPEqU5XNUS/lBS6HHkmNBRhRuqBPkJ1EqWBHjXbFXf
	YghVum/TgaW6LGxirArRRfXk2b2E9p3oeJFMUVFEjqPd611w6mo6jCgAx9+khsQ3jmlmK5xTm3v
	ZVjeUSCvEO2vSwkDa5ODKJWkjs4URv/T93RzEEe0fGbq4fQA5AHwh0ZMBnrK57Asx69ojrHe+yO
	kG8FDEJLl22E/t6TKiR2e7RFz4Xijv72KG/3U2XjLCH0fbCk0AmyfEUrU37OncD8fEk/f262e6s
	UWje9wghulpUv7MJ7HklVLvYcjPLLIeG93PFuKM2rlCZM9elupV1mOXikgY2MVVxn0V60ut6CYU
	azIe77ftQJul28xScyRFAWZ/ql0IfGTO53KCD4ngz4z3v7JSuT+eKduxA7f+ZIzFbgMzrwENWVV
	UKQsE9jnP+bVudVDunYukmwzc3PS22viAKXYbmi3AiVaFH++uC7xpo4wVL8RkRpyVIRrcAsaam
X-Received: by 2002:a05:622a:5c0d:b0:560:2787:888c with SMTP id d75a77b69052e-5603dcefb20mr17972341cf.59.1797380792937;
        Tue, 15 Dec 2026 16:26:32 -0800 (PST)
X-Received: by 2002:a05:622a:5c0d:b0:560:2787:888c with SMTP id d75a77b69052e-5603dcefb20mr17971861cf.59.1797380792283;
        Tue, 15 Dec 2026 16:26:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:12 +0200
Subject: [PATCH v3 05/18] phy: qcom-ipq806x-usb: fix the SS PHY
 TEST_POWERDOWN bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-5-22f424155c58@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dtQT7W6sXZEnLa011dBIa0Hd6meN2+dKj78WXfvw5GU=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqn2AZPDPPmk6CNh5RlxJBXMVTSC3yvNN00m
 QN5KDZEx+WJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapwAKCRCLPIo+Aiko
 1aj1B/dDQ9HJ4lIOiuV3RzgKecxnW8hJ/tM1tpoDyJ8pKlBxvzfpErQ4dzFJc532Kg+gGk8zr+I
 WOwl5IRsIhDKGjfQHSA0NvAv2x/qJrfFcc0CnN/4BklZKKtP0iIL6YPh22gCE+7i3iCmFyZSTBH
 83A0QeV7cypF8fpfUsn6c9N5bjAdkygcFYmcTfIpvVu6sx9jdJqgsETRK0+js/rNPvy1B1Llc8N
 1cyDw8eWFMLOE0lcr5DrjmaeLCyv9O/phPas7UeJBY2KIrXYeCnnQQur4KwKt2Xx0NzKEU4isIv
 LUiEQsnB5xjmAWXJEdBLP2SNAzRjQYSxwvTxbXHQ3YSlC/U=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: EobH5zW_oNyV9mooSqYWolJsROlwTndv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX8htzBL2PX/jt
 E/8z/Tq0cFq+0K/pkf0xZvCMlRUB2KiGXErhzNfVq1DTe2sAiMENef4scNH6TSUhh2bduwv5bHO
 LYFIwzMMJi6+GEMKCrt/Ctp1HLnwxbY=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21daba cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=dvWP00IZLZjrm0WsKW4A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX+12KrNF3vMf8
 m1gLC50xpn9mLuWIXpCVNbg/BOoEaM18JzpkJMwJ8dHac/G30ugyViay3ZluH+40R7RtvxXl4nQ
 DnWC6Mai3izwBYApNm7JbWsXvrFRBizww50bFXL4G0x7Oxr4zRVjiAp9/BPaT7QW4Yz4COQwRva
 jItoMiD82kpruQTsgt3zcHhzCLzNdaXGz1Ibh5ETW7CB8prDTsurVLcijcexYMNzcQnRe9SZiyM
 P7s9/sJ2BMWZsAd5XY0t8HOwouepsn0YAKckBB77uXrG8UnF/9e/gTizqHbyIT4nV8zIj9v2iDj
 RNH7nlzisgFwAxwMgfewYRUSyGIU6Opr48vkvn5mpKimvFsBHdN4BoR5Pece/3OmK4PZZCHWcn1
 PT0t763YGuwiSGASDoSSZ5zer19p1NhtpDh9qdcwxSdFuU/wy7yE0Q67StXlASxxHtsFiUrmU4b
 j3lrz8skQ1n3YswbYRQ==
X-Proofpoint-ORIG-GUID: EobH5zW_oNyV9mooSqYWolJsROlwTndv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162634_577775_CEB118A7 
X-CRM114-Status: GOOD (  14.98  )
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

The SS PHY exit sequence tries to put the PHY into retention via the
TEST_POWERDOWN bit of SS_PHY_CTRL, but defines that bit as BIT(27). In
the DWC3 QSCRATCH SS_PHY_CTRL register TEST_POWERDOWN is bit 26 (see
the downstream phy-msm-ssusb driver for the same IP generation), so the
sequence pokes an unrelated bit and the PHY is never powered down.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c7e726d00edc..c41c53828f51 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -46,7 +46,7 @@
 
 /* PHY_CTRL_REG */
 #define SSUSB_CTRL_REF_USE_PAD		BIT(28)
-#define SSUSB_CTRL_TEST_POWERDOWN	BIT(27)
+#define SSUSB_CTRL_TEST_POWERDOWN	BIT(26)
 #define SSUSB_CTRL_LANE0_PWR_PRESENT	BIT(24)
 #define SSUSB_CTRL_SS_PHY_EN		BIT(8)
 #define SSUSB_CTRL_SS_PHY_RESET		BIT(7)

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
