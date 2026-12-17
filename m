Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCAB606A327
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZuP2LQNd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFMP1KiX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nrr1XOw7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RTWzxYuQnO5Kzl4ciXwBhJCM3QuTK7Ozx/QtRDbgdIE=; b=ZuP2LQNdL/aptPuhf9AwEkfrxK
	rvThrO3NyhOppa+lvUK1ZA0AY3AQoazDgDqKmj6ZGSwhigWry4S+3WQiyAYmMCwNZmX1VMePj8pky
	chRFqiChfYQ0v5vTgCMXIoXIita6IaWhvsFEkky195L21MzJPWBEwk1gz6B96GxjSNT5x5RTMfvkr
	llYxVGTaFDzNoX8D1w9doYkO64hhl8Nq7AsGmtBZc6D5W9SP1y1gcVihn15v3vynuSk3OCvg2B/+z
	LpZBp1PAbuQvFdTYLeJJd10LcL5+Q4aCDtzRFYtERvWg3yyOkgbdTV/FufGjRksxIW03TMt0YNPPX
	0CBdQzoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe57C-0000000FrqW-3JgG;
	Thu, 17 Dec 2026 06:37:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe57A-0000000Frpt-3oOk
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:37:22 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bArE3529037
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=; b=RFMP1KiXy9s5Wr6/
	cz/T9Ipgo1tuzWlodLgg4n+aVcvBgZ92YjhzTRSPooazFyLrcSiTpo4s5v/jFpIP
	k9sbQ+hSwZTbRj2YKwLY65gkprXMDVATCUvjtxs58pWXwJe1tsr86pNcOFmDK8TA
	qkD0WZDIzHfFDeM3I47e6Gieewbav9Eo/pxLel3uxZPalDomwY3qT9X9BMFT4dXh
	ndceyXXxabmDYPiePsYSivQH04RWfeQIx3JtltXEAF1WlZ2yup2a2oI0hLefen/8
	UXo1akq/OcCYtGXWm1RtvHUkzKuSYyyL6EYDtH1xGpd9eGHos1ocxihOhqrlaFwJ
	65O4Jg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h3nj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:37:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4d184de76so4441755ad.3
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 22:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489440; x=1798094240; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=Nrr1XOw7cUfIFRrN38mag3JtFFY3f0wT6WR/d30cU8CW/DImyydzVnSShw6LhFNqWt
         0UODO3v6IUdmq96EEVTy8+3I2xKfS45NFlPi5k3maeSsnRBJ4m6sCqwx5Fa/xcqPMveH
         30XbVPgsIc8hzeYYW8ltnL1kvS8zLIOZbQPCgur0xy2P7xV52fsDG1qbxV2ubxnVt7VL
         nLMST41E/mwpQSycIwdzIEvwpfhg+MI733TpeQa4Y5HP37UF6OS05sgzjJtdV5keKr8z
         55/rc+ZLXEn8gK/r+ZKXaGGAwHD0J3/gSn2rJXyonIgRF+u+Aarffd7dUdaUbG40wgxo
         WvLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489440; x=1798094240;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=gqT4Fg5azDqj2nz2NGp5K/oD0+YWBSQdq8/r88gUOLQDaGn+EjpL0nMsJ+Ys7NdhtZ
         zujXPi7diSLa8WZshxQxyzdEVrn69v7JKZTxoRbXyXJQTaB+wfMIwJvnavFOfYzw2WI4
         iQTO433uvXDPy4DMAl4oa1bZSamxbfQXmF8ZUQnKlCAyjK/48PvewuildBr1LufYxtGC
         AL3gUoAg4RBpCNqUyi7I/alPOLYGyzaOfJo8zaiLYaITomA+w2DURhlDboGI12kNMhRS
         Fgmpm0XByVui5wffQioUYhv0q/q8Nvvj6gUozHdYqT7tcLOBXraKsMWDv3+3j78IIjB1
         NnTw==
X-Forwarded-Encrypted: i=1; AL+hErHTb5e/QqAqsTPwYz7QZtBknc7I5bSae2kGCZ/BWr5kloULCjaKnidWSfeoJl1lQ1Yd42Xoyho4eH8=@lists.infradead.org
X-Gm-Message-State: AB4q+uEWcV3ZofcIFk888IR0nbpKgh1AJBLA//uyIR07tCIpj93WzXvC
	zHn/0Ad539J/woNWyDRpMt4//tEuf6PoX9R/cKdp8ljytr1jyQAxNJd+SgPAQ8EKpizIXjjTLHj
	JA7AVehouLppE6YKKIWs7x/aysEt9sLRep0Vjb3JpDiFMhkPWl+vv9FnN4cczhRwNQHC2
