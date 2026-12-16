Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C81B606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vZOCszXG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0XtPqQT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K5iNSIdm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BYrD2QYTAZdaMcVkHAf5o7XJQPHRbK9iqypJjSinHvU=; b=vZOCszXGkQuXENNzHsN6t3Cl1l
	fZeChM1BSzvZue1Sm0tvlD0lBqQ51rxMZ3NFZkPbbt6JDJ21bYHIzK335fNYeR1dVfrBjq5Lhs+3l
	LQ1OrjVPmKBvJG6Hop8MJiHUDjQqwsS33tOGXY9uTyO9ggzVhEC8+bZWwdyPnMpeUymukKx4WS374
	+Y8nPlwtJnek7vvWIuBn53PtYiXq/WA853jbVWEXWtUrOf9VjpLRaiH6eGlI1pelwITZGVZQLigD1
	Mv73d4IweOq02j9xoy/XgFW108xa/7b6pe/GbjOMNHCv4BQT2pvl6J9eVJMroH5HkdA5qMRRUT9U7
	UXeJ5tmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqz-0000000BwS4-3r4o;
	Wed, 16 Dec 2026 00:26:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqx-0000000BwQO-104g
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:44 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLH9q6109431
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tcIwNWiivgp4N6TsAPMD33aKTF6JJ2+Fq2RwLiqxCb0=; b=L0XtPqQTLItn5zIS
	MEs3c/IheZ7j0xFbtNNfDseKFPW8f+bD15t/u4tELPg7rtBT3u+jTF4JBgJQwnSB
	TBF+MTjJuTvQYM3OMo15nXI1rzVCX0MeR5RRSsO9fJ6mDOeOHMuYZ9WKJgaPjQSG
	Gkq7nL4n0opWyeXZM3kun6sHCJYpg2AhP4qOGHQF+d5//egT4FtGLWTYo9l82C/S
	/UoaUPp9XEkaqNY7xuOpL8OJaoIUoBkZh/84kQb3hkR4VVtfMpi2772G+I+INvRC
	Mj30ZPVzjqX7ms5TylGOSwg3amdBBKgXrmYHCUggolsrmOjH3UnVKine5hj5jwFV
	aRkwYQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3y0g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602a8d7ca4so23568981cf.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380801; x=1797985601; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tcIwNWiivgp4N6TsAPMD33aKTF6JJ2+Fq2RwLiqxCb0=;
        b=K5iNSIdmsO1UwLIBCKfFYVwEm+eclQYtShw074SIWo9c10b4L80g7OC0GktLEq7tpk
         6vL6C59Q3MKhqhWqJNs1CYwO+NpvJ86LS2WYdryRb3v9uKwJ9qcF9sWDMjZfUSZSxUk0
         EnktC+1z0v9kAncGyXVSSPYcY9gxsaXPhM2wUa+/P4jwkjqo1KjLWjwrx9qOfDBXdmHp
         zECXtJhj7UK72Lxxrp4WsMdw9Sqi2PFEOvFq/qmu3/oM35JtRV6pehFJ8Jq3DezJTrCk
         gTqYJxolGJjryzYh7sDEc1/tR8s0zaRrAkbdCXW/Gheo6mipgC9JPu2iXnFbeQK/f3EP
         k/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380801; x=1797985601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tcIwNWiivgp4N6TsAPMD33aKTF6JJ2+Fq2RwLiqxCb0=;
        b=MnS45MSpWc8ZzvtBCslP4CymHudXsaMzmH8GBVMOgTsGiH8TuIST04jy0srwoEvu4f
         XtCfg6M5RTfvnVMMC18yLAJpn1lAzDgoxcss5BZo+weiIUAJmeFMcnm7Dc4wmFAyV80/
         O/xzZrXmVmalgVkFJunXRk+O1FnLek3uI0wulELoYrKQeca0Th8kI+clpbWulLTrEDvC
         m+1+eRHEMaG/IUcaOSCRisSp06r4rB8ONDgvmCMRi7dPUjJTb0p4ebY/VVqRxf0fh60Q
         1n0tL7apgOkgfqiADQEVnObV8Cr9oK3RNogAilErn0KGz0ptLmqMrFbtHQ4mSODWPtDN
         +A+Q==
