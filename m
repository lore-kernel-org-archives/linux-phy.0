Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCF1606A329
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 12:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bjmIfAuH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj+By/Uw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kN7j0lQ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IuxizxI2NvUOU+l7wgMUBD9oYOcDgdG4tcqVwGXq5p4=; b=bjmIfAuHJ+796qN93NwBvnlegm
	sy4IMPjT9xVgrgHiV3vw/MUFi67lTJ7w4mpwnRyeHqzFY0BMUUyL7vPJW3gJRpmcdGRxo68MhQ31H
	0GDXkAQ5UzLY2PVqVxv4iEeKTDFo7mVv4IuHjPxFm5npF3iDG8M7uKFxlHzmCKPeBkqun4I3pOdVc
	oYcVBM97BqEeRQGh9i8M6WkgKMH9cSB3p87saZ7MAouAFUWDrJOX71r8qm2sdvDLldbXO2J9fh6FX
	wmJ2s9VtuQ4dd1mHTShPD2YxxzGuJB9PwmeQ044w9IWBD2gXnfSYUaVBW3oWPE7zO6ucAO/I0Fteb
	S5SDWtYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3Q-0000000Gof7-3W2n;
	Thu, 17 Dec 2026 12:57:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3N-0000000Goe2-18J8
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 12:57:50 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQQdl1322427
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:57:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=; b=hj+By/Uwl5KDY+Nq
	xg80eGbmRUweSW3S74i2UacDQfw7rFJPSJm2J/4B9A2WfpL6nvLWSg1j2jT3814W
	AbPvf2jbUm0imsYjwoEBgbQBfyZ6yQd7+tfScrsvfCp3P/EMFiYgRQCz3E8ask4o
	fvCpn26h7+AwF4PqR6r7Wznp9/h4tNG7ZmrVum6/w5xsDP9pkxWG139eOM949T1u
	pL1CsEOZW8j5znHAVLqnSsEfUW9OWu8oBWlvkmZbOGOiBgc15oG7Ij4ayZdJBjNA
	ovVhM4b0g2g8G/r3S8pOyfcAxU7jJcmcF01soIv57CQY24aI/nvEESAd56THM1wn
	TnGktg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegs4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:57:48 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb86c39250so551374a12.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 04:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512268; x=1798117068; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
        b=kN7j0lQ7DyCi1+LNkDDUvBgW0ru+PwXaelBf/88swfRhxdL491Je0uwXELYtT6l2Ec
         hwN5GvG4e6UZ8RKNw+nUsKdWDoxGZ9vhLZytNXmCLDoA/o+yREv+c9LxKQqcmePSL6AO
         ztIG2N2wKYVLLBM1M/G91bMtCluMZ0EzjOVoIaRE+jhc9mdaLFDA0XSP/lHvYsm4KeDN
         l6FmrmXpqG2u+GWFVDBp+SfC5T2zwKPPqNfEm2f7A3NnAldTqURvHzainYGwLEbsU3WO
         sTFpocJej0bxgJVsfbCQ6D1dW9fjq2kVgboPgteCWjGlQk5r2jmbLGUOP+Cgi3+iwn6F
         g5tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512268; x=1798117068;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
        b=pU0+eAVOvcN0jYf7DBYgRFB83ja/xa9tlx/LLny9ZJdgFoKNAivUzfuBTUt1+4rzdw
         LwA1F8hjxLL5HpdFhpA99ebdhNQmHYOGuamxp3H+Jy7DqFbvt8CKOHVcw6+qL3OMq/NE
         dXWwMJ0Z25r3HxvRrgXbcnXgJsfjokyhzRE6zpSk0wsAzuc6oLAA1i3YXWT9LtOXiZbt
         OdP+fmCP9py/mXWJOfB7lb06XCJcwsSV81hlsc4Uk1Gnicm6BY8Dozt0Vhlxkl81Qo0k
         trZ/Hewfc3Z4gPszTkrKz39jrhO9m/4ULot1gpiNvuM0+bDzcc5mVc6rjribzTkZKunE
         f7ow==
X-Forwarded-Encrypted: i=1; AL+hErEHxYPhL1Waf4bBGDUE/F2dwf7WNBaPe7fUYlTMmRUV1Q+0V7oRYFD9eCsCI2umJVi2CHhpuMzJNYs=@lists.infradead.org
X-Gm-Message-State: AB4q+uE/wRU82y2WlLrnfrAw41NX70Hy9c8pjfIvj3LwIfOSCHs12iMl
	8KIBGVnQV8p9SqaT/BpihNbLqiEN4ogCRZb0IGoEDHVqxmvVqzEvScQUvwUNcNBkJqPrK/RcxmQ
	38tfVAC3W0MvyodQp1JGeaUNkypvg7VoaQx23546aWST0KRUOlDy+yr1kwzR1NklrQ+Nn
