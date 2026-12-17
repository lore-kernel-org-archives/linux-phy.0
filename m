Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5990F606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 12:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qZXrlkB/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fCStDjjf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NnuvAlRW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KFyFErHhqNelsQa8uqz6BBXMLBQN8Qk8nQaRULdyBnY=; b=qZXrlkB/Z534/4Cvo7CFO9E5rd
	XEEFlfEuLIDC+mEGPD5C2KAkRPMMJmhPLejeVTGNErNzHrYvPSty31Y2UJMN82/kaNXyNK/Q6cf2a
	Cvw5Dq4rsH+SuOTNAQykxsuveV959SSKtvTnI3wWrB8qZzoGeW8U7m3j8i/QHkIimHa0lNAtKVSgD
	wv+J2V7QnR42NPwusj1niL9ecxSgcm5qMcS7zphmLgq9RfQfIsgC4Qd6AlcBwC3Go4pO2/w1XLJTH
	VQTchQoyCS/mfDCg84IWq+7unLEd4TKf8XGCayHoZpnpNnEfOPO7arfFmIDekiWrwiQVIjMXfuISa
	X/yvu5fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB40-0000000GopA-0L4o;
	Thu, 17 Dec 2026 12:58:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3t-0000000Gonx-2LWz
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 12:58:26 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqos1938077
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:58:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bu+00ToDjJ2p7VayiuIOvzvkNIwqp7ebLbuNWYAfw6Q=; b=fCStDjjfJHXSfkPT
	t0j3tnUf8vrCjz+UJCtaqA2/MkWDdJoSuKD/+y1aaoCjFSXrXZWkdxOqJAK57liT
	VvjpxBadxmPA3OAcU5MNRXf5bKtwiAP12DI1g44XcyKNh6ogrZZDoN1zbuUsk8j5
	lWHshjluqyWOK25/R+d/y/x+pE9OouXE6jvMkBkMoXjmHAj1cjm5vt4hOyjiS1XN
	/E2viUpYmbC6uC9ZJ6fDAC6Fk/H4KP6Xkepb4F0Ka8ZXFiIVcrcACF7UCLDdfrhs
	m3L+Q3BjeqKQKoaPCMdSpIpHyvpGbB0b5Ib1xfNyNn4bXeslSJBwDy8dmARSntRf
	UXH2Dw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsn8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:58:20 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1b324c797so446079a12.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 04:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512299; x=1798117099; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bu+00ToDjJ2p7VayiuIOvzvkNIwqp7ebLbuNWYAfw6Q=;
        b=NnuvAlRWTU17sZO55SVX/CPyDR8HTmiwvwDB4A40Nc4fKYnBeSqbXHP5f/tKPsbCfu
         Q7H8pNaowWtgltX6mR3Hg+iiYbrr7ZNdgZJAqU6sxmrzeOcRdEg+gHoLCPxEmaWlxwra
         XVlAbmZhFzkg0c4ZV3nss8NfPjJ/vqttdEd+KDDWqiHr5j0PqTnn7agdYfif6UV616NT
         9d9sseB8t+V4Z+N9TkXzIYbsnodAVjL3W0kXikPRj9+4MjdeoWrXq3bfKU/nzrNaTPG2
         LI1v9a91xbMty7P5Aa5A+d1oib3oEUA5LXczmo/L3jOULoKYtiyjM4JrtrVRR9GyOEp5
         qcbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512299; x=1798117099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu+00ToDjJ2p7VayiuIOvzvkNIwqp7ebLbuNWYAfw6Q=;
        b=z2xFjguUOIQ4L2yG4ramZ19rm0Kla3E66ydgzREqYJgY5xoTpUUlGGBL0MCWsZQO5p
         oRXAHWbkWf/9a1oGZyN84pHdmR8zMpCSmF1sjapzHzlvsQ+B9YiaxiuBb7NimpUBVXq1
         DYxDaD8pdaZ5yZ7mzvlWwTvNcKxJCO2KCrz27bIowpKycFR72AjgMIGFUjIt1d7HNiq2
         0IWTGBRQyCWLUgoXuEHzdU+VkGnx+tHPArQ1FzIJ8dEceeJm2IXzTuHfWcRMLiQWpuIz
         zIHAbxz+FsskuC+7FdjGbYE9+nGo9oNMqtJzkPTQAPZb61NdoMlZZqgSGmPTcUC5tMQ+
         ew3w==
