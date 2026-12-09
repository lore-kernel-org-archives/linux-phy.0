Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753BB606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EhD5/FeA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ust3tyBf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WJv6yFm9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XPRJbBtQ8NlZyDiJmCr78lts2Ec5z0qCJodPpygOipQ=; b=EhD5/FeAo41LhM8b0vaPE5ou8j
	bU1fvzs9mxb20Jr3dikgNb7qvDiUPyMkjuMq3aOxAMajNekWiGEX6r92d+mVtIVL/f8GUuPCHEOtj
	B3O2TuQCsKt3P6VvpZfRjf+N5rQHkUCQYQe43QWh6zFO30ltWwF8ccQUrwx+e3YoCxPP8rLmVm9c2
	hFfaSw34fVUFQs/VcSqlfF1Asd2x6H868VmXTrmmlWs31BgA9suMJISwMOAZFcW/CxBMSbv8CEkv7
	Zm03/s5COnQo/bTUAoVexsnWtMy7TaFwKEvyPTmUra40paPywLTUZ/iylzzNmh77+LldAzB1KRlWp
	lDTupRrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXr-0000000BJVc-4ASc;
	Wed, 09 Dec 2026 09:01:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXd-0000000BJOf-2N81
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:56 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aJgG1467489
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 09:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vzG5V70pbBeO5YQ4wXC3E4U/m7maSnnaVCNe3IwZ6zE=; b=Ust3tyBftIG22q6d
	Mlfd6e1/YsrCno9OFyFcLlUkXIy7ZTMLCSR5q+Rs11QlS6BTX2KfhJtBEnTWSD8M
	HRjRThJmwL1dIStMdiaprgHoKnb1AFtEw6c2/P6Eq9Uopz83bqyTxEjYXTvOSzfm
	YSTDSdoVNSIV6zFpq0ECMDSBlqHG6BrU+RYS72AAA3/T5ClS6jf82NMroYbB+TRC
	8sRYADfbz4Z531sKoQX0aKFCCP8tiA2wL9YWEEN5HIdYuydD0ay8EdjDK7trEtTi
	DwAmaNLD2ZdU6115k8xA495YCtUxsHy3TQGEJdyMqw1fTokw5TIY3eE+lFft4TfE
	SOYpgw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jereraja9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 09:00:48 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04053e460so5689865ad.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 01:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806848; x=1797411648; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vzG5V70pbBeO5YQ4wXC3E4U/m7maSnnaVCNe3IwZ6zE=;
        b=WJv6yFm9kZ0ERvEbLJ5b0YCvfAXmtJQhgw7k1o6zQyX9dqKGX38KIgQNdDY9d/Edec
         tZVe7rshpngrzoHL7DQCgNJWg+32GNwARGkQ3754FYHgHtN/ZpiQvlrYVbu6kJ5F2aZd
         qDK/hEWwv7O/1dR3iYAEfkHiZH8l9dVzXB6a0C7pv46+3sICnGsdBvkrn7xN7/+iZRPx
         smN4m9uodO/XmtYEFCCESbgCRNy54cRhR5xNVD+JEVrDnAd/zhljQL09W5k5SufhUc3I
         fGXV/L6vfexqhLVHkH1vfuAhCTnq0mTh/XG0lVrxxTLrXrcVJlPzGPmwikE4yJNxODAm
         LSDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806848; x=1797411648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vzG5V70pbBeO5YQ4wXC3E4U/m7maSnnaVCNe3IwZ6zE=;
        b=oOQhjqQA4seyeZuy89nNowC2mRIDPbLgoWFZPJga7FcABKOEDmW8YrhKDNpb+896F+
         b7DJpOuYbTgKBldBkFnV4aIr4pOV7FMfpnrnnqJescaD9XBVyYOpFGRYZzQoG+J35W5a
         kROSQO7Thnz/KRXLj9XfPSwyjl9OOhdVYP616BqfAS3wjKEKoInVSBEkWA/QUemlysWQ
         ic6ICDvUOtEU2l0QCq6dYOs/0CniatLluhiLDQEsiH1lO/mZUG6/zeC5fzjBsJFXNyZy
         xZssIdGyxP1I8sF5yKbmGpPuUWhz7xRr0PBCVbbQ3zUY4pq0HGyU+KRtNN/Fw1/jPn1d
         zu4Q==
