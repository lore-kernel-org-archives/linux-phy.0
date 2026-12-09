Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0C8606A681
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sRGIQVfv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDgVQSka;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T/I11vBw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=61X1lSO4/LnuiIMFmGoSayCGgrHACNZt/suRbLVkdmk=; b=sRGIQVfvDvwD/cWsrgHkaIS3lK
	Lxd1m7z4ZWLI80MUBolug3ByOCr90y07LCEp1mASRCSdYKuOutCh6/iriZYwan5ldqQvZou4f6YvR
	rL+giRxgPZ1CCsTKI/D6Nb+rjEJPQUk7vap0SdJp/YRK29W/G7ygK4I/rNqBS26jhRyOeY66ECRO/
	Sy54wrJdPkc4qWOmy2OIfHylJ7n7HP0VRMf2ndzaqRdeuUs664eZ9ZICOHCn5jYzSS5LqHaxK3S0C
	MJZFxg1eBgJ06W0P69FMKhpM0WcSjRt/AR8x40dco6sUyf0Un4QhlgP+mgwnBvxB82QdtQTpb5n+5
	EDkROtdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXq-0000000BJTq-3mbi;
	Wed, 09 Dec 2026 09:01:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXO-0000000BJMB-0QZS
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:50 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aA011842211
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 09:00:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=; b=lDgVQSkaCSFig4FE
	vNImdSQhA7M3ZFJ7PaFcLPkLnugffenI6a4mOng97/mSjtKu/crDMprow2FsniAm
	ABydDi1RXxZ122H6D7oBmpUbv427JudGwOpnKAxm4izMbV1ad+V7dKQsTi26Mo2f
	vpLk/zWkBNcG3fFhcYVhwqx59rWJF1RwXfre2LIsO+/3rEanAwH9mW3XZv3qPwyT
	4MYrtjLND4tI6ZsaFEGvMs99FeDEGcD/RSOB8XYCVHMCXEXQJQhdWKIyCgbSxN0b
	EVOdz9Hp/buTiMPI0eGKhygqGB3MUBoz0BdW8EUfKowstrFajYiZUoqz9FbnC/3y
	5qx8TA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtchcq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 09:00:32 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f3fd180b58so7954265ad.0
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 01:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806832; x=1797411632; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=;
        b=T/I11vBwiuRh3nnkAB//3QJsFEIvCnu6KqAwUBuxMcKOKQI0EtXiWCW99Gxa5XWVI2
         oP7zFbq0Le4XsPURqFViKrrxfRx7F1aIczUEPl9Rcw6o5pwhAzwX/p7r2INo9c1APUU/
         qA4humkT6lLICCxZhckCvx9GtaXLAfs8oQXQV/EPMPcVfNYQ2cI2CmyzEha/zyfX4iNc
         IoQPra4+F+vCQZjt1RqycNST8RwnjJNtqb2YFTKCpKhywWxJQ43qJ1CFLGoZ/A0/c/1K
         78qWzLu7KyKH+xybafPgZYXNvf2XTq/lMYO/60sr6du0QFnUYTlRu+6eiYMQp+nulkiw
         hTWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806832; x=1797411632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=;
        b=tUmgQuY/W/ucsxYyY1TPsKAZd0dmapC8AIrWrnxaksr2Ba1wxZqEOefCTIFCqRnSTM
         zaYhKraQZktU2AuCrlnHpYzJ6aCMKZgLIGHHgVr2ULQWJXtr/JOdvU43MaDnxE5NsSNp
         K0kCbZJ92koBV+ZRARVRgRQO6Wd3IOIPqw8OF0Dtz94/YYuXE9JTfHU5FYnzEV8D5wpV
         ejLLeSErwv+ZFdl6d/A80UxANpJrD9gQtMFj7vpFxle1ruSR1GhofxQkEPF/6Gwzrsl+
         zsjVou+moHNtfHQxk0RzXsv1F5Zjk6yXnUxq/vTwpjZ8UpwMINKZ0SIIUzd7v0uKAslU
         5szA==
