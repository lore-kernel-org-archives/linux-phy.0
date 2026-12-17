Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCA9606A32C
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iECgC0kn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvyVkTcF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8Bjbxo1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vMTlGVI1xozg9QvJbIfbLdk4mucvMV/22i3Ay9YF3Cw=; b=iECgC0knUjy2XPMNnbc58IhPN2
	4TI8rHq78Dv6jVJayz2wnrNVsfKb4tm6CTRjU2K64A2xlpEkrTVAgjI4ilsnofCyt3qRtxuuDVP1Q
	cOKnP4Y4Ssqm/zKT+Dr8+V6t3Ip27hEpr1kBP9fzKWHpi76LHuB/F45WDwkh1JT4LtmRND224gNQI
	AwrvZ8qb7WH+JzngzUa2Z5pJK1KcHc3GCNFG1VuYDkXT+2USr4y18CZP9emZWWiealQqorkT5GyxS
	dd4ZzjTFUF1/uRvYMYV1yTN1okvIcIT7Ecx+XnWxrIrYJPJufu0avPnWsyKNZp0aWpmcrYzvXYRIK
	8mZOfNZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe57O-0000000FrtI-3tBU;
	Thu, 17 Dec 2026 06:37:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe57L-0000000Frrw-0b8s
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:37:33 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bFM21318042
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:37:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=; b=lvyVkTcFY/YWsvon
	cWu+hMzI+lQZQq08BSQ9oiYkUhJQ+O5J4/CqHcWzCpFFMLsuS2GiAZNYmv0BJorK
	7w0z/p1ExYSsvVQcPEGb3y3IovInAEhxzPJae3U3iHoT+i6cRrzPoVpuXc9l9kKp
	yNBSEuo1nsTRwo+Zimv6YaBV+co8Ianpqgo1XouGQ+M+XQNijEXDcaQd9el+sGJb
	7pw3PpeC38gG27wEjIZQV/b3LmAt8bXbuSuivAXXg9sj6oTp9vWn6qDrQykDKg6X
	p8yw/itFBLW0vrNz8xTLX00RLnElEBY/4Vbrn7SplCY8IK2j5/XmZs1/JA7MSxFL
	aKBRbQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cha70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:37:30 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso5047695ad.1
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 22:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489450; x=1798094250; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=;
        b=F8Bjbxo19B+/E7+3n8cDY0EEgiNBDRWFLb/KM/v6VJd3jgav7eBoXXdBtL1LhzvTN6
         eo1DntCwop3JEs2gjuqRSf2yKlkFBydDOaJ5W5X6yUq4Wq5sQEwxrGC4GMx96DJcyO0X
         gppoo1fMC5XFNRhK1MN6YDmf8vHUZbfsNUuVns1LHjxMrTRBsq8e3KfDGwqKd2nB8GUo
         +P5jhafhPUPFMfmcsW7euUnWQEFpmgbQRhEMMn1AYskpWso+DM8Yc7L183tCL1n/vX01
         /lMlMCtv4oBqKaEgQPuO+6mils8mC7uXolSWOBGbnayyZn1WnvNIU7V62bG1T72tNHyq
         UU/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489450; x=1798094250;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=;
        b=eE8CAT17PdxRbVuzWfeH282oGArXai3GOObD2vFSTkAfeoail4xFmIhWk7HX9gzpmo
         K+xNO4Of8ocYoY5ebhpd0RpKuZMN8YNwyqB5uYLLmHt94ON8ZnPjSnyFvLWe97uZDfjP
         3QwJEWUvkPP0OS+eccVXuwfJFxLLpebpefCxFtp+7k3Kg4KMjiGXcI7IVhflyrDVZrSl
         T+iQjkBolsppbx/NT0NYKa1YgicCF2m4dRbh7WH+oHI9/3SV9DOXXlyMvSd8dH6DALub
         FWwACxXJPX4yFunlPG8vTPwdtEeKQ35tB+MrViTXqI9h1rv2ciAZjucr6J+OA/QsopUB
         uhtQ==
X-Forwarded-Encrypted: i=1; AL+hErEociIvaA9wQAngQSGRYs9ca0K8PrjD0T7eFtFvjDrqct9f28rMG5c4YqIboAj2CQdKgFrDYzLTemU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFY8R7kpqdtst2Wb8M+OJdlm5GT+eZmoZ2Ls3nVBYNEColHHjfY
	1wIU0Ug2h9AEC9M4g0GbD3yk9Nr8+2z8g8+71PcJxcr8Jutg2IZi9WJZlJcad4UfJHNXx7D9ZGb
	h7nhTfIgUZ+BcguecsGmVxl/rJ0SCZexmkook7qBlj73ROK8SwUox9xsKUrHNXc+fiuOw
