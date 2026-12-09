Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230B9606A33B
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wr5bgt8D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jyrR/DWL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SYW9IWgw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qhvNOSEgtoBUkQNiltXTlQ1J/b4sjoXLZMM+kfmkNQ8=; b=Wr5bgt8DcHd2M6gpM8+GGM6mg4
	euZn/t4Gsnib+qoufKXyt0YsUgGin7KKvPwMHAjXzC6pCd5WMoo2vZrzjdQ3tAKuuhrtNtM9Rd3Y1
	luwZlNNMTrjE+Io8O0e/a1/xUZuhSqMw7oZ6oNwSoknOsnKid23oxPB7Hawa1h6p+ccgqHaghd13L
	ZGbxHB2mjV/eQICUq433yDHH+u1tBz/FTuBPeQWL4r8/2UiiTDd7UFpUkUDZ+/uXew6PnUYh5prAn
	OiYBMfDa6c1ve084WFS/V+s4JpDgvkBW2tSe2iDmGO5sYHyeqllvmawY8CavDrs7ScU/8pR3d26Rr
	LfQMQMog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXq-0000000BJTj-3Njk;
	Wed, 09 Dec 2026 09:01:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXD-0000000BJL4-0gcA
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:34 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSAT1111146
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 09:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EpH0imNsXpoX7MtsGsiOXTMOKN93zma+1W6qiOOOUDQ=; b=jyrR/DWLAuBr/jFm
	cj3SORw/uR0Mq36gk4eOgGarufNarHAnhACrsRsb438jBpBHLjB9VeHAs6RY09xB
	nk90LJgaVjL7mhSn+nW3SoI8AOQN62LaNNZBxrrNDnEv00fXwnwQOmZK8z5KQsb6
	uP4/J/vKwsCMfMaV56B0leXUuzk0eQsvh7u5OZcUU+ZHv8ivugs6dv4QeTK+8EP3
	WVIApbRh9TBMP5uYX40/H0p3D8w+bJZdWqYqzs2vQZZWI9uPK3iKSQbQlsPIqpma
	pH90qk3b3MwX0OnYW4jafgaC6Xalfo4/MQ7EwaGRdFDK7RvfmXTSfQg3oozcGRpt
	y+nBVQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1arf9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 09:00:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso7810105ad.3
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 01:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806821; x=1797411621; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EpH0imNsXpoX7MtsGsiOXTMOKN93zma+1W6qiOOOUDQ=;
        b=SYW9IWgwJ38RfUfVMv2/qpBNf+1rJtA4MWDe4cpsN/mctHyz7F4szdsFfbzUX4LUd+
         2Bl+6P9RHhcvSRVENZ7VuoxUv7DPWckyqO0/2JfiU58rblLG48YUWxOk/vPjlyS2cqW2
         vH0H/BI4tNDNxZmZjkUSy3HOIdLXd2NrR6pKxU00iyzoGdj/eUScNoz/3Y6Ggw2Pl/vr
         hxD+dKtexYZlS49Y+h+YuOOudqhuh8gmk5dIcSx1H2+AFsx50pPAZ8TcUl7iTxC5M9OI
         HuGVg0RDLma5Re8/k5Gh9qhh7Bx1e7ZpQ9GCAYDpmuPirduXhW18ino0tRKOesG9Z0kl
         WUpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806821; x=1797411621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EpH0imNsXpoX7MtsGsiOXTMOKN93zma+1W6qiOOOUDQ=;
        b=yotRUC0kqoSx6ObbGutZxsXOsZW2eRkYy+nnlw5wYYsrekvgn6M4nzWwN/Ls4zlWau
         pJZDpK7t3QL9hlP4KhypGGXVhGn9DrLBuKWPnUKMZGAN35+xWTz6n80NFzp8gmtBkQjB
         TuPrQoByihZ8FCAmWQ9VltK+iVnjiRB1H8XiBVPdLLePzJdGznfc7LCx4q4VDVIG8eCE
         6ccessVd3Ce2T//B0LSXIM+mgT+R3ksn5XIrfnoW9mJYov7wO72ZZqfmy6c64eHSWwp4
         9ffEzFZsStFglLDczwbYLRlKZnbvWH/6t7ecu5X5x2s5LBlz017qxYSh3qMe670G+YTM
         c8lA==
X-Forwarded-Encrypted: i=1; AL+hErH6V6cjvp5DqROCPIZhUoFXlf/fWmNc62D1YzHHF0+EdpvTRGOQ83lfHEeU1b3r54R8qrYL8U8bljE=@lists.infradead.org
X-Gm-Message-State: AB4q+uHJ1a0ZlAgi6N02V8dClhRcxft5cXvff/GdZv8Z1puDBodPNX8/
	68m2pOcsG/r773HWLZokpQeFoYWXMUN4qCWYPCcLhovNgqe2XKdou9RiotlKPd2uAPHmODnmIpb
	e9BOCnHgbpnxsNzjDD+e4aPldfQ62MTUeCTErqv7PMrWXaEoocz7ZE/nyWg6dhAMJ/+3T