X-Forwarded-Encrypted: i=1; AL+hErGONnqqT0odK4QcZFbHKFltLcZ8qgK6ud/xWj33dgnTEX5T+RphYPi42Y1c/Im4MgVcqP6oB4lBwXo=@lists.infradead.org
X-Gm-Message-State: AB4q+uG36JzydF6Q4jTxfyyJhwPIp6khpZE0jZyDNCWk+xaaJf/OfDYj
	DBYfx0bJdpujuOEh9q8WGCIO+M08neqrhTRbjjdr/33Yx0pahtA3VQhSp9U2AxshWtO1u2IKbHM
	uTJ+vqyMQT2tkCR2io0j9glSeTOJhqqcbuEXBDhKctiTTmpkbWbPhoytE0WDoDNZYKJgW
X-Gm-Gg: AZFdTZeS9ev/vxPFj3BgfPImTaPwEsRHtUJL0RHAtFLnUlTW2uDhUfw+yaGRSlsxyEV
	hpsepx3L3eI/lREqKTu5Afg6jnFPvJROpThdJ9GAHQH8jAhb6yJePG99dcKQTgYrFCSp4hsHvVP
	S6MR2Vb6CEhZmYrQiAdPFLoERRNcp/hy+yN3Nnm6+jBgtNJfh/kZFAHpyfOYZKa96koAZcoVX9+
	BsG1/8szFQfNLDybEQxSmBx36g6IZXNPApFyDQISy6YCDEJtqTTEYDFmWlwVPDUqipy7zXD07jX
	w6MVT+sR9dIcuCMrdC5c2UcVKZTarmcFRW/nnbZDxqHt2x+YNs93TEOxEVp9RE70uEtPmtF1fHf
	CRy16MjwNKnx7beogzUXH3tst0Y4/W4anhkoYhKjow+qbHSyRlEzFp4wkY2igacXeUk9qqVKyCY
	r+IylbrJz6NZ4=
X-Received: by 2002:a05:6a21:e081:b0:40a:59b6:1e5a with SMTP id adf61e73a8af0-429e8ab20ebmr1771164637.31.1797512298752;
        Thu, 17 Dec 2026 04:58:18 -0800 (PST)
X-Received: by 2002:a05:6a21:e081:b0:40a:59b6:1e5a with SMTP id adf61e73a8af0-429e8ab20ebmr1771143637.31.1797512298252;
        Thu, 17 Dec 2026 04:58:18 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:17 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:13 +0530
Subject: [PATCH v9 10/10] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
 init and configure sequences
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v9-10-d3562462dfc1@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=5409;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=mASH1gaeqboxb48FSbUubzaqzCyXjCkpG0e5SRJRSkI=;
 b=E74uVh4uTU2j/uvLvg6JqOm4wakvoEEXrNOO5GPeOTct8AuZ9SKCqT/u6cNmwhV40R1IHAaPu
 BpCciIu3UHWCG7nDSTvmJYvyk5Bw1VgnikQbxOmsQNVIJU0bTR4Cvvf
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23dc6c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ShocUR_Qg8epsXyAbykA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: TxpK1X9OAI-nQYpKI6F0KrUcn7qfvBea
X-Proofpoint-GUID: TxpK1X9OAI-nQYpKI6F0KrUcn7qfvBea
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX6Bq7kfbALFTw
 a6y05bu00pVejwcFxVE2ipdj/bzGT7p8TZUSHPE4bgViz3tNvveNCQWrL1vo/JUdyi4XzDvJlwn
 A9W3DgqKOtiiq18rKR2/X9UAVGh9DY2F0ebt0jMRZuib744ICVQTaCCfVZ46FT8Sme0E3sxS3Dj
 cyHsu9NeqVPixMTfOyrb/LMhFBPj9FYv1ubm5AxPGNYbB1XViz5/N4iwcyMiqaX753fdlEjCDVX
 fNUmK6Oown1HM4uYsWMn9JRgVgqgoySvlBLTQh0H4Kg2Im/ebS2Z2u2ja8GWK7X6hjjSCQEMtmS
 P68KgoY8DEWYf2W45DYSGOvGBBROjEh+T9ytWXF9qvaPGZtqUzsVR8lJs+ndpqtISqYybcU4OJb
 /iARzkeiNih5dena3V0yPgxb+WrDH2VSenz+CP6iQgIY9GgLzmRJkOCcoTsjJlTQ75JfBAvjbH8
 7wwzDkBj9UUYGQNWNzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX8aYcH5/hIwvg
 MlmByUTef5mJEBdyVZhSHvumvwb3rvDkd1YGrUONcLC8IRNh99MBeKJ+CSGdLQlPTr08o03cL6k
 lAVqSa0LC8oPYyLmaBCQ6MRtBggYwuQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045822_188157_17938B14 