X-Gm-Gg: AZFdTZfEVRyFsd3z8qLoRu2NtcmM5Isr+khthg+9T/ORsO1j1VRLkSdY1gvKPbD9WrD
	249BJ1Sn24Ib5CA7ysIh99oR/esP2VvRvhlm9hn9vn5TcuLm2javb2l393Um11vgYUMkS7QlbNp
	rgriweqpNCmHvPytOiwao8542MxjF3fIip0FQ8VkGUwtJzLpeO3r3IyZ/G0FXBMAX+cb5l/eN57
	OhU6/AOSda4Eeo32ktvPGdPFhqu3MTpinGCoe5OpgoRIUCVWUUowTtLapLcYYRrgH9dzA4Ji+/F
	ABHCbfviVsXxeuz1GJl0LVILzTn5EWNGaONbySe0vCHnR5SeD99i+npfKaVlT3n8aseAab/lzQD
	bkcKyq6BzD+O/rT1Du5IE9Fm4aptxmJPN5ITdyKIseddRmcBmYnda1C1HApu0fc/hSJl8GbBjIR
	rS+6S1O9nyFFg=
X-Received: by 2002:a17:903:2389:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f548ede82emr8412185ad.67.1797489449838;
        Wed, 16 Dec 2026 22:37:29 -0800 (PST)
X-Received: by 2002:a17:903:2389:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f548ede82emr8411905ad.67.1797489449367;
        Wed, 16 Dec 2026 22:37:29 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:29 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:26 +0530
Subject: [PATCH v8 10/10] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
 init and configure sequences
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v8-10-404b959b4d03@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=5411;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=OLOu6WbLMq1SM8deLcasQopOKOrk7UUd9i9uwAhWKCc=;
 b=hks0AW5/o0b4A7fgnERJLS1X9AHqaN66vcyRe957S9el0g8ryqB7j5CWa2Oy6q5rQ3h6Z6Pdz
 w9lwG/ApIWdAvDcs9ZlbLUMGi1qwrbtUFt4rQlHy0+2JUi9iFishoiV
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX7ETL1lxrw49X
 x8TpGarzpMS9hefajROSkE6gVlcKNEZ5VN7Bm2kKxzHNsSeqAqNeoBAJTR+PhXYidvpTFqKwHjC
 sGphWv+nSlpjUtF7o8dcW++1jXgX6Is=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXzshZdyBAyC/c
 NgO8tDIdD6BR6zMJ4/7rvRlKcYHsnKemFXuk9wojoe6BdbkZDoE6KM7X6faRwnSfaxlAlDQGN8E
 oSci9PVU+06Td7yh+aLhRWRWfjbIY6cCNjgidZz5KXIT0GZSYTIsBcc5JkX5Fmb2QmOX0yAxPAC
 8sICinBUss1CLaFrvJS9BQ5p5uan3yVL4ObywG33MMEX00m7u5P2PJAvDtv+Ag3DE5N1x2EouFe
 PIHTEHClXxrq2/v5henQFST5zMrldW04orH5XzbX7Bs6I9N6u0MtUcF7EkqGar6R/Y2UrZuOfjc
 Si/HWmA/LgZKGQ4i4QDXk+VaedQSAkV13srXkYvPa2DpJlY8iOkN7xHsd0DE8D4DQdbZ86MVgd6
 Yuz2m9w3w7u0Vt+eptpq6fBNIQnOujvJiSBWwDxuO+92H3Hm2hHctyxyMEH+VnENAVVJdYH01Hm
 MxYg4zGqy9g7g0Vy+KQ==
X-Proofpoint-ORIG-GUID: wsyreeGmK7eZSzz3d6taBHGprIqEtXLE
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23832a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ShocUR_Qg8epsXyAbykA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: wsyreeGmK7eZSzz3d6taBHGprIqEtXLE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_223731_912397_9E8E73B2 
X-CRM114-Status: GOOD (  16.27  )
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
  to correctly power down the data lanes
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
index 2c5c94a1b54c..91b2242b1590 100644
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
@@ -4151,39 +4154,52 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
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