X-Forwarded-Encrypted: i=1; AL+hErH4WEhoYdOiqDu3eBZBtB1IsU8YOr6yBhNRd7uytYirXOnQ/9nr+xcIkdUadtD/+7EKSC8P/Mb0Tis=@lists.infradead.org
X-Gm-Message-State: AB4q+uHiOHXDiXwhiLYIwSDIsZwAPo9h58eDCyzEJVGpSVsOvyqsfkg4
	4FzMX00gn/H8QxYeMIR5kIWAD2eumlOK3gcvvHhQGDLeKFl6ciUVZUsKy5nbgemy1Eop5dIYWya
	JRnAbgtzM23potQGklqWE0AcSx/XfG7EPGUK7rNgmxG75n6nIoGcNWywb+zDEICYCxTEJ
X-Gm-Gg: AZFdTZdne5kHl5Ml51b3rZCLnCFqW9j3mUE9xxuf7EHShFrZPkXIdTzu2i4C/9QzpEV
	Gk60mZZ3s/WQFneSRU7I2c/GW6u2XD9xpCOwTW/3i+OGFi0ejAUtbk/XlYWRZi54Fk4osQ4qhiZ
	eUcM49CZpeb6KV6vOrXtf6JT2hmXnO4fp0mWzsBnJhewpk0HrJFy6FgdhUy/ItksxN4v7f38qdF
	qKDoMw3o/EuJyOZUr3wP/LUTj/hQDy/PllB3QxmaRRIssgSWBHI92tK8JxKKPQTFvPQs7hrZDvG
	IvJMOP9gl5K6InIceYyzcCw4tneYLAvFhd0VEg/XB/yLpdGcwVEFbIb2eNx/zklDUbzCsYzsJwH
	LolAXqrILjLYypQrzEFqd2feA247d12R3dgMGOGi3yLKd1fYBJHlJxQGCIXNCib668ZyiibdjmZ
	kV
X-Received: by 2002:a17:902:ec8c:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f42c429de7mr20917805ad.38.1796806831843;
        Wed, 09 Dec 2026 01:00:31 -0800 (PST)
X-Received: by 2002:a17:902:ec8c:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f42c429de7mr20917385ad.38.1796806831337;
        Wed, 09 Dec 2026 01:00:31 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:30 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:29 +0530
Subject: [PATCH v7 06/11] phy: qualcomm: qmp-combo: Add v8 PCS-level drive
 level tables for Glymur
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-glymur-phy-v3-v7-6-f4fbde8755a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=3473;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=j9IGVyreTY3ATUwsXGl7oNAytRCEogVI+U9YY/RSqRY=;
 b=aVmtnsp2grAeR7IHZGXOc9rcWjhARItpDePDRr97Vky3TjtuTgGr0OmCQOzLXjrpoCSJKF+on
 yOXtHI8IliCDZyALw1N2TLFPdRNgxC3DoNEryqL4kC6CE5sGhGEOrpm
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: fYX56-BayVAYj8pw3w47XLbREbZ1g0fV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX3SrYf7uAGhr3
 74EcmxzR0iqXHiQQf8vJCDhsrpAZVcVFo7plvyBHRY+el0tcPNmZuCTBMFv2P9CbkTHSSP/WfFS
 J8+qycmYcKZe43fHenDxcUJtSqH/+oY=
X-Proofpoint-GUID: fYX56-BayVAYj8pw3w47XLbREbZ1g0fV
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1918b0 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=pJ9Jp-POzqCVGtXzzgwA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXwNAmptfUGo0n
 sOaBUbLYbspV5ShU5at402oJuNSyD9m+8WgvFDotVhV1Ehnwzj7YhjXZ3+51pMbQSu1OUQBwJ6j
 ZgAnBQIVoPff9T+qwpsg/FQYOM9E1YEYpFnBuXCBFZ8v804jcqkjDy3NiwV4H6LAH4zIx9lMfWU
 mUyIYy+Lq2k/TdiTj1boVroEApRfaMjgN8B9zf4CGjOMFrKWwdCTz1f6Ocn5FAUGM5KU+OS7TNc
 zfyZgZDGpj/zBFYDW+qrSbUYUximK5VQQ1jjIP25Kiqj4CT/6OxSXqfV2S1FVj5vOC0akzbadzS
 gdWNqVFe6lczC+yW8JPXzsrJJcVfchKhThN/Qb8PH/YKLEN6g5p/AMp2LtnqDOL3ZsVKRh/B5GV
 WdH8crdK98VlP/ot3z+Gg2HXgh1oR+Jwmra3PUqVuqviQnHgiDLY1eZd9HXiCKQ6IO3z0yNP5MB
 Dc+Lj1ax6LZb5rKGmoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010039_928515_7E3F0F1F 
