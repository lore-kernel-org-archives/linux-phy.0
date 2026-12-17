Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D29606A32C
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GKNf1P87;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ByVhCIqW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F2vL9rt+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IhXYE3sI3VPKiFmAHbHL/CA0QkPnowudWtl9iPrJjqY=; b=GKNf1P87YNsNtS1bDxYnt+m0VH
	+2CZ0sFjDI4vwg4zZP/pAckhl55xdRlRKrom5S80eH+wQso54W7mpGV26nV2EgkaSdM0PHh6kb6ld
	b11olWGl+gt8QqfNeFO8n5ViEM9z5xHXcjNN2mhSJtr8jMzvGCxBVoOrMwSLLyrx6IixzWxHkTM8L
	MvXxdkSgZi8JAijiMVbzxJoLzTYEKDjG8P3rWfXFa7JwyBqnENYBJ+dLORAHVmDqye1VCL5vbxkkq
	4rseU2hdhPHnU8RE8BprxybPu9xblxON97HuyLbxsqtM+gQeB3ptLd1vd2JjrccPzHQ7hsZWBVaYZ
	wK/eHfpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe577-0000000FrpE-36j9;
	Thu, 17 Dec 2026 06:37:17 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe575-0000000FroW-3hy6
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:37:17 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bAS63529026
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:37:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=; b=ByVhCIqW/+wJ4z60
	928vaz405Zeu6mERgkaXhKuxx8k0BWWnK4w0lRO7frwSolQiGCYfjHh/5kOX8lxI
	LLdtblYSoJBnNFyKaTfcvfM+VzF7rJ+xVMFzbcyldupzndKCUvcgBl43WtkGRWmH
	W9Khi6HX/EG378cp8ObO/3pnTXdra2HL5ZJ3AWwCNHtvSjQrBO6UW6EOZtGMq+Rk
	7NzuY2Vgbc2MyNafpP6x0nX0Sc7T226otZzIy/8O/rR7cuW+HkGTydzc1ZDhLHec
	8nYodINW6UZ6FXS9uiESxRM9x4uQLuZ5x+R3Wq+KdfphLQfehgAf8W7spKSYyetH
	NVCC7A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h3nhp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:37:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9586deea1so781800a91.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 22:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489435; x=1798094235; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=F2vL9rt+Lz3vOIaIAc9xJewnpvrdXIpSVeRRfaIZN95Z2dgNN/x3h17/6QD9/Tc2nL
         xQV44eKpfFNSx88J7JtoIR9Yzr47Oq0rkolMiuqVDXrTaV9wQRVD/x6hPg/lJVMJA29r
         jBQfZzLSfx8TvWlToyg5uyAHn7UYGeFGmvs1hvKt8f40hVUv7BR1hFHYDX7aIvr5ow3w
         8YA5TCV8wgMSzpQSr+uvMeY/EEXvamV21hsKJ0shcEN/YEAThdlafXBMyTapSZzNvDxQ
         Gc3KLTmBT98QgPLaZSjMec9HJUL0M3IBx4JzSAuKopbo+LMN21dojHVM3GaikUHOJbGs
         1jSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489435; x=1798094235;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=Xf/QoQdv29Laoi612wOnS13RXiUpc/DdCuRMP/GBRNf2KnZY/GNqt1A11jFd6eezfi
         eHnOa1tQvsNiwwaXJ2T4lwiPgYtH/P8PFJ1tGfK7N5a+YUl3rO2CrHtYWZlFBbYhEab+
         XWMg5nvnOyJ1gSIcR1bIcNFHolkhvyDES2sT+YPu6Fu6cBfL8UEUBNmqd+7PrJk0e6Rq
         Lr+/4E1XGCY39o8griLS3kqLb7HT2fUGWwYdCzkUqTb9xUflSJf/tFAh0QOM+vGFyHUZ
         awcsX8b5F5AUCVzGjulMsudLFL3AiWCFXBuXy+sNonlzS4mG47qSDTtpdKKnvKQTaIXS
         TZxg==
