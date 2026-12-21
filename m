Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779C9606A334
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NE3hkHAk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBFE6XWI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pW+DPYkB1OLsEc+HlRJSl7L2MNOK8IYR0LP+qHWpOlI=; b=NE3hkHAkpmhcVOaJoyST3PGeVZ
	9HPT2IqN1kAzuuJysHa0wpQQmlTjAgqUzPitZSfc64xL/ZftV3nTdumeEbfN39SYQs9wMy82acrPA
	LhManEzYbwGLdFmINfhWyCKUD6/ZK6jDAl33NEmL9/2+Kamdw7+i/4DmPkgx+aw0WvINZMZiPzR3g
	Pl6S1jzeGCVYpiPQxbeC79xLCjDhC32Wm9dsR9NuBaaVhsBMHuXtezLqVq7aCKFpu/tbdIX4w5jtQ
	wyG/YMAUV9SWGBVAJr1fBLrypCsVJ2t4dxkR7TnjJQhIgd+5qV+xVEIr0kHywQa08bRdH5fQvjB/1
	KSjMXXGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4f-00000008LWL-0pUv;
	Mon, 21 Dec 2026 15:13:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4X-00000008LNe-1i2E
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 15:13:10 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLEdV4l3717671;
	Mon, 21 Dec 2026 15:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Zy1vA8mLxe8gQj+ZlLtDedI2mX9iiS8Zhjt
	IllJqZOk=; b=CBFE6XWIzR41duZg17gRKKLEYK8aavZSc9BwmGPNUMcfHkr5nJt
	yDUcL14BxGtkAYRY8Z1KhR21xrN+qJCJzrCot3uojDaItee86RQcB9fDfC6Wzknr
	/oIQnfeX//P+cmBz8a1rU/Y9MCdGnPgIh77JNKxRNOx1hNQIuXCSguMOkx97BmPI
	wFYwRfXTdWUS0I21T8YMWcVxXku1NrmmjcHrinZaSC7Ccvacs8xrRFEgE8+OLu0J
	fpbkyh9pATngFOcMFgQUWi5zrAUJLa/GURymcMfIFKPS0/fB8g4P3uwaW+bcpaRV
	ul5O0A4b9RG27l9R/9TozuvKUGvd00Y6OpA==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq62pr3p5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 15:13:04 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFD2NN3589734;
	Mon, 21 Dec 2026 15:13:02 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com (hu-taparana-hyd.qualcomm.com [10.147.253.29])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BLFD2CT3589724
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 15:13:02 +0000 (GMT)
Received: from hu-taparana-hyd.qualcomm.com (localhost [127.0.0.1])
	by hu-devc-hyd-u24-a.qualcomm.com (Postfix) with ESMTP id CC44021CDD;
	Mon, 21 Dec 2026 20:40:18 +0530 (+0530)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Tapas Rana <tapas.rana@oss.qualcomm.com>
Subject: [PATCH] phy: qcom: qmp-usb: route autonomous-mode clamp through PCS_AON
Date: Mon, 21 Dec 2026 20:40:18 +0530
Message-ID: <20261221151018.3522294-1-tapas.rana@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: ep0IRMyxJrxQgx6KMhBjiRyc8FUAkBig
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX7SQBinmC9i5M
 +fmo/NRsRVR0wMFIa7EaO+AngU39WDE/fDh8/q9eNs4pXO5sszhRGZvN36SIv0Gd3XG9TOWVnNt
 zvi3Z0fE7HZZuSMu1FxyUfEXsTkWgpw=
X-Proofpoint-ORIG-GUID: ep0IRMyxJrxQgx6KMhBjiRyc8FUAkBig
X-Authority-Analysis: v=2.4 cv=efqo7LEH c=1 sm=1 tr=0 ts=6b294201 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=uzLYcAY0JfmDgBIGVT8A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX+nX/WqJgDj/B
 CFYs87//jnPyZZy239JMImLooQO37kQhtEeqhtWRV5HQa9MZSjBNx/LsD44T9nwKeH8OSRHBVdn
 4+/v0joHxy6Sd/ysCcxZOSGsAdnJ/Z2x5CwulRMwxuJ3dBvoaUEimXElG409TNQzc/8UUeeSbrI
 m6dcw70uFHYojVyZtQvT066Yr6y9vGJ006EifowcaScOhufIwd1MueCabGanJpMO1QBNQ4lK235
 EW3POXf4xutXEcEDdmUGNssGGOl2OWPWKlDwHIbrKDCoAt2qlxGRCgrMqslKe4vDWl0lNJy4GvH
 w2wyXazf3hqbRxrLNpI5zw74rN+tNlxdL1lG3DnacQDbvcNyfL1Q68taXuC3a8+hhLEmdPJjKSV
 ZGW16D87JuWjgFejHDAvbD7JH2Rv4oMqMkdIdfSHFu2OvOnGAgXN/17Bgppk7bmEv+nyodngrgH
 qAYppDKzUhiCufZ7Tpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_071309_620757_F1EF65D0 
