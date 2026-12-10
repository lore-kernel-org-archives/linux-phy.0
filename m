Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D31606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 10:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jF8Wyrtu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOG56FXn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eQ4CwsY+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IcF2mNqzPcaNXS9XL1q0ZqiGme9HZi9jfHgffOQEQak=; b=jF8WyrtuREbCimTMNbXqDF/rqb
	mS4pXalmRlpylpblSDgIjYyyXv6ILiP2GurJDDfJwuY/zWqShyP7cK2RCtHTB9U3wESw+uP+sFRT3
	B19stgqQBdtnJvmn1pNaOZmZzcU/mvHSqGaR7nuQCIhEFYaoqw2aiz909TUkBvQI08sKmNqNaJ52Q
	hmJf6+jMP5r8scSkGOrfWJDg4+lALA8jkSzN0ck0XeTBEP7tP+yzGjBRpBzzoxrk/pl45zXr9Bbkx
	VwLhVqA3m6yRXRLWk7mOaEqta4VeSiZCoEMAY8sgQdbYZsnCo7IYm+WHdGiTd7Z4oiT658lTzqVTh
	oEWcug2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbfd-0000000EcFD-14jE;
	Thu, 10 Dec 2026 10:46:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbfa-0000000EcEC-36lF
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 10:46:40 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7DaJF3135496
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 10:46:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=stapNFCpeFD9WxIuHG77kxWKDPGywwEV86O
	ahPkSU4E=; b=fOG56FXnvJpjIoIIWbZIN6tSo/IDu7GzNgRjtwFLgl+PgdHAMSl
	hEWhBc0Uw3E0mGBeeos0286Z6JDJVw0uhZMx1XYkEAggIFwvvFNGbr6Wz1gQJ7qD
	ZnncA55ZcY+MkOeCOhN2ltVfadeSOTwpLox7J6pu3NOi9PgzdbRgfRtgrN87v42J
	qO1qNa3ApwUKwrkQZa5SjttggR1w+G3GzLkdIvjSRqIGpKEJc3BATMiuZsI3TKHm
	syXJ6V7femWARqz+yFGylRyHK2YJbKbCNs3CYfWBLkBJI0As7nWs+PmDLwu9+kW6
	oPhm3ulEPx4ukamneFcGYE+E/EEhde57pgA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523s1j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 10:46:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f033dc37cfso21389315ad.0
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 02:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796899596; x=1797504396; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=stapNFCpeFD9WxIuHG77kxWKDPGywwEV86OahPkSU4E=;
        b=eQ4CwsY+sT6SuzTD9wunOT306l5Nsr6B3wX1uNjHqDOTF20kdwgvHbL5eSvVy12qbE
         8/WnJeGizZG6ascXowzhUDpoc7m6wHrUjenAPuggN+xgKgyCnO09ack6flryBKtMp5BI
         ksDgZIVxYGZVx86BwU/Awuor9jtfvqGFevB3t0xvpRNz3f4iMMA46J9jHSz8vVgS/zZJ
         ow6pD9hwP92YNP/+3y8MC6dlayvrvzda7Sr2TEH/ETXbRkIjMz9f8QZTGQ70ioRHvWsm
         YH1unuYjH55G7f7EPrIueULDys6y2ha8FkgxsUpVvnKMUyNEnzcjryEggBWwkBeJrOMY
         Skbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899596; x=1797504396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stapNFCpeFD9WxIuHG77kxWKDPGywwEV86OahPkSU4E=;
        b=kIPuThVEjqiV66z9vtItEIfcJRVz1uj/ajjjB8LGBKRkHinnuXVfJbnJSj/9eJ/FSE
         rXTxu6Q/1LpzjbPTigFlD9l3MNI9ze3/pFrGA/ikTxITdAoqKas3DpBriGcaUk0EEWAa
         Zoi89xdr/RSpDP112MULbl+k8l01L1MF50k18HQuHMDcFvD92D5zAD8NRd6Xqj9e+RMm
         JgFDnKXHOwnNXz7mTeCLReq8XhwHqOFoCi71RkGvuO1+43+hpweANtzndj5leDjU45Yy
         0D46HPqz7sTilHTtZF08N/xhWWd6jiP0B0jQ0QE92iEsiOKfcTSohURKv4yQjRag7vx8
         BkVQ==