X-Forwarded-Encrypted: i=1; AL+hErEGlCOghUBRMQwlfsRRr4yIy1YgICfdWlVJ7Tnu64qRlaL8h7uxYHagm1KPJ0rZLDujOCUMJ9X9FCs=@lists.infradead.org
X-Gm-Message-State: AB4q+uHhBmYDmkmzE/8GF0nUYbzXdz5AAtW0UoZCPX9JoYCSos2FkHBN
	BwCTDD9TAH/Pi2ZfHCbnRFBXfqbFs0FTCiX5LRGUQWyrjyOKKQO8FddXJrAiiDwvIppILg5uDZE
	l/ixTRdQudwE3IemWkmpLC+FEWhE5svDJndwMOfAT+S9G92N8zHJGAkgY46OyJtLoiXGN
X-Gm-Gg: AZFdTZe1vJDtpcOVgry2tmj1sWuBH4ZnLwVXVB69vUpxFW/XO/2fEXrsQwiXB6dhT9Q
	9zSOrJd8mAy1CTmNtvmUcTjXkY4VMAIlBvlknvAkxseC9hNpdAbqaRYe+EtUy3qI6vA+fLcvV1U
	kH8uk87Zju0+k0d6IPQA+rjcWaq85gS7OLP3PPcK+yKpm/SQxddcDmrAngvHlCfPdwKzJZYj0yp
	U99C6VQwPuSlqguvlJFPiDwrZVKfmZYVilmWsr/9qATpmxgm3f9cvSt74wDpFbXNJxPFt7z8V1b
	OiJ2ZmeDwCzRcjIutH2hinT5FvRp+SQ/kCO2/QK4e6vVPgFEWcXN1gGqNwACzhGaXL+qDYGUbla
	Kwxk21p2ycTMBl0CkOyUqpC8JEodkYVi/6Pn3IHQ0tenHlE2T13Wro3+9EU84XXHvTNqFTxwoyd
	ImIOaHr+8IVnQ=
X-Received: by 2002:a17:90a:e7c5:b0:3b3:b636:5644 with SMTP id 98e67ed59e1d1-3b95e47e0bcmr1714620a91.12.1797489434465;
        Wed, 16 Dec 2026 22:37:14 -0800 (PST)
X-Received: by 2002:a17:90a:e7c5:b0:3b3:b636:5644 with SMTP id 98e67ed59e1d1-3b95e47e0bcmr1714602a91.12.1797489433966;
        Wed, 16 Dec 2026 22:37:13 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:13 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:23 +0530
Subject: [PATCH v8 07/10] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v8-7-404b959b4d03@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=5180;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=46C4WvjSAI5T3Wx5veaRFqesHu9bx7rXqyUPUTqY+3E=;
 b=zdtW4U01vjXExCDnvCNOIhy3W6hfCQ2ufyjb3Va7WX8iulhK2IeF36FNvTk6YHr/gMSJ0b9ml
 wxBh0ostCwpCur6N7R/s0gGMoJHJz6shkDPZaDydNPKejRskem+4rB/
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX9NYq3XScy27H
 syy+qWmpwn3h5CJ7NYKr1fLSv6JB7fhHiUwaaQYaBU28R7qCkteEkX5Uz39CTWZYk8i8+715qP2
 qWBjKHVrkxm9uxj013jiL5H3q2xGL7a6vdA++V92bhUWkX1cJRJ0sF5dXzCeMkP9HlRm9d3Eu1b
 il8+9WhiOuPhLppDBewTRnaY8e20qsJ6dfgsNWxhe2x51cmQf0jGXCpEgu3FwvHrSc74JsqJTZB
 UigvhFtX0O7VtlF8DmG5m41xAMUlXrNybm/BEK294Wgw/nHYx7WqUrwMn/N5GZUQsc1B0xr/GTk
 HbhDC9SmBdKYfbGauFx4jPMa+uoTINFzGKj7Vy+4F8w0VsYgbhd/uFz0KwkbNcwEzYPLYHzi2xa
 a/jd89mvBuch9Wwah+Og2fveQ2gttOt4yFYLHJoSpk9mf2ovteoeUXO+6tXSUL4HVS1L0cBltr0
 YBuCWd503QXGKvF1BDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXxrujW7CXKQgI
 2mqvYfv07dNHVbtn1LZItXL9JsrasPppX7No0gRr5a7LnOC7PdDHE6VODgv9CyK5E8JT7h7Vp0m
 xABmqutZSp62A25rosk6fqo560/kogI=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23831b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=WQ39YxX6NF7xrdOXP0YA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: iQeZlf_cN2iqtDlKeDklXjERd0ZoJs9n
