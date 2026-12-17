Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9510606A329
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 12:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QSCeZD+g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VjnHZiH/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gzh4ZsRk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QThmDbzNJzp+dZzdugUJHIa3tYDX47YiKzq+/s6Zh6s=; b=QSCeZD+gCIAt0RGGTAomyhc7PA
	2GTNA1swCofrr0cQd7LyqTwJuXh0VhvEZrKEALk7eBT0fjRHVrHnDGuVo8TRi/f7UQXbB8WRBBtLS
	qcqYHaAQWdkkB4/SVsUHZMsaWsEjJazBjgkQEt7zaXJsR4mx9iGdVnqnMdMfpJUlm50irjEUL4F+R
	DNrQDqRYk3YhihJ6UFBHY6T3taNQolU4cxDKieA42Oo0k3mBoshvS+X2DqxBHc3t7xIAtZ+FbZcQb
	hU2NFgEOn9nUWUDO+Ugg3fGGL84F4BSngWFtF9ZTg2YjLRtyzzHLP+N2+cKli4jlec3IuiWqpvS0T
	iBMtitxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3b-0000000Gohq-0Spm;
	Thu, 17 Dec 2026 12:58:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3Y-0000000Goh5-0Ztp
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 12:58:01 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQWF31937716
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:57:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=; b=VjnHZiH/ZNFhA7RA
	0OLj3Auluv1/nYvgpkKsLVNtE0ok9TYmGLA83XRTqZICvu6eRceK45gcmYjmL1ki
	zhMyrez0jg3WX55vnHhOZG+hbbvR21oEYM2me1UcTiSOoDA4maqoyjnIfdhMijEt
	U9FZwbVHJKUQDTIci2Z+HOaQirqohJuNSocFUGVfTMRFL0Yfv907ntRRDyh+obIO
	X4/fniInm8l2cb+K8rN4gOkdeBAL7PfYiFdY8zW9zCCVsQS/AgsdPB8W9Xarj4as
	WI6My9qgrioIrrZfqZCQdNvxLhkli9d10nIPz02aD89odC348+dsAbc82t2POP/3
	AlVRwg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsn6a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:57:59 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so1029710a12.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 04:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512278; x=1798117078; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
        b=Gzh4ZsRkAM9Mae7ju0R/TeYaGVRO7AANDfkLkB5IxukfC4IY2NJ5xi1S9RttoZ/WKx
         cfciNdh2A8Qnza4rpMqe4MHKelW5V4QaE/xDtoL2UILjz33QQYVIPSl/gifAceColSun
         Hn3tpCH0nsmN36bb1mjxI4wAcg6VJJLjcGQHDZt+WPBj7D9OW7SakYYRyWgEvCJFfGjC
         t6iwfofR0frqtIs1pQ0ZOFv2uGWpa6Hz7Hm7wyO3JwE/gYm0OLH//38yNlD+jduU4EXZ
         td8qUSKorjQB5PzhHVM01moZ42l4sTCDvtpvQyt6kOdpnRUxNrlxWsfcEVzhx7Mnkq3s
         rHeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512278; x=1798117078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
        b=lw52AG0MQ71Q0El/TobYZdgCgp9oCltBnsaT24IU3AKayGjQYDn4gQzAHwa26cd5wc
         6CaAmTSSU6/zqmm8ejpVEYIPRmRsEdP1YHAHyq8e10qCBri2syDcjs8kZ/f3udg6WXGZ
         THZprvB2yVwqqCy/EYzSFij5Qv6T7XM4MMjJt6zM5ahxoc5BY/I/TbbwMFlCEllqsyrj
         9bbWO6YSiNZVcqeRnJptY+Uuet1rQ0iGOPG849L8/pzNEQBjWWwe/ZxCg6Wb3dB57Liy
         ziL0WOcTE9eocVC6hSbwx4euko0pxjd82iNbUFzFXYBGB01sgb/jQZCfXR/14tAitiXX
         ObvQ==
X-Forwarded-Encrypted: i=1; AL+hErHjk0vDaJfnIm8Ovv3bJ4mzXjvftobqW45aZtJ3xYEVCO88BCDj2YVStjuODsSI6MPr7oDUx26LC8c=@lists.infradead.org
X-Gm-Message-State: AB4q+uHoX2ixK45Rd/POQurD+45cuixiZ55Z5YRJQYfqp1mmrFJRyWfe
	SoY9gHpm2V/EFWJEEzG04Y3CufN7KHOOs6/jtM2dZUSxT2JufATMDoQ4MiH55QfuxcDn/Zm8FL8
	iTX+Q8HGbKQXxS0yezDAZIsqhgyyQc6ATNw7MmSGgzReaebOQkVf3bKJqQcVzID1gSRwq
X-Gm-Gg: AZFdTZf5mq81qRlLJBiNo2xosCikcnbBASad7y+uAhg9XJx4J5rsa6O41Z33xgBRGDU
	QxGEiaoESPR0LeD7mHcCTG/5MAFTZJgt1mJ57a5d9yMTCJowsPsLb7zb3fAv/N9XFuUBF3qfYwS
	eeC1qSAuxNTwe+KzkTXtiB4JnFqvnpJTT38WW0EXeaORO/490RLa91dmVDeMcPC+zk8UTb9ERva
	56psWKgKPyQmdKjH5NHKSen1OzVDYU4d17hTrl+vkBBSoC7qFthB5EFxCUXhqk+315cS2F1Kv1l
	l6uxCex0/DcBZFPR+CJZHPS3c5DZv70l83s9HyaZ0RA5qe7z6cZJJcK8NApbEMTy4PEBeZ345F1
	tU1cKfijiurSnBCbR+VuzE4ty46013Do+ZouVBS+CiVCeNQhJhHaJdGET6dpg+hKAihrkVtu9g3
	ZcVNkQYLA+Kh0=