X-Forwarded-Encrypted: i=1; AL+hErEZn5pZu4W4M36OxfuQy3+G7EPgrpjRfGp5h+UII34q+Gbut+TA58OCE0rwCyHk2GZUXYX/HBIdjPo=@lists.infradead.org
X-Gm-Message-State: AB4q+uGiVuDWxZ01sgqM/0DTbUVZITskOQblTumkVR3N5g9TmVxl11tW
	wbXYtqQypsTMf7IVdZMhBpdUMM38+6Lzg9vq2fo0r0UYVPjQr8jmFI1QD6xvBgQ6pyKYkX5Vdpk
	Q+MAnX3hWe5eLftPE6l/4vQDgICvGHpFS/kMV2Rjy/1EQsnkdyFR2c1LpXqHIzlSVWDoa
X-Gm-Gg: AZFdTZdBbgYM/WYrcQ8XEjmJeEExrZvnyKRA3x3oqHfwg0+Iw/GrG7V/Hk2m8/iIulh
	DDuvSbndeQHuBBDhBSV35rKmj57umWm/tAQE91LWO3xaZL2NlEjELCFIy1pHfQgS1/gXVEJtimI
	EmgtKn6Vfh+fpFxqDs4VuL3qszJGUKs0DhR3hqTGcr+BmrHXTGsqHUG+t+JgZ7bBVnvvW66LrKI
	x0xWg0pLQYHdjqq/1xUoL1A+tmk8Io8T6laLjyZrDfmFz57NXeCEm020X+mMa4MJBYnPuuxNi73
	E2DUO9dkUC5cRLTEZdTALUc4htFBJ/lGV57NCMAz18Sz4jbLbtokHAe9LxhgnijG4war+5TPzFC
	4SNtsviJP6iH5pvSiXYlO+/ylatfiN4HR2GhLqicvm97KuXqOYFsUkwhGYTbV/OeB4TLei/T6RO
	J5CFMSOCtB5JNTSVMhDabGPexpinFAob0UIFsqr+u8hkAc0FSpQBrO0A/jDt0GjGGl0MEY6PQj
X-Received: by 2002:a05:622a:191e:b0:560:2a22:afbc with SMTP id d75a77b69052e-5603ff71a57mr6341331cf.59.1797380801151;
        Tue, 15 Dec 2026 16:26:41 -0800 (PST)
X-Received: by 2002:a05:622a:191e:b0:560:2a22:afbc with SMTP id d75a77b69052e-5603ff71a57mr6340761cf.59.1797380800585;
        Tue, 15 Dec 2026 16:26:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:16 +0200
Subject: [PATCH v3 09/18] phy: qcom-ipq806x-usb: power the SS PHY down if
 init fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-9-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3175;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=6BCJLvTK7yEtAGSS/+XcYQJvYiRS2pR8G2tRj8o/b9k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqpGuyWlqzYqjmH69nO8l0Y08ta0g5VEHRpF
 hbE4kTbLrKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqQAKCRCLPIo+Aiko
 1aqmB/4/uJ1y9hS7qSxaYLmuaec2iZHHHnTDblWM9NypBLzK77MbxN9fPI0o/CoUKNrgxjQyize
 x3XdVVnuurL0YspG1Afl2cnXVOwz+v2rmblZICk114fZMXoZi9OOsWPLLT7DlTlcrxwkw+HeLVd
 i8xg1fPbHmptZyKGw/V9bt1BmPBqXJvqUSoZJ+0mP3Rp4T7OkrYQTqdkfkc87no46BPrF2bX59+
 p6pGYtPOHv5ed2dMEUgjZ6F7oF6qxERLphlFpqGDzPS2N/sKfDlZjlHNf6Hg/xH2ShJnakx+0w4
 Lq0fWhEouIDjXII5p3Gfd/n7IYYssshfz+BVNRvNdqbEiJdJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX5K8XMuVznfEo
 x0tn4ZqP7TdlFuFCaejYTVynbZEAbqeFcZski9aS3AMupNaadvFKkEnhTcbtJtoGZaAGAiHSdnd
 qwXUncnFhGWS4Vdf6+evNI1h1kYqKQE=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21dac2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=6aNcIduoA1qweQH8xVcA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: U59ud_HvJ1mvky3ac59uaJsfyo8-l8Q9
