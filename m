Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAD5606A337
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 12:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bWLVgfz+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IT22n+Nd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ezz/mKt5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RTWzxYuQnO5Kzl4ciXwBhJCM3QuTK7Ozx/QtRDbgdIE=; b=bWLVgfz+mdhV4/iJNsKSOreKnS
	iB15U1vX6/P27lMI+PvYGcdSMofaKAMj09BfFlB1toywr4xY5cqWMl4FADf0H0GykQFIGScACreFS
	3DwPtwdZGYLv0t+VX6C8GVqwMA7fHJoesJwENlNKCfLPes41D04sMzPuDDgAVbF6tFt50ZyQC7N51
	xtQgIuq40P7jFBou5MHHhQ2pCWBiTDfZbgcMQYiuT9+qD8TjAAA+9sV08MJJz29pbjQ2mSvThWS5Y
	KaMHFy4eAtb243xGcbvw074NBELPGsNePDgMTZx7xIWRwDfivO61S+Of6o2wDt1txJSIsvSDb/GQ8
	YOLTZjUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3k-0000000GolI-38Iv;
	Thu, 17 Dec 2026 12:58:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3i-0000000Gokr-2TU6
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 12:58:11 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQWXo1937722
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=; b=IT22n+NdGPNXOkeQ
	BSUEzvUCrVmA1BbuSjA2ZE+CJl0W7+0AWbzAJhKlGcfeQhQrlo+yuJVyobcj5r/t
	navjP5cFn5Qc/RL+jIqzerWUfDtSDTZKLLBtBiRaXE/CJbUhQXCIeFyVm5Y2G57p
	gZc/P69HOO0xf2gWKkrur08lm5kRS8mPbzwKlOvtBPQOgtlEjbMQ/1VD6UcyagRr
	sxF/cvmoaTe/Z4e61CQfzEHtl52x1p5Z9wx2QZmIXC1t43aZqeE6l4meRE+gpzE9
	DCilBlYyJtOscCWVmkvAF48U6sZsed/K2arH+Bry7/h8YWoPXdf5X/21inVx3lna
	lI5Z4Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsn7m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:58:09 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce3e6d577ffso758605a12.1
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 04:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512289; x=1798117089; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=Ezz/mKt55MH3GmUmxSzeVM4tyoY/SR/m7FQ6t4nhluRUBqi8B3W16+KpHeM9fTROIP
         O+efNPXnu8LQuyDXfdTwGVlRZ46CdF87OJ9NNTRit2QDTvyiGh9efL9lSyiq4yfPQYjB
         Z/zrE21vtoQhnJf4PoRFawr7GRD+SWHsC6AJR1yKX2ZxBJJ3uw2EzjCZ46/J7W8vb/je
         03kuG9lf3Ah2+f00dx2nnKK2ymeKgRq662nJ9WAnj5G/qMbHrtHCyL8B0VsloIp3/we3
         54PBKi2DTCzrjL6NFs4IO9V9CGJ4wtF0PdQAUspTPDlmRMDHagF6yzgF4OshU+5TWVE5
         unVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512289; x=1798117089;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=QUNYjSq0Xjj0hH2Dtq4Uz6Yp5ndwtgPGQMmUwqKB5bvVN7CAj+qyo9uZKD8ydkhmHS
         RmlClqpYl9BkSm2+upzoEqCRhXblUWmJVbfDuSTzRff4ucIs4cxIKm91mV9JI7+oawOw
         BeriUuLIeQxNIC0eO0sh69+brqJlhrAUXFEU5IiGQG4vIeRrZHGdj6ILS9v5t1fop0Nb
         WjdEwrMqTa2WWRFKTsxuyj8xohWicbZNnwrReuwzX+a82CIUI9fSAsTugKVa3d75bIaK
         B5FyKSPiuVz/T+2T9cRMz4A+P1D7YiQpI1Fb+OjTIaz1TlXQJB5bqEjUrcdF5YXd7zTe
         KZzw==
X-Forwarded-Encrypted: i=1; AL+hErEnmJHQVFzBpTzvqKCOUFn83K5fvl3UkyVVv2kaXsG0s581aBzxW7CyDKgKU3UojeKWirsYGzcnEyc=@lists.infradead.org
X-Gm-Message-State: AB4q+uHcPDt2b9k85YkZU/Ou7U86BUzZ2vWRQDfHjuHtRKnCQm02U2dU
	F2gfTi4wdkD7GSTfhle9T7IwbF6euBsjw0nSq1r1vMAeFeaQBUNw/xqz2zwcu9Z/tZBXZWtQvRH
	bQbxb3FIUKT7k4kpFk6+/wdR0QYA1uwyB2XCG0Lc8iXlNw+7AQxxvi1q9sGbt6Gid0/wZ