X-Received: by 2002:a05:6a21:32a1:b0:41b:ec83:f423 with SMTP id adf61e73a8af0-429e8d99044mr2002373637.37.1797512278216;
        Thu, 17 Dec 2026 04:57:58 -0800 (PST)
X-Received: by 2002:a05:6a21:32a1:b0:41b:ec83:f423 with SMTP id adf61e73a8af0-429e8d99044mr2002346637.37.1797512277737;
        Thu, 17 Dec 2026 04:57:57 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:57 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:09 +0530
Subject: [PATCH v9 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v9-6-d3562462dfc1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=2225;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=TAfLmMqNe5RkPooSB2dMvOxRCUQTaVYXzounaJJCseY=;
 b=onGC9K78azVl87vj1vebrjIFfITyMPJoxfnB8WDIWwB8+lpPkjfLANFVWD4KYx2dKH9XUzETH
 HcKV4nqxb7+BI/2okXndBxVdXyMSDD4ad8nGS+oaQ0RBkqeOa37bigC
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23dc57 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=8NPMywkJlYXOCH8jTggA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: fP71-Azg0Td1vT5eWwqfuLqmAdJ9u5Ee
X-Proofpoint-GUID: fP71-Azg0Td1vT5eWwqfuLqmAdJ9u5Ee
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXxSvOHdhn+ZhU
 GxtB0fX+TIqWUadoUKPDK8x1YGGhaf7UQEs7UXM0it7FcAL2lk8jBCCGlHu3KTEVU7wcWWb8+/6
 dv2tvdlFC48Utb0+6W7jvcTkvfMsnoOqDMuNgvDHxWkkHZ3y7LLaCKmLlTHVZeboOVxQ27zMk3L
 K0+Ad/Qdlekz7Cwvv1lPiM9/R3XOoMFqYFk1Wlm8gm4cnqczTACv5m/4afYguF6Nuyd7tB1uTrT
 vFh3OBVC34k1c9WXKzVSF/ghqbwPi5fOU1YXPfNgIBLX5/6o61XjgKROSYQR/K0oKWw+h7GBX51
 Omk0Fwma1ukHTt6cjBhvp+xhwKO7OSj79yt4Qrc2XTeZ88AKjQaiLyQuINOByg4k1+FU9cMlMqf
 aDWkX0ZFGZIUFdvSkEpZEi/3vXQUCQnCo9wVNv8GsgBV/N1gvjKw+POXij3081SCm6CLNrHLhYk
 GoTERfGLvVo3pe8579g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX68ShCte5Zm7g
 xWXrou+pUZHzvSxDvo7Mr/UwZCLRpJU3Oj8mpU46TspyaBpbiFLWEB56by3Xg9ozsjyF9mL4xYJ
 7vTVFd9iMnDkCpgOpQztKayibZ/rLrI=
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
X-CRM114-CacheID: sfid-20261217_045800_286289_5A17B28E 
X-CRM114-Status: GOOD (  13.72  )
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

The Glymur (V8) DP PHY was using qmp_dp_v6_pre_emphasis_hbr_rbr as its
pre_emphasis_hbr_rbr table, which was designed for the V6 PHY and carries
different values for the V8 silicon.

Add a new qmp_dp_v8_pre_emphasis_hbr_rbr table with the correct V8
pre-emphasis coefficients and wire it into glymur_usb3dpphy_cfg, replacing
qmp_dp_v6_pre_emphasis_hbr_rbr.

Without the correct v8 pre-emphasis table the following issues can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
  mode entry/exit

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 56c5a7022bc0..954272a59808 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2481,6 +2481,13 @@ static const u8 qmp_dp_v6_pre_emphasis_hbr_rbr[4][4] = {
 	{ 0x22, 0xff, 0xff, 0xff }
 };
 
+static const u8 qmp_dp_v8_pre_emphasis_hbr_rbr[4][4] = {
+	{ 0x20, 0x2d, 0x34, 0x3b },
+	{ 0x20, 0x2e, 0x35, 0xff },
+	{ 0x20, 0x2e, 0xff, 0xff },
+	{ 0x22, 0xff, 0xff, 0xff }
+};
+
 struct qmp_combo_lane_mapping {
 	unsigned int lanes_count;
 	enum typec_orientation orientation;
@@ -3460,7 +3467,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.serdes_tbl_hbr3_num	= ARRAY_SIZE(qmp_v8_dp_serdes_tbl_hbr3),
 
 	.swing_hbr_rbr		= &qmp_dp_v6_voltage_swing_hbr_rbr,
-	.pre_emphasis_hbr_rbr	= &qmp_dp_v6_pre_emphasis_hbr_rbr,
+	.pre_emphasis_hbr_rbr	= &qmp_dp_v8_pre_emphasis_hbr_rbr,
 	.swing_hbr3_hbr2	= &qmp_dp_v5_voltage_swing_hbr3_hbr2,
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