X-Proofpoint-GUID: U59ud_HvJ1mvky3ac59uaJsfyo8-l8Q9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXzfDLE370WdUg
 F6lKTObpbilZNNKu5cNmvjkzSXUbK09dFDbeHUZ47DMyZnOzCSgm+CZXaceqZi03M4BJ/D+hRi3
 PZNSmabT93rsf4b6gNAwszg+YkUBMOaB25sVnu+DMh/yUTOXJ+Pfo0u5o1XKZSoW6y7QpOfnv0C
 j6GbFHEhyJpnR1+tnD3Jx2VleoLsAuLEqyao83EVUO5xRsh6eGe6bU7Pxbc+nh1rxQJ0b3Tb8nx
 0/e/u7ne1zY4VDAjfknN8MAoeCayeIO2a8QHKRmZWOms64KOugaKQqrr78Yt+8tuOCDHKFYUkOz
 ZpO7AR5kdnoe1Tv/t9oEtv36/atZ499xfy70rfG88mffPobSe2RqEQdH+dnhiBzjvmpSsoEi51k
 fa/OvI84ARg6lhL59zi6Gk+DjOz3DR6+DEBVRFebVsknqOWT5SGuI0LIDB9JYDBaNNU8QpF5L82
 eErIyme0egpZ24J8otA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162643_292390_3EF6D33E 
X-CRM114-Status: GOOD (  17.14  )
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

When accessing the SS PHY control registers times out, the SS PHY init
returns the error with the PHY enabled and the reference and XO clocks
still running. The PHY core does not call phy_exit() after a failed
phy_init(), so the PHY is never put back into the low power state and
the clocks are never disabled again.

Run the exit sequence on the error path, powering the PHY down before
disabling the clocks. Move the exit function before the init one to
avoid a forward declaration.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 50 ++++++++++++++++-------------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index ede53e1de00b..a228be0d5977 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -298,6 +298,29 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 	return 0;
 }
 
+static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+
+	/* Sequence to put SSPHY in low power state:
+	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
+	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
+	 * 3. Set TEST_POWERED_DOWN in PHY_CTRL_REG to enable PHY retention
+	 */
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_SS_PHY_EN, 0x0);
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_REF_USE_PAD, 0x0);
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_TEST_POWERDOWN,
+			       SSUSB_CTRL_TEST_POWERDOWN);
+
+	clk_disable_unprepare(phy_dwc3->ref_clk);
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+
+	return 0;
+}
+
 static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
@@ -422,31 +445,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);
 
-err_phy_trans:
-	return ret;
-}
-
-static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
-{
-	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
-
-	/* Sequence to put SSPHY in low power state:
-	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
-	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
-	 * 3. Set TEST_POWERED_DOWN in PHY_CTRL_REG to enable PHY retention
-	 */
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_SS_PHY_EN, 0x0);
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_REF_USE_PAD, 0x0);
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_TEST_POWERDOWN,
-			       SSUSB_CTRL_TEST_POWERDOWN);
+	return 0;
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+err_phy_trans:
+	qcom_ipq806x_usb_ss_phy_exit(phy);
 
-	return 0;
+	return ret;
 }
 
 static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