X-Gm-Gg: AZFdTZf2u+syjN6Dng4tDPysMh0QFXkLEKd9s1phGy8POQ8X7MkjWFkJjBBFowNztmr
	Cb9x+Q/1w+S9D8kfwlcaJFe/aBXrKwQX4eUp785T2vLwNz+TCFELFnnmd+ve/se1/zfpa635pgx
	52Dtq5r8BceNXBSD1hH6izVxr/KrkGfPEy1ZayYsrwzzpUQ0fulrCHs9uEY2lJ6fx4LjKJ3tD0G
	/x6Fg4fFB87pfRtqatdbI+geM2qsKdGaZ++dN/nf8c4Iq88GwFOhDEbMEA4aA9yfh+JtBwV66pz
	mA28FGpZgqTIz/TqcH8kvnV0OcPogXJTuZ+MwifSFn5UmajmrUjb5TheXYiHnOgoUxa50emmSAc
	XqKwCSvN3jE53yCLow5V4xly9ikrG2llgfhqeJ2/knTsw0jMP0NKEWorvpAKMVu8kqBG1+XLsdJ
	iLPk0eMxLeV/0=
X-Received: by 2002:a05:6a21:4e02:b0:424:fe1e:ed18 with SMTP id adf61e73a8af0-4295ee89406mr2551425637.15.1797512288603;
        Thu, 17 Dec 2026 04:58:08 -0800 (PST)
X-Received: by 2002:a05:6a21:4e02:b0:424:fe1e:ed18 with SMTP id adf61e73a8af0-4295ee89406mr2551405637.15.1797512288119;
        Thu, 17 Dec 2026 04:58:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:11 +0530
Subject: [PATCH v9 08/10] phy: qualcomm: qmp-combo: Remove VCO_DIV
 programming from qmp_v8_configure_dp_clocks()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v9-8-d3562462dfc1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=1791;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=Jm082EUGxjb35Mi2C4/Ug1uiqIQrn2mXhESQU2+GZBA=;
 b=R52Phgjz/hTbQey43EBdAS7O92+Q6+5KANCksOL30v7+wCIJhav3ttK6LtiNHQlulNzApdEyc
 GJ5l5vjM+OzBkX+TxxY6WZPLsVNbgqLQSv+1tqozeEIJqODwMZ14904
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23dc61 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=VniZYPIeq2n4UU9-3AgA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: NKRiKHMfQzn_NIahLZPIotXerioOHLBp
X-Proofpoint-GUID: NKRiKHMfQzn_NIahLZPIotXerioOHLBp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX+hd0R2ya95Pd
 Jn2zCQeQEHutzKKn/61Q2BulcwapuiyVktzE9ZayH8XxIZQmW0Suk16SYmCMjsPOCE8xaLStR2x
 Tjq0vXcnhAwImFq6F4TBi0RZlHHbYvgABFH+/WGaA6dDmusypEMFsSmO8dVvT3EUAYfvyPYsDbE
 XqqrFrupRo3jjrDkACLxhfqGXYxvYTCM249pLL00ch4TlMIFbsml4LI7Bul/tU/bNcA4vCxE1mT
 K+VNbwQglrJbjPo/+5mr/jXA4hAJhGZ/yLgSlY+ibUc2pvPQeQkeM3hNTCzqxcNbIbn64ZzKuvI
 O/zMuztUkfpVoF4AH5FWeoBxuN5qIzmCsowvCc9qeJMuTQK1VjCBYUddQpB4tcHsBcyeM9sfy6X
 CyrRDwIN4rqcJvdj3KFY4qkxJyVBQG9zhzhPUXjMr+7KL5LSd7S7SIZU2IUx33mTIV1JGJ/s7lo
 ixt25kGw+Bm4/khHVjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX7QFAJIctNm9j
 YcfzuXd6JEr4IKlGnfXuA4Pye/2jUaK/BLlQKtD32pWdUE/WXvTnv+mmeWT7A/T1IYerlnDmTWZ
 QzEAzmrJE9mNKya0ml5COBsfGUod6oQ=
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
X-CRM114-CacheID: sfid-20261217_045810_740990_1AABC79E 
X-CRM114-Status: GOOD (  11.24  )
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