X-Forwarded-Encrypted: i=1; AL+hErGA8JS9ihpKa4SivxUHngSwjU1+NapsufzN+eN62KcxLEibjYE2Csj2ba0qMGp+MIRT+PNcNSyIZxQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFdhncc2caVLaNvUFGgJ2u19z8HsVqM+UtSOnDwblBW+gC2VKxN
	A3YosGLPdcfriZ8DRXYLZbGMrKQg+ATi1VmaLa0ieXOLkFIVFxdjIUS+rKPqBYRKa2D2WDHKV0E
	QAs7QoqMto88BuxMQwHYbQ8ALiJTIriqMNLXXDcqm4yjdkAqqj+UeL64e32Eg5LRcv1Xv
X-Gm-Gg: AZFdTZfQUUUfwQEnx6hhsEtcjWCvuhXMgB2VuHVE6ApmMdefHmon4rXtMl/vkQeDZ7B
	AG6L1doh2r3nRrD/9SzLT1svJCQhToEVdobc7W88b155oYkT/Q7kWne9hdCEH0o+ZgcDDkIhbke
	JOLZS1f1RHZ9E3nIHtYYNL78lRWvZR4txYRdTV15dMJsQ3cNZZF1H8sjUvLOWPj6Y0XW76u7cyd
	qL+drzM0C6Kj8NP3Db4bPD+XX6nuHFRhYRHoftuzkAQa/FC3yzHTaeTMxMYkK4nLs43lTig3xHW
	Bnx0j2rCakZ8X390rhrOMQWaNW3aobUkp2g/JInoUf/p0cz4u/x14hfl3iiDXoPxuW5avPy6xyh
	z0ZOlfbAPveb6zF0v0jlsPBHUPgl0a1EDqxEhrkWrB23yaUdQvEH1bZhncGzFT1esVkH5yMCMG8
	It
X-Received: by 2002:a17:902:ccd0:b0:2f1:767:6f76 with SMTP id d9443c01a7336-2f42c579f9dmr22353455ad.28.1796806848091;
        Wed, 09 Dec 2026 01:00:48 -0800 (PST)
X-Received: by 2002:a17:902:ccd0:b0:2f1:767:6f76 with SMTP id d9443c01a7336-2f42c579f9dmr22353045ad.28.1796806847578;
        Wed, 09 Dec 2026 01:00:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:47 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:32 +0530
Subject: [PATCH v7 09/11] phy: qualcomm: qmp-combo: Add per-link-rate
 auxless/LFPS and drive level for Glymur
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-glymur-phy-v3-v7-9-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=4357;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=r6+SczkU0tz0gqTmSUhGe/H+Y7qobs2qTMSYWyanHP8=;
 b=FwEXv2uriZ/tYn9kVgC0dyhGyhQqkeAOOifa776s9i+uFh09MRY/0dIMXUmVuuP8AZ6cETng5
 oFXs9qQlXupBU+Si+0TdIPfoRWtgGs4wMWpUXNaE84N+/z/owCcBsk/
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX24/cXLxzHowb
 EG/DT6bzMQXx0MvAY1sKWxe9MviszEufM72jRpmXCxM2r7fXTkcNeeLMHKRs8wU/IL2K4NR484v
 Au4evo50poOHi2QBW8yjzrcZSjYITMD+Y2+V7b700K6ux4UfXdKo4Lf0j/uKk2pjvr1BBgqVLFF
 kqDldUP0/yaMZSGnCKtHnxahE6VYIkevDsn1OuuSxOlnKadsc5x8/oQa4EqAJBhfFPT+g8hP40w
 E2T2a0cC1KThrCfAo/FjyI1J5seKGj+uW9/59mFHUMVCVZphj+ZQLNTXkz3MiiwobSfrqDXerrn
 fjLel99IGsm1HWFZent9YiTDbYi1zIFvFYjyl5ZIBsQKCNfX9WFUwLEa6UUNq0jgS6Vhl2zN3AS
 5BmBrS5Q7ihq8Y3TlTXIBlUV//JVahjbbTkZjiuMR2ImMxFlEeX8JWAGfY77HlITglSHStXm8lr
 PqvX1/OWcbLAmE/tmDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXyBJIHig4EZtI
 Y4GhOomNIu7jqrAWYO7R3mWJJespQugEURACHgH0rXMDZdBMCsf137lhJ2imcNfwOj0MbWlJFs/
 /ymop+TocnKjy2B58ylRaehyzP9HakE=