X-CRM114-Status: GOOD (  13.67  )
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

Add PCS-level drive level tables for the Glymur (V8) DP PHY:
- qmp_dp_v8_ln_drv_lvl_hbr3_hbr2: LN0/LN1_DRV_LVL settings for HBR3/HBR2
- qmp_dp_v8_ln_drv_lvl_hbr_rbr: LN0/LN1_DRV_LVL settings for HBR/RBR
- qmp_dp_v8_pre_emphasis_hbr_rbr: updated TX_EMP_POST1_LVL values for
 HBR/RBR

Add ln_drv_lvl_hbr_rbr and ln_drv_lvl_hbr3_hbr2 pointer fields to
qmp_phy_cfg to allow per-platform PCS drive level table selection.

Wire the new tables into glymur_usb3dpphy_cfg, replacing the previously
used qmp_dp_v6_pre_emphasis_hbr_rbr with the corrected v8 table.

without the correct v8 table following issue can occur:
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
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 56c5a7022bc0..2e109b59f009 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2481,6 +2481,27 @@ static const u8 qmp_dp_v6_pre_emphasis_hbr_rbr[4][4] = {
 	{ 0x22, 0xff, 0xff, 0xff }
 };
 
+static const u8 qmp_dp_v8_ln_drv_lvl_hbr3_hbr2[4][4] = {
+	{ 0x02, 0x12, 0x16, 0x1a },
+	{ 0x09, 0x19, 0x1f, 0xff },
+	{ 0x10, 0x1f, 0xff, 0xff },
+	{ 0x1f, 0xff, 0xff, 0xff }
+};
+
+static const u8 qmp_dp_v8_ln_drv_lvl_hbr_rbr[4][4] = {
+	{ 0x07, 0x0f, 0x16, 0x1f },
+	{ 0x11, 0x1e, 0x1f, 0xff },
+	{ 0x16, 0x1f, 0xff, 0xff },
+	{ 0x1f, 0xff, 0xff, 0xff }
+};
+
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
@@ -2569,6 +2590,10 @@ struct qmp_phy_cfg {
 	const u8 (*pre_emphasis_hbr_rbr)[4][4];
 	const u8 (*pre_emphasis_hbr3_hbr2)[4][4];
 
+	/* PCS-level drive level tables (v8 / Glymur) */
+	const u8 (*ln_drv_lvl_hbr_rbr)[4][4];
+	const u8 (*ln_drv_lvl_hbr3_hbr2)[4][4];
+
 	/* DP PHY callbacks */
 	int (*configure_dp_clocks)(struct qmp_combo *qmp);
 	int (*configure_dp_phy)(struct qmp_combo *qmp);
@@ -3460,10 +3485,13 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.serdes_tbl_hbr3_num	= ARRAY_SIZE(qmp_v8_dp_serdes_tbl_hbr3),
 
 	.swing_hbr_rbr		= &qmp_dp_v6_voltage_swing_hbr_rbr,
-	.pre_emphasis_hbr_rbr	= &qmp_dp_v6_pre_emphasis_hbr_rbr,
+	.pre_emphasis_hbr_rbr	= &qmp_dp_v8_pre_emphasis_hbr_rbr,
 	.swing_hbr3_hbr2	= &qmp_dp_v5_voltage_swing_hbr3_hbr2,
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 
+	.ln_drv_lvl_hbr_rbr	= &qmp_dp_v8_ln_drv_lvl_hbr_rbr,
+	.ln_drv_lvl_hbr3_hbr2	= &qmp_dp_v8_ln_drv_lvl_hbr3_hbr2,
+
 	.dp_aux_init		= qmp_v8_dp_aux_init,
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