X-Forwarded-Encrypted: i=1; AL+hErEh+nsJ2Cr0VE4XrmKjTeO/s6ity0ufjZ63GhlMcXXVCEyOGv2ryHP+yJ7Yx+sr/cExg7cy7pHTmQo=@lists.infradead.org
X-Gm-Message-State: AB4q+uEfU2FRJtqWLrQeY20kT084Y7YfPCsVdyFrCsC1ol1fbHW/PjMp
	sgGNb/K7M1PlAEcsdaAovGBwIb4GtM+WLffflFta2ZEfbpirPg6AZ+pijDmxEbA0Hkkz/EPi9Eh
	ftA3WpKFVeWm3hVGe3KSYAEXHH6CN3pz9Da3WjT+6k2QXWdbvxLr26onaXfKRWbS3sVIy
X-Gm-Gg: AZFdTZeBQep8Lo1yKxeaceYu02+jwNo/LZ9umxXITVu4Ftg+qmuMHRlEmnqTvkOfsn6
	UhFuh0+VX2BGn3oHESnoNfJy4A3d2N7z0NrsCFF13u1cZVw7qnF92Wy4sgDyMJCUJehBK4w9LoG
	xYMyW/1ec7VOnqT/BX1kJhr5AvJOh/y1y0yI4Gg6k28jyIWqQS8NiUAP2FNK0CmyEoZjvdz2HcV
	5occ9JqNNKHL62Cwun1o0dR8SEx+ZhJ5DjtT9oQ/hTdgXweBwnMjDx9mbXYfWSTddOfL/SEGzpT
	tftDKQny/xrQv+2jv66E+oBkFFm3z8KCeHWDZbdnMzjE3bVOtUA49Gq3oaHq72TY0pIkMITwWqB
	5jka/2mCHQAPMnc1xs6SceGmkM+wQ1B4Lnx0XPf8ppfFin3v4Kne7YhglojFoQ4Ad5DdOxx4i5i
	p1npA=
X-Received: by 2002:a17:903:2c8:b0:2ef:f432:3fab with SMTP id d9443c01a7336-2f42c438a90mr54856455ad.43.1796899595921;
        Thu, 10 Dec 2026 02:46:35 -0800 (PST)
X-Received: by 2002:a17:903:2c8:b0:2ef:f432:3fab with SMTP id d9443c01a7336-2f42c438a90mr54856275ad.43.1796899595380;
        Thu, 10 Dec 2026 02:46:35 -0800 (PST)
Received: from hu-taparana-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c7ba4sm37514435ad.41.2026.12.10.02.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:46:35 -0800 (PST)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH] phy: qcom: qmp-usb: fix X1E80100 PCS_AON mapping and SS-aware LFPS detect
Date: Thu, 10 Dec 2026 16:16:30 +0530
Message-ID: <20261210104630.3753196-1-tapas.rana@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-GUID: FEXudLqSS1EcO4Yo2TO8dRn4wzmb1Cul
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfXz79xzm37cHi7
 2nF68aX08nsObIKAVnxEaB5n+LGGqYT8NysIqs06qnF0hyTdWYM2y7Dxeg8DDZYeQ1j0e0u1Hxk
 4gxL5LLpr054iT8EQTIhoV44yIEfyyS1XLPL3nibk7WwHALeK3eP5rMeo1FDkr/3fc9oi1PJ5TE
 ILKJmU83ExyyN2IVCOEcVfM7zatKpNEHQVgopiVfrxOU3EvCFcc02dViQSyKMyxSZWDjqODFQ7L
 7CQi329W5kXB/gDdr8W35PLocAZilGkYRTtM3Q/7Vpeyl/BqA1vofRFJetKI5qukqTubqAgsFcd
 +GpmHrqlpr/88e9q557sEs27y/yOnMb1ONIzxmN6c7nEcTUDZMKwZxoDzjVAyjIFZaxYslwQ+rS
 m75nJ7hb9N0+4rIo++yS8NOPRqQRhjo7hkyEIcRWEF8ny4V9oPWbQgr9TjvHZHKz+axKb7YGX1A
 IJvMcdLXH5WRgiX7gww==
X-Proofpoint-ORIG-GUID: FEXudLqSS1EcO4Yo2TO8dRn4wzmb1Cul
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a830d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RIkpi_SYsoIZQlR5YqcA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX+jqY+26nEC1Q
 YxiG5EVUiMuivOcscSE/CBVB1bSfC+6lcZSh84I5AW/dD0p1oHNMpyXaZ7x7PRoMp8p18uRDv31
 aYYDHFkjGUR1/+O70/fLnldVhRWpMPI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_024638_896867_4108B43F 
X-CRM114-Status: GOOD (  27.10  )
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