X-Gm-Gg: AZFdTZfWvONDBGoyUWJld6weq1ijsrYhfoc743ON4YT+Fjn0mQraFqi+v6iA3magRyp
	Z1BkxG4pvXLrDai9i9Pt/e85/McXQtDmSWUPLipM0T5MWMRcAHcTUCwGPUPVXd0Fxb0rDage7PG
	sGWvmg+XwA1ibfs2KxMTycDoXHi9hQ9SPkKNvUyHK0ewuwZTlHXfC+4x/9OlU2J6vkpRkHUHyGv
	2BU5mS2jgKkaFdqoRAIyUwnJb2p0kj/0Rvlqu9x8TCDz94bZAv66YiFhVV0Kv76YQPcgexqvJUa
	867ZCKHXZ9B8u6Pz2ydmKt8RyyQZrgaN+2mcQArrlC0+4Sm+wJX0gGXiXcUIJLfs3J9pGP9eITR
	Y5FWkYXcHyGChmjkI7yhoC66/eX9TnR2lh1+09GtjNj5Z/qU4G3CMczlOO/Ze206Qge8Zi8GZ2I
	3P
X-Received: by 2002:a17:902:ce86:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f42c43a35cmr23318125ad.26.1796806821110;
        Wed, 09 Dec 2026 01:00:21 -0800 (PST)
X-Received: by 2002:a17:902:ce86:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f42c43a35cmr23317755ad.26.1796806820593;
        Wed, 09 Dec 2026 01:00:20 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:20 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:27 +0530
Subject: [PATCH v7 04/11] phy: qualcomm: qmp-combo: Ignore Type-C
 orientation for Glymur DP mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-glymur-phy-v3-v7-4-f4fbde8755a0@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=2505;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=R8brfovPGpx1Xpq724feifXDBkA9Y95u6kTZ7rv2cyY=;
 b=/RYZXGV4t/NmF3M8UC1eJ7lSMAi5FR2znIxtjbbwWYqarTK/2zOMoSsS6UPJfeKhBIP8+LrLN
 uvcm0nvedBMAcj0OQYwz5MYd9P3acrSo02v2RaOIxX74NBVHNAVILEr
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: cgFsyjKnGK8xB7NpGPU0zsjfZZ3_qbNS
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1918a6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=I9iHhWb_IStLGF-kurEA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX7PFTIi0kKQSA
 L8belgbhzuZHzpoAiJEGI8Lb/UQ3JPkSs+F5hQnERZENzqsM7ulmk9V4RFe+21Ut7AYdTc25uAI
 yZyZQyVCvbpK9KAYe143RSSArGGRHcPofQJNlEWsgOOX+lga4fVYqBPg9+OMOoMhG9JChdaDxVP
 DzEg155SghC3zf1V8U1MQ1I8GmGzP4/lCrcPuauO2+69t9vPTivNyu5RHfhvLMbfAXIPdBwCKUZ
 Z5yl4n3XnPApL55WFZ1J4QMXTRM6lzHJF0ZDJfpCC1YIrKcn6eVa91A9MKi44MqnRZnNaW5WF7Y
 0y15iE2urMdG3sX0v+YJxEeySb6W3I4TOHz1KQ44WQZr3yBc080tmwl2uMtKujolV3QEW0ue26j
 zJJfUpfs1r7MAzv5THusrMRaGR1nDibfhED4WqhKr/Cs6G7n7WuMQUSq8c3CqGFGdYHNDhxDzEl
 BSAltLD3wpLLG5t64Ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX7Si4MpxUSDhx
 XqyE5cVu1Yqpd80cDrNO/4yggdzz8cAo1qzIjbuUS1c5bVRajIWSN3WoPur5yttP+TOqETXxWnZ
 hgBs9V9TQGI9CtSXolrGCqpNEiWFI2E=
X-Proofpoint-GUID: cgFsyjKnGK8xB7NpGPU0zsjfZZ3_qbNS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010023_330565_4DB9F3F4 
X-CRM114-Status: GOOD (  15.78  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Glymur platforms use a fixed DP lane mapping and do not support DP PHY
mode reversal based on Type-C orientation. Add a configuration flag to
ignore reverse orientation during DP mode setup and enable it for Glymur,
ensuring that QSERDES_DP_PHY_MODE is always programmed with the
fix mode value (0x5c).

Fixes: 815891eee6687 ("phy: qcom-qmp-combo: Introduce orientation variable")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index a51e5d6fe832..916bf07e9aa8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2568,6 +2568,9 @@ struct qmp_phy_cfg {
 	int (*calibrate_dp_phy)(struct qmp_combo *qmp);
 	void (*dp_aux_init)(struct qmp_combo *qmp);
 
+	/* Set if DP mode configuration should ignore TypeC orientation */
+	bool dp_mode_ignore_reverse;
+
 	/* USB4 specifics */
 	const struct qmp_phy_init_tbl *usb4_serdes_tbl;
 	int usb4_serdes_tbl_num;
@@ -3432,6 +3435,8 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 
+	.dp_mode_ignore_reverse	= true,
+
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3625,6 +3630,7 @@ static void qmp_v3_configure_dp_tx(struct qmp_combo *qmp)
 static bool qmp_combo_configure_dp_mode(struct qmp_combo *qmp)
 {
 	bool reverse = (qmp->orientation == TYPEC_ORIENTATION_REVERSE);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	u32 val;
 
@@ -3638,7 +3644,7 @@ static bool qmp_combo_configure_dp_mode(struct qmp_combo *qmp)
 
 	writel(val, qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
 
-	if (reverse)
+	if (reverse && !cfg->dp_mode_ignore_reverse)
 		writel(0x4c, qmp->dp_dp_phy + QSERDES_DP_PHY_MODE);
 	else
 		writel(0x5c, qmp->dp_dp_phy + QSERDES_DP_PHY_MODE);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