X-Proofpoint-ORIG-GUID: uzE32GT8bsFlCYKmXJQJFBsfdU2TxnyM
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b1918c0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=tE633ojKFf1lYKHj1RUA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: uzE32GT8bsFlCYKmXJQJFBsfdU2TxnyM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010051_817235_F28FB061 
X-CRM114-Status: GOOD (  15.05  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add per-link-rate auxless setup/silence cycle and LFPS period values
instead of using fixed constants:
  RBR (1.62 Gbps): setup=0x03, silence=0x06, lfps_period=0x00
  HBR (2.70 Gbps): setup=0x04, silence=0x08, lfps_period=0x11
  HBR2 (5.40 Gbps): setup=0x09, silence=0x11, lfps_period=0x33
  HBR3 (8.10 Gbps): setup=0x0f, silence=0x1a, lfps_period=0x55

Add per-lane drive level lookup from the ln_drv_lvl tables based on
the maximum voltage swing and pre-emphasis levels across all active
lanes, replacing the hardcoded 0x1f value.

without this change following error can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP
combo mode entry/exit

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 39 +++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index ae671b2981af..2f2d9c1d8550 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3950,21 +3950,47 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
-	unsigned long pixel_freq;
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	unsigned long pixel_freq;
+	u32 auxless_setup, auxless_silence, lfps_period;
+	unsigned int v_level = 0, p_level = 0;
+	u8 ln_drv_lvl;
+	int i;
+
+	for (i = 0; i < dp_opts->lanes; i++) {
+		v_level = max(v_level, dp_opts->voltage[i]);
+		p_level = max(p_level, dp_opts->pre[i]);
+	}
+
+	if (dp_opts->link_rate <= 2700)
+		ln_drv_lvl = (*cfg->ln_drv_lvl_hbr_rbr)[v_level][p_level];
+	else
+		ln_drv_lvl = (*cfg->ln_drv_lvl_hbr3_hbr2)[v_level][p_level];
 
 	switch (dp_opts->link_rate) {
 	case 1620:
 		pixel_freq = 1620000000UL / 2;
+		auxless_setup = 0x03;
+		auxless_silence = 0x06;
+		lfps_period = 0x00;
 		break;
 	case 2700:
 		pixel_freq = 2700000000UL / 2;
+		auxless_setup = 0x04;
+		auxless_silence = 0x08;
+		lfps_period = 0x11;
 		break;
 	case 5400:
 		pixel_freq = 5400000000UL / 4;
+		auxless_setup = 0x09;
+		auxless_silence = 0x11;
+		lfps_period = 0x33;
 		break;
 	case 8100:
 		pixel_freq = 8100000000UL / 6;
+		auxless_setup = 0x0f;
+		auxless_silence = 0x1a;
+		lfps_period = 0x55;
 		break;
 	default:
 		/* Other link rates aren't supported */
@@ -3974,18 +4000,17 @@ static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 	/* disable core reset tsync */
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 
-	writel(0x04, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SETUP_CYC);
-	writel(0x08, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SILENCE_CYC);
+	writel(auxless_setup, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SETUP_CYC);
+	writel(auxless_silence, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SILENCE_CYC);
 	writel(0x08, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_CYC);
-	writel(0x11, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
+	writel(lfps_period, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
 
 	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 	writel(0x05, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TX2_TX3_LANE_CTL);
 	writel(0x05, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TX0_TX1_LANE_CTL);
 	writel(0x01, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_CFG1);
-	writel(0x11, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
-	writel(0x1f, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
-	writel(0x1f, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
 
 	clk_set_rate(qmp->dp_link_hw.clk, dp_opts->link_rate * 100000);
 	clk_set_rate(qmp->dp_pixel_hw.clk, pixel_freq);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