X-Gm-Gg: AZFdTZdeMLwy+ffajwYo8u4q3UMLgo+UVnSaSnonSb3WZ4sxVu++vxWWpAp360yF06U
	BfVmfc1MD64Ec6OWAJqmFNu5GfP6jxgxIUDQbfbBYAhcQrZ0VPtVU6+HXgNBFErASOYTEn6fWaR
	mOJp3o7RyT/s1Sf0E73Xd5LcXpexqwJ/nkspwtb8XxbQ7UQL6hYgQq45j1urOggrxZ+4b06Hvev
	rzy6azGuB/97Mk7Kt8z1jlPZilY1CLE4IfdQEg4enrcG03Ku9WZEEZA9cB33Yp0ni6p0GmlAFu2
	t1Shyy4HYWI7i2NNQMPCdIx5G8GTeQoWNw4sfuUG33GZzuk3PwHO1jteiXzB79Mh5HdpurTo+Ai
	fMJfANp8tvHIBxy8YfN75qWovJhnyD3AUDyjX85+2coXbL+hqEKJ/s2KJrhMaDtbeDcbvQ+XI/0
	M6hHiOt7o++JI=
X-Received: by 2002:a17:902:d50b:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f548c9d747mr9066605ad.44.1797489439585;
        Wed, 16 Dec 2026 22:37:19 -0800 (PST)
X-Received: by 2002:a17:902:d50b:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f548c9d747mr9066275ad.44.1797489439094;
        Wed, 16 Dec 2026 22:37:19 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:18 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:24 +0530
Subject: [PATCH v8 08/10] phy: qualcomm: qmp-combo: Remove VCO_DIV
 programming from qmp_v8_configure_dp_clocks()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v8-8-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=1791;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=Jm082EUGxjb35Mi2C4/Ug1uiqIQrn2mXhESQU2+GZBA=;
 b=Lk1aH/iosDcRtwldvmgVZuu6jFZ6Wky72Oggs9jlh0vQNHriMbAyG0yVrYGDzNWkuXDWG5g98
 rqM21fiA/2QCHVbxzWvykJOs8hVGiDyZji4FAdSImJV5VlMCwUeOyND
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX7blanghv8QGr
 c4utzR7yZJunUXM5iiwN0SrpuvCVaPAaueGZpPLxIm30hTAa6OXwnFtiU8KWiIR5DxuWrOhk0gA
 D4iYIlmvAoi/bZWEXO8XQRRH4NlgHV/8Ik770TwALK9niiXbOzRttikYPiyF2Zq135z69QdtWhL
 qBoE28ORQ+Q4shXCE4y7dvsIk+4XyrBdH5kNObeknXxzuVFau7IIJIc3iqWGukIsEltpYkvzjFc
 3BG06LFZ64l4hp8xUVxrxnGiR/H2nb+jgfUejvrG/Tw217XmMDde0VK2vX0O6o5IKoZ3+rF8T/J
 HSzcPBFKIURE7iYOdKnjTnaNx7MWy4DvgaGNLOUizjtqR/KExxUmuq6R9Ci5St6F5N0kpim2+fT
 7Xj4fZg1jOojs4DJUX1w2cY4QRjRuShzK8lum5goNf1GU+6jwIod0AleZpCz2z02podZ6aE4B9K
 BKQl11G37fs54lWKAow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX7QWYNCYrJtBl
 Fmh5rVEnYW6VlfAqwLD5TrCsiM+ZpUboj/cozoCDHY7Ok5rEXkHHsQQOQwQaE0/UWTHQ2ysvQRg
 SQ/KUE93ziu+54FmV0Ik8kHVTZ8f8PY=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b238320 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=VniZYPIeq2n4UU9-3AgA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: 6-U6lmxYAy0tOUEOjPgp9hkT37UaYb03
X-Proofpoint-GUID: 6-U6lmxYAy0tOUEOjPgp9hkT37UaYb03
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_223720_959120_B211EB45 
X-CRM114-Status: GOOD (  10.90  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

QPHY_DP_PHY_VCO_DIV register does not participate in the
divider of vco_divided_clk, it can be left as it is- No impact

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 5604aba71144..f7473765f016 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3929,32 +3929,25 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
-	u32 phy_vco_div;
 	unsigned long pixel_freq;
-	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	switch (dp_opts->link_rate) {
 	case 1620:
-		phy_vco_div = 0x4;
 		pixel_freq = 1620000000UL / 2;
 		break;
 	case 2700:
-		phy_vco_div = 0x2;
 		pixel_freq = 2700000000UL / 2;
 		break;
 	case 5400:
-		phy_vco_div = 0x4;
 		pixel_freq = 5400000000UL / 4;
 		break;
 	case 8100:
-		phy_vco_div = 0x3;
 		pixel_freq = 8100000000UL / 6;
 		break;
 	default:
 		/* Other link rates aren't supported */
 		return -EINVAL;
 	}
-	writel(phy_vco_div, qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_VCO_DIV]);
 
 	/* disable core reset tsync */
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