X-Gm-Gg: AZFdTZexz6wEZdEhrLJnmhD24ZsX4BAxeU/c68B2mwAgFJuj9iEXHUFftBNCWa7SwcC
	mIzjncyrDEhFmb/Q53voBZnWznKOpUuqQE+RMNhGTi2NhZkiTMk7kIglMKXuIozf22T1774saSk
	JAzRldsGLqYFDsgDN+IcpALJvyl71+08XwS77SGdr/Fe3E8XGVziTlIQzYjWpEt7+as3D4s/krY
	+eO3an6+3YPCvPVSvHaGlvdTUwmBe4OiznWSg0Pu+LfVO3gWM/qBislSuXZgAUeQNn2HQ3GwZV3
	hNBxJuqElubC7+ZUS2aJoaXzWtTcgrqRLnbdNFFQbkJggDv8Gfm1qj6bHyxJQg2JwP6EFxeN5PF
	CCE88+rdBpQxjt1QpgLslUNnQtbhfMOMCqhVPUnM9nm73YSPgmRtZnIX/68ygn4XPYlCpqb1mY5
	hacCEmokFM1Xg=
X-Received: by 2002:a05:6a20:734b:b0:426:6a79:e66c with SMTP id adf61e73a8af0-429eaca4f90mr2018237637.73.1797512268037;
        Thu, 17 Dec 2026 04:57:48 -0800 (PST)
X-Received: by 2002:a05:6a20:734b:b0:426:6a79:e66c with SMTP id adf61e73a8af0-429eaca4f90mr2018211637.73.1797512267474;
        Thu, 17 Dec 2026 04:57:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:47 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:07 +0530
Subject: [PATCH v9 04/10] phy: qualcomm: qmp-combo: Ignore Type-C
 orientation for Glymur DP mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v9-4-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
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
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=2527;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=7KJulz2p/JqCOtwpDpVUAq+rwYAPQMh4IuAgsxDCUV0=;
 b=I3pWzvqKgWCQKApzdl1QEKLAbmcK7qWrd4LGgtN4apvNPZ78jIMwHcQiKWCF5fuZe+gW1qcJS
 uoO3zgxchDpADpO7MkNEJkPksqb63Wyrmndz+0qKo4DIoGS5JOCzK7w
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX+0Ww0d19JSaA
 4adl1Ab0dTyZgA/hdQjE15vKvMYVZA6W9CoWGagH81zgSOSz+BFnUsaKx4zVLLPZ2wm0DaWUfKm
 3MZiIpQeEDxk2kdpP67GkIKHEAf6kZc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX61YrKdcNdbEU
 bMtGzxaejbEZVATenSytF8i9GFnNH9Vi7UR+BJB7+NkXN6b5g4k2DiAiXWWCZ1BYLJYU35Mctp0
 5wK6O5biMwcwReFknzskpqSidwAfuydOMAwx6XLmBMaYdi2kvvsFVbkR0HYxKQsPByf0P9TAWdm
 fF+AL00NasTt8N0jECOEBNKxReBSA2D4iTMW79AyNH8a3dIDOBOBX0D5EQGRouf4yMgLQ/y6Dt4
 GCt97/IwbySBqTr1dPe7BSilqKnWWYrDdKx51IWAd3hjhYwLeWubUCe83O63SlF7z/eUiF46kQs
 hgA5SPmZu7TNlLPEhJwWAXP4joinHb5qid7sJhhyiYney2u1EpA7QiZC2FTxi5Y7RHquXQBj98r
 3w564GD/vi/aKLOi2YcDv3cI9j0Dp7kOuk/xDcleWRaDHTfyrj3oqqC1B6VM/kRxv0xhQvC866k
 3DLEASWftIyaS+TdqxQ==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23dc4c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=I9iHhWb_IStLGF-kurEA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: QGA5TYldf83kjMDMGip0rNZ8g2fthDzf
X-Proofpoint-ORIG-GUID: QGA5TYldf83kjMDMGip0rNZ8g2fthDzf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045749_324759_0D1F51BE 
X-CRM114-Status: GOOD (  15.27  )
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

Glymur platforms use a fixed DP lane mapping and do not support DP PHY
mode reversal based on Type-C orientation. Add a configuration flag to
ignore reverse orientation during DP mode setup and enable it for Glymur,
ensuring that QSERDES_DP_PHY_MODE is always programmed with the
fix mode value (0x5c).

Fixes: d10736db98d2 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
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