X-CRM114-Status: GOOD (  16.64  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update qmp_v8_dp_aux_init():
- Add CLK_FWD_CONFIG_1 initialization (0x3f) before power-down control
- Replace PSR_PWRDN with LANE_0_1_PWRDN and LANE_2_3_PWRDN in PD_CTL
  to correctly power up the data lanes
- Correct BIAS_EN_CLKBUFLR_EN value from 0x1c to 0x17

Update qmp_v8_configure_dp_phy():
- Correct 2-lane and 4-lane driver enable values to 0x30 (was 0x10/0x34)
- Add CLKBUF_ENABLE 0x8f and 0x87 programming for TX and TX2 lanes
  before driver enable writes
- Add TSYNC_OVRD sequence (0x03 -> 0x23 -> 0x22 -> 0x3e) and
  LALB_RESET_TSYNC_EN_CTRL (0x0a) programming for proper TSYNC handling
- Fix QPHY_DP_PHY_STATUS poll to check BIT(0) instead of BIT(1)
- Remove post-lock TX_DRV_LVL/TX_EMP writes; add one COM_CMN_STATUS
  poll on BIT(0) to properly verify PLL lock completion

without this fixes following can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
mode entry/exit

[   34.109482] [drm:msm_dp_ctrl_link_train_1_2 [msm]] *ERROR* link training #2 on phy 1 failed. ret=-110
[   34.111460] [drm:msm_dp_ctrl_setup_main_link [msm]] *ERROR* link training of LTTPR(s) failed. ret=-110
[   34.118118] [drm:msm_dp_display_atomic_enable [msm]] *ERROR* Failed link training (rc=-104)
[   34.118156] [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ 0x01000000 when not busy

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 50 ++++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index f00ef2db2370..e609815019dc 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3889,12 +3889,15 @@ static void qmp_v8_dp_aux_init(struct qmp_combo *qmp)
 {
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
-	writel(DP_PHY_PD_CTL_PWRDN | DP_PHY_PD_CTL_PSR_PWRDN | DP_PHY_PD_CTL_AUX_PWRDN |
-	       DP_PHY_PD_CTL_PLL_PWRDN | DP_PHY_PD_CTL_DP_CLAMP_EN,
-	       qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
+	writel(0x3f, qmp->dp_serdes + QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1);
+
+	writel(DP_PHY_PD_CTL_PWRDN | DP_PHY_PD_CTL_AUX_PWRDN |
+			DP_PHY_PD_CTL_LANE_0_1_PWRDN | DP_PHY_PD_CTL_LANE_2_3_PWRDN |
+			DP_PHY_PD_CTL_PLL_PWRDN | DP_PHY_PD_CTL_DP_CLAMP_EN,
+			qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
 
 	/* Turn on BIAS current for PHY/PLL */
-	writel(0x1c, qmp->dp_serdes + cfg->regs[QPHY_COM_BIAS_EN_CLKBUFLR_EN]);
+	writel(0x17, qmp->dp_serdes + cfg->regs[QPHY_COM_BIAS_EN_CLKBUFLR_EN]);
 
 	writel(0x00, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG0);
 	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
@@ -4145,39 +4148,52 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
 	} else if (dp_opts->lanes == 2) {
 		bias0_en = reverse ? 0x3f : 0x15;
 		bias1_en = reverse ? 0x15 : 0x3f;
-		drvr0_en = 0x10;
-		drvr1_en = 0x10;
+		drvr0_en = reverse ? 0x30 : 0x10;
+		drvr1_en = reverse ? 0x10 : 0x30;
 	} else {
 		bias0_en = 0x3f;
 		bias1_en = 0x3f;
-		drvr0_en = 0x34;
-		drvr1_en = 0x34;
+		drvr0_en = 0x30;
+		drvr1_en = 0x30;
 	}
 
+	writel(0x8f, qmp->dp_tx + QSERDES_V8_LALB_CLKBUF_ENABLE);
+	writel(0x87, qmp->dp_tx2 + QSERDES_V8_LALB_CLKBUF_ENABLE);
 	writel(drvr0_en, qmp->dp_tx + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
 	writel(bias0_en, qmp->dp_tx + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
 	writel(drvr1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
 	writel(bias1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
 
+	writel(0x03, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+	writel(0x23, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+	writel(0x22, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+
+	writel(0x0a, qmp->dp_tx + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+	writel(0x0a, qmp->dp_tx2 + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+
+	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+
 	writel(0x08, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 	udelay(100);
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 	udelay(500);
 
-	if (readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
+	ret = readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
 			status,
-			((status & BIT(1)) > 0),
+			((status & BIT(0)) > 0),
 			500,
-			10000))
-		return -ETIMEDOUT;
+			10000);
+	if (ret)
+		return ret;
 
-	writel(0x00, qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
-	writel(0x00, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
 
-	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
-	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
 
-	return 0;
+	return ret;
 }
 
 static int qmp_combo_dp_configure(struct phy *phy, union phy_configure_opts *opts)

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