On x1e80100 the Type-A USB3 uniphy has a dedicated PCS_AON region at
offset 0x1400 whose clamp-enable register drives the PHY I/O clamp in
autonomous (wakeup) mode. The driver never described this region:
qmp_v7_usb3phy_regs_layout mapped no PCS_AON clamp-enable register and
qmp_usb_offsets_v7 had no pcs_aon member. The autonomous-mode clamp
toggle therefore fell back to PCS_MISC, the wrong region for this PHY,
so the I/O clamp was never driven correctly across suspend/resume.

Map the PCS_AON region and use it for the clamp: add
QPHY_PCS_AON_CLAMP_ENABLE (new phy-qcom-qmp-pcs-aon-v7.h) and a
pcs_aon member to struct qmp_usb_offsets and struct qmp_usb, set
qmp_usb_offsets_v7.pcs_aon = 0x1400, map it in qmp_usb_parse_dt(), and
prefer PCS_AON over PCS_MISC when present. The AON clamp bit is at
offset 0x0, so selection gates on the pcs_aon pointer alone; the
PCS_MISC fallback keeps its register-mapped guard, so other SoCs are
unaffected.

qmp_usb_enable_autonomous_mode() additionally takes the live SS-link
state via phy_set_mode_ext()'s submode argument (enum
qcom_usb_ss_state) to select the wake interrupt mask, matching
phy-qcom-qmp-combo.c. This relies on the submode plumbing in [1],
which must be applied first.

[1]: https://lore.kernel.org/all/20261106082716.128968-1-tapas.rana@oss.qualcomm.com/

prerequisite-change-id: 20261106-ss-link-state-submode-c9af82b028fb
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 .../phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h    | 12 +++++
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c       | 52 ++++++++++++++++---
 2 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h b/drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h
new file mode 100644
index 000000000..842c1f5ce
--- /dev/null
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (c) 2025, Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#ifndef QCOM_PHY_QMP_PCS_AON_V7_H_
+#define QCOM_PHY_QMP_PCS_AON_V7_H_
+
+/* Only for QMP V7 PHY - PCS_AON registers */
+#define QPHY_V7_PCS_AON_CLAMP_ENABLE			0x00
+
+#endif
diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
index d0fb0ab61..5db118be1 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
@@ -14,6 +14,7 @@
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/phy/phy.h>
+#include <linux/phy/phy-qcom-qmp-usb-ss.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
@@ -22,6 +23,7 @@
 #include "phy-qcom-qmp-common.h"
 
 #include "phy-qcom-qmp.h"
+#include "phy-qcom-qmp-pcs-aon-v7.h"
 #include "phy-qcom-qmp-pcs-misc-v3.h"
 #include "phy-qcom-qmp-pcs-misc-v4.h"
 #include "phy-qcom-qmp-pcs-usb-v4.h"
@@ -42,6 +44,7 @@ enum qphy_reg_layout {
 	QPHY_PCS_LFPS_RXTERM_IRQ_CLEAR,
 	QPHY_PCS_POWER_DOWN_CONTROL,
 	QPHY_PCS_MISC_CLAMP_ENABLE,
+	QPHY_PCS_AON_CLAMP_ENABLE,
 	/* Keep last to ensure regs_layout arrays are properly initialized */
 	QPHY_LAYOUT_SIZE
 };