X-CRM114-Status: GOOD (  20.01  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Glymur USB3 uniphy the I/O clamp bit moved from PCS_MISC to a new
PCS_AON region, and this PHY has no PCS_MISC mapping. As a result the
autonomous-mode suspend/resume path never asserted a working clamp.

Add the PCS_AON region (offset 0x1400 on v8) and drive its CLAMP_ENABLE
register when present, falling back to PCS_MISC otherwise.

Fixes: 7dbba9fb560f ("phy: qualcomm: qmp-usb: Add support for Glymur USB UNI PHY")
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 .../phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h    | 11 ++++++++
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c       | 25 ++++++++++++++++---
 2 files changed, 33 insertions(+), 3 deletions(-)
 create mode 100644 drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h b/drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h
new file mode 100644
index 000000000000..2371800c1002
--- /dev/null
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (c) 2025, Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#ifndef QCOM_PHY_QMP_PCS_AON_V7_H_
+#define QCOM_PHY_QMP_PCS_AON_V7_H_
+
+#define QPHY_V7_PCS_AON_CLAMP_ENABLE			0x00
+
+#endif
diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
index 6348bb68d822..5f2357b01e5b 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
@@ -22,6 +22,7 @@
 #include "phy-qcom-qmp-common.h"
 
 #include "phy-qcom-qmp.h"
+#include "phy-qcom-qmp-pcs-aon-v7.h"
 #include "phy-qcom-qmp-pcs-misc-v3.h"
 #include "phy-qcom-qmp-pcs-misc-v4.h"
 #include "phy-qcom-qmp-pcs-usb-v4.h"
@@ -42,6 +43,7 @@ enum qphy_reg_layout {
 	QPHY_PCS_LFPS_RXTERM_IRQ_CLEAR,
 	QPHY_PCS_POWER_DOWN_CONTROL,
 	QPHY_PCS_MISC_CLAMP_ENABLE,
+	QPHY_PCS_AON_CLAMP_ENABLE,
 	/* Keep last to ensure regs_layout arrays are properly initialized */
 	QPHY_LAYOUT_SIZE
 };
@@ -108,6 +110,9 @@ static const unsigned int qmp_v7_usb3phy_regs_layout[QPHY_LAYOUT_SIZE] = {
 	/* In PCS_USB */
 	[QPHY_PCS_AUTONOMOUS_MODE_CTRL]	= QPHY_V7_PCS_USB3_AUTONOMOUS_MODE_CTRL,
 	[QPHY_PCS_LFPS_RXTERM_IRQ_CLEAR] = QPHY_V7_PCS_USB3_LFPS_RXTERM_IRQ_CLEAR,
+
+	/* In PCS_AON */
+	[QPHY_PCS_AON_CLAMP_ENABLE]	= QPHY_V7_PCS_AON_CLAMP_ENABLE,
 };
 
 static const struct qmp_phy_init_tbl glymur_usb3_uniphy_serdes_tbl[] = {
@@ -1379,6 +1384,7 @@ struct qmp_usb_offsets {
 	u16 pcs;
 	u16 pcs_misc;
 	u16 pcs_usb;
+	u16 pcs_aon;
 	u16 tx;
 	u16 rx;
 };
@@ -1422,6 +1428,7 @@ struct qmp_usb {
 	void __iomem *pcs;
 	void __iomem *pcs_misc;
 	void __iomem *pcs_usb;
+	void __iomem *pcs_aon;
 	void __iomem *tx;
 	void __iomem *rx;
 
@@ -1520,6 +1527,7 @@ static const struct qmp_usb_offsets qmp_usb_offsets_v8 = {
 	.serdes		= 0,
 	.pcs		= 0x0400,
 	.pcs_usb	= 0x1200,
+	.pcs_aon	= 0x1400,
 	.tx		= 0x0e00,
 	.rx		= 0x1000,
 };
@@ -2037,6 +2045,7 @@ static void qmp_usb_enable_autonomous_mode(struct qmp_usb *qmp)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	void __iomem *pcs_usb = qmp->pcs_usb ?: qmp->pcs;
 	void __iomem *pcs_misc = qmp->pcs_misc;
+	void __iomem *pcs_aon = qmp->pcs_aon;
 	u32 intr_mask;
 
 	if (qmp->mode == PHY_MODE_USB_HOST_SS ||
@@ -2056,8 +2065,13 @@ static void qmp_usb_enable_autonomous_mode(struct qmp_usb *qmp)
 	/* Enable required PHY autonomous mode interrupts */
 	qphy_setbits(pcs_usb, cfg->regs[QPHY_PCS_AUTONOMOUS_MODE_CTRL], intr_mask);
 
-	/* Enable i/o clamp_n for autonomous mode */
-	if (pcs_misc && cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE])
+	/*
+	 * Enable i/o clamp_n for autonomous mode. On PHYs with a PCS_AON
+	 * region the clamp bit lives in the AON block; use it when present.
+	 */
+	if (pcs_aon)
+		qphy_clrbits(pcs_aon, cfg->regs[QPHY_PCS_AON_CLAMP_ENABLE], CLAMP_EN);
+	else if (pcs_misc && cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE])
 		qphy_clrbits(pcs_misc, cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE], CLAMP_EN);
 }
 
@@ -2066,9 +2080,12 @@ static void qmp_usb_disable_autonomous_mode(struct qmp_usb *qmp)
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
@@ -2338,6 +2355,8 @@ static int qmp_usb_parse_dt(struct qmp_usb *qmp)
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