X-Proofpoint-GUID: iQeZlf_cN2iqtDlKeDklXjERd0ZoJs9n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_223715_934535_54EA2CB6 
X-CRM114-Status: GOOD (  14.08  )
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

Extract the common DP PHY initialization sequence shared between
qmp_v456_configure_dp_phy() and qmp_v8_configure_dp_phy() into a new
qmp_combo_configure_dp_phy_common() function.

The common sequence covers:
- Validation that dp_aux_cfg2 is configured for the platform
- Writing dp_phy_cfg1 and dp_aux_cfg2 hardware-specific register values
- Calling configure_dp_mode() for TypeC lane orientation
- Programming AUX_CFG1, TX lane control registers
- Invoking configure_dp_clocks() callback
- PHY_CFG reset/enable sequence
- Polling COM_C_READY_STATUS and COM_CMN_STATUS for PLL lock

Refactor qmp_v456_configure_dp_phy() to call the common function,
removing the duplicated initialization code. Update
qmp_v8_configure_dp_phy() to call qmp_combo_configure_dp_phy_common()
directly instead of going through qmp_v456_configure_dp_phy().

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 98 ++++++++++++++++++-------------
 1 file changed, 58 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 954272a59808..5604aba71144 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3828,6 +3828,62 @@ static void qmp_v4_dp_aux_init(struct qmp_combo *qmp)
 	       qmp->dp_dp_phy + QSERDES_V4_DP_PHY_AUX_INTERRUPT_MASK);
 }
 
+static int qmp_combo_configure_dp_phy_common(struct qmp_combo *qmp)
+{
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	u32 status;
+	int ret;
+
+	if (!cfg->dp_aux_cfg2) {
+		dev_err(qmp->dev, "DP AUX CFG2 value not configured\n");
+		return -EINVAL;
+	}
+
+	writel(cfg->dp_phy_cfg1, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG_1);
+
+	qmp_combo_configure_dp_mode(qmp);
+
+	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
+	writel(cfg->dp_aux_cfg2, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG2);
+
+	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX0_TX1_LANE_CTL);
+	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX2_TX3_LANE_CTL);
+
+	ret = qmp->cfg->configure_dp_clocks(qmp);
+	if (ret)
+		return ret;
+
+	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x05, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+
+	writel(0x20, qmp->dp_serdes + cfg->regs[QPHY_COM_RESETSM_CNTRL]);
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_C_READY_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
+	if (ret)
+		return ret;
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
+	if (ret)
+		return ret;
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(1)) > 0),
+			500,
+			10000);
+	return ret;
+}
+
 static void qmp_v8_dp_aux_init(struct qmp_combo *qmp)
 {
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
@@ -3928,48 +3984,10 @@ static int qmp_v456_configure_dp_phy(struct qmp_combo *qmp)
 	u32 status;
 	int ret;
 
-	writel(0x0f, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG_1);
-
-	qmp_combo_configure_dp_mode(qmp);
-
-	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
-	writel(0xa4, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG2);
-
-	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX0_TX1_LANE_CTL);
-	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX2_TX3_LANE_CTL);
-
-	ret = qmp->cfg->configure_dp_clocks(qmp);
+	ret = qmp_combo_configure_dp_phy_common(qmp);
 	if (ret)
 		return ret;
 
-	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x05, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-
-	writel(0x20, qmp->dp_serdes + cfg->regs[QPHY_COM_RESETSM_CNTRL]);
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_C_READY_STATUS],
-			status,
-			((status & BIT(0)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
-			status,
-			((status & BIT(0)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
-			status,
-			((status & BIT(1)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
 	writel(0x19, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 
 	if (readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
@@ -3998,7 +4016,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp)
 	u32 status;
 	int ret;
 
-	ret = qmp_v456_configure_dp_phy(qmp);
+	ret = qmp_combo_configure_dp_phy_common(qmp);
 	if (ret < 0)
 		return ret;
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