@@ -108,6 +111,9 @@ static const unsigned int qmp_v7_usb3phy_regs_layout[QPHY_LAYOUT_SIZE] = {
 	/* In PCS_USB */
 	[QPHY_PCS_AUTONOMOUS_MODE_CTRL]	= QPHY_V7_PCS_USB3_AUTONOMOUS_MODE_CTRL,
 	[QPHY_PCS_LFPS_RXTERM_IRQ_CLEAR] = QPHY_V7_PCS_USB3_LFPS_RXTERM_IRQ_CLEAR,
+
+	/* In PCS_AON, when present */
+	[QPHY_PCS_AON_CLAMP_ENABLE]	= QPHY_V7_PCS_AON_CLAMP_ENABLE,
 };
 
 static const struct qmp_phy_init_tbl glymur_usb3_uniphy_serdes_tbl[] = {
@@ -1379,6 +1385,7 @@ struct qmp_usb_offsets {
 	u16 pcs;
 	u16 pcs_misc;
 	u16 pcs_usb;
+	u16 pcs_aon;
 	u16 tx;
 	u16 rx;
 };
@@ -1422,6 +1429,7 @@ struct qmp_usb {
 	void __iomem *pcs;
 	void __iomem *pcs_misc;
 	void __iomem *pcs_usb;
+	void __iomem *pcs_aon;
 	void __iomem *tx;
 	void __iomem *rx;
 
@@ -1433,6 +1441,7 @@ struct qmp_usb {
 	struct regulator_bulk_data *vregs;
 
 	enum phy_mode mode;
+	enum qcom_usb_ss_state ss_state;
 
 	bool phy_initialized;
 
@@ -1536,6 +1545,7 @@ static const struct qmp_usb_offsets qmp_usb_offsets_v7 = {
 	.serdes		= 0,
 	.pcs		= 0x0200,
 	.pcs_usb	= 0x1200,
+	.pcs_aon	= 0x1400,
 	.tx		= 0x0e00,
 	.rx		= 0x1000,
 };
@@ -2046,6 +2056,16 @@ static int qmp_usb_set_mode(struct phy *phy, enum phy_mode mode, int submode)
 
 	qmp->mode = mode;
 
+	switch (submode) {
+	case QCOM_USB_SS_PRESENT:
+	case QCOM_USB_SS_ABSENT:
+		qmp->ss_state = submode;
+		break;
+	default:
+		qmp->ss_state = QCOM_USB_SS_UNKNOWN;
+		break;
+	}
+
 	return 0;
 }
 
@@ -2061,13 +2081,23 @@ static void qmp_usb_enable_autonomous_mode(struct qmp_usb *qmp)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	void __iomem *pcs_usb = qmp->pcs_usb ?: qmp->pcs;
 	void __iomem *pcs_misc = qmp->pcs_misc;
+	void __iomem *pcs_aon = qmp->pcs_aon;
 	u32 intr_mask;
 
-	if (qmp->mode == PHY_MODE_USB_HOST_SS ||
-	    qmp->mode == PHY_MODE_USB_DEVICE_SS)
+	/*
+	 * Use LFPS detection only when a SuperSpeed device is known to be
+	 * present. For absent or unknown state, use receiver detection.
+	 */
+	switch (qmp->ss_state) {
+	case QCOM_USB_SS_PRESENT:
 		intr_mask = ARCVR_DTCT_EN | ALFPS_DTCT_EN;
-	else
+		break;
+	case QCOM_USB_SS_ABSENT:
+	case QCOM_USB_SS_UNKNOWN:
+	default:
 		intr_mask = ARCVR_DTCT_EN | ARCVR_DTCT_EVENT_SEL;
+		break;
+	}
 
 	/* Clear any pending interrupts status */
 	qphy_setbits(pcs_usb, cfg->regs[QPHY_PCS_LFPS_RXTERM_IRQ_CLEAR], IRQ_CLEAR);
@@ -2080,8 +2110,13 @@ static void qmp_usb_enable_autonomous_mode(struct qmp_usb *qmp)
 	/* Enable required PHY autonomous mode interrupts */
 	qphy_setbits(pcs_usb, cfg->regs[QPHY_PCS_AUTONOMOUS_MODE_CTRL], intr_mask);
 
-	/* Enable i/o clamp_n for autonomous mode */
-	if (pcs_misc && cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE])
+	/*
+	 * Enable i/o clamp_n for autonomous mode.
+	 * PHYs with a PCS_AON region use the AON clamp register.
+	 */
+	if (pcs_aon)
+		qphy_clrbits(pcs_aon, cfg->regs[QPHY_PCS_AON_CLAMP_ENABLE], CLAMP_EN);
+	else if (pcs_misc && cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE])
 		qphy_clrbits(pcs_misc, cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE], CLAMP_EN);
 }
 
@@ -2090,9 +2125,12 @@ static void qmp_usb_disable_autonomous_mode(struct qmp_usb *qmp)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	void __iomem *pcs_usb = qmp->pcs_usb ?: qmp->pcs;
 	void __iomem *pcs_misc = qmp->pcs_misc;
+	void __iomem *pcs_aon = qmp->pcs_aon;
 
 	/* Disable i/o clamp_n on resume for normal mode */
-	if (pcs_misc && cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE])
+	if (pcs_aon)
+		qphy_setbits(pcs_aon, cfg->regs[QPHY_PCS_AON_CLAMP_ENABLE], CLAMP_EN);
+	else if (pcs_misc && cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE])
 		qphy_setbits(pcs_misc, cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE], CLAMP_EN);
 
 	qphy_clrbits(pcs_usb, cfg->regs[QPHY_PCS_AUTONOMOUS_MODE_CTRL],
@@ -2380,6 +2418,8 @@ static int qmp_usb_parse_dt(struct qmp_usb *qmp)
 		qmp->pcs_usb = base + offs->pcs_usb;
 	if (offs->pcs_misc)
 		qmp->pcs_misc = base + offs->pcs_misc;
+	if (offs->pcs_aon)
+		qmp->pcs_aon = base + offs->pcs_aon;
 	qmp->tx = base + offs->tx;
 	qmp->rx = base + offs->rx;
 
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
