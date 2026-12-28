Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F6B606A31F
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 07:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U8bJAQOk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aw/jqf/7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jqWXcz2X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jr3i+YnCUtxGQStvHGVg19+1d4AJ/q+dwlVDpIrwQAo=; b=U8bJAQOkAiZ6kZ/e/SGkXjx1iM
	4UN0ILA4RiOinssdq55H9ymF7ACtWDpk3w4GQfhXtOhlA/S8qv6s9kA8v+kXx/sZ3OTATIHs95LcB
	QXorg+qJVTkloblkMBIPiRF91g2eNI00Wr6rF8PnOkq8cLEFlScGMs07WUXbdEtwwVmA3QAaLq8ty
	7Z7W1ZKZ4V+2xfsB3m4yJl2gHLUZEYaV1ULODgiQqGwnBo3gzW/vC8sjz1p3W2tgbUr/ABxEpr2b6
	5cu7+txOhYAXMzJbvxTVhefh1UeDZLJvnXtsbu/+RSjLj/rm4jWf6NV4vWdPTKphzqfR/NjoYakGk
	hU5wblIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4r2-00000001kXk-2PM6;
	Mon, 28 Dec 2026 07:09:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4r0-00000001kXJ-1Ge5
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 07:09:11 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pKxk1583454
	for <linux-phy@lists.infradead.org>; Mon, 28 Dec 2026 07:09:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=0KNpRTy39Puw3IuwCzfZ8n7jvm4IiETJMFB
	SO2rA5ao=; b=aw/jqf/7ZF2jC32rFW/60OVG048WcVoIEBHIhT0lXr2Gr4Eo2qg
	ba5pG1cMbjnA81ruC46u6M70L1t5RqxRMR4GlVU1kvSUyI0sg051JSRB4zyO3cdv
	Al1NZ/W5alf60spIicf0btqg2mF94kwRYjHlQ9pNAXIZkxWa5FtJLDzoUf83OJOc
	1y/rhD91dqh9YXp6pS5TWPGx52mo8PCgYEtMSw12HqghcsGvxmhdFQW7zG+a/XNv
	+oxPDgDQ6HdUnvHiLxIsVn7Z996CQs3KNzCvBybwsJ1rwBYzc38x2QjG9BvPJY0i
	SKMmvDgBxntcKqZGmxq5LirCzaSWXv/orng==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7ma9x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 28 Dec 2026 07:09:08 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso4005398b3a.1
        for <linux-phy@lists.infradead.org>; Sun, 27 Dec 2026 23:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798441747; x=1799046547; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KNpRTy39Puw3IuwCzfZ8n7jvm4IiETJMFBSO2rA5ao=;
        b=jqWXcz2Xbhy2uhnbRZecvgLEXJrvCed1LKb92jZYYvNzPa9KaWtsoVz0AlnMOQoS31
         nnGXSZbEq9fAUPemdMc1bpujQQjjyF659nWXTTmDJMA2RJ7/2yOvvGb7kgAxRD1gvttQ
         jJNKjPTmJzi4kuLSbinGM/zxHBwr7A+U/FwUjVG8HH1/EvVUvIT3BV/jwU19weWuxvg3
         LYgvo1V69/R7pTrcWVrCKoZmEuf9uLLUfgpCZZOWCgYgnXUkFds/zLdzD5huLnemMg8i
         rzpbw26aoJiIWzFmn9drPinH0VnfN2IkgCVQEneSVHtgoH/yWdRz8N4VwG6rVl329tm8
         QkYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441747; x=1799046547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KNpRTy39Puw3IuwCzfZ8n7jvm4IiETJMFBSO2rA5ao=;
        b=uRqQhEHSZqBWqUPgebhBV6wx6l1ZkG0+HOa05KxIyta3pACxF7vloZl/tIiiIdfnG0
         xrN5BrVBMbpdycr6kN67+qYNhOUL8DsumRpEmhh80vhgpi6kfoY5psJ9AHFwXrArYCnC
         k4daU/O/PGnD8owKOL2M1wT7ZODb/OLWJMKyC7lmK9YskJ73WXj6NwB45T14z4Ma+hXG
         G1y3wtFVtLGj1CaXAcF/DO2bivdrzvdbDM/Y0ETYLwoAt/7qLX14LIGy1g/wFYq4dEPz
         3wA9Ffh8PQZA/3V24RbQLjqT0kHwwyJchPhuNj50tcmVB7Vx8NFb5xlt0BoJa+ZpLKg1
         GKpw==
X-Forwarded-Encrypted: i=1; AL+hErEN5gF3yJyqww+BfeJ6nYPu7SaVlI6TYPRdTWXZWrQ+E2swnvHwYX6mltCVDxY6z8Klx0rr2ap0cOc=@lists.infradead.org
X-Gm-Message-State: AB4q+uFuzewmFsbejUIR72q5Fd1Hrg6Lbya2PbUI2FxI5te1GM3VId/+
	ihjQ7fW0HBS7OtMNSU0mTEFN7Q1+2aF+ujBBBWB5JUS26fd5QFQGJUADpLxI9egBGYFK5BdWBcT
	zZt/547t5v9BGFntTgtnGoXIoGH9KhbCQLnzEwwxtaThAiorR4tts3LLi338sTINFrKI1
X-Gm-Gg: AZFdTZegyrbaLpCjvL2aexLLN51nM447Xj3t1P/FsUkbCH3SE+7rZuJ31x5iavVeRt/
	wfagU9ngMPE30Uk+GLRmvHJWDJPl/mPltT5JSJ8o5Q23KzIKoq+afVtv/p1S3qCO9UvBSo7AW38
	lMkv1uVzsbreTuohcg3ZtgZ+voVb4SAZdQOsM2x3vjzXqw/IwIoAEK+w7tLRMcfde+U/vGQ1xeE
	8mdq4Ygr7dJIDMmSnYmMQjzTga5Zx1knWRkVn9d1xc5tXuQGebjuP/Kf6SVD06P49itgmh774S4
	9XOwo1dpWxlgmF0QFdXHD5j2gdbPF4UlwKJ272vSJIGXGd5l4YTlIChBHEQfmGH2LoBS6XjsnIg
	/rKPgI4y8tKrQ4/mq8NQnBLn+Ah9nxlDBYSNqaS+k0Lu9Uw45ZyDhxkRcu50GsfVykc+Rugiu3g
	sOpq5A8qLMXw==
X-Received: by 2002:aa7:8886:0:b0:8f2:3438:5b3d with SMTP id d2e1a72fcca58-8f274dc5ef0mr16084107b3a.43.1798441746779;
        Sun, 27 Dec 2026 23:09:06 -0800 (PST)
X-Received: by 2002:aa7:8886:0:b0:8f2:3438:5b3d with SMTP id d2e1a72fcca58-8f274dc5ef0mr16084084b3a.43.1798441746280;
        Sun, 27 Dec 2026 23:09:06 -0800 (PST)
Received: from hu-vnama-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm19620070b3a.52.2026.12.27.23.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:09:05 -0800 (PST)
From: naidu nama <naidu.nama@oss.qualcomm.com>
To: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        konrad.dybcio@oss.qualcomm.com, abel.vesa@oss.qualcomm.com,
        nabige.aala@oss.qualcomm.com, ritesh.kumar@oss.qualcomm.com,
        esteuwu@proton.me, ronak.raheja@oss.qualcomm.com,
        krishna.chundru@oss.qualcomm.com
Cc: naidu nama <naidu.nama@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, quic_vproddut@quicinc.com,
        quic_mkuntuma@quicinc.com, mahadevan.p@oss.qualcomm.com,
        saurabh.anand@oss.qualcomm.com, yongxing.mou@oss.qualcomm.com
Subject: [PATCH] phy: qcom: qmp-combo: select active DP TX block based on lanes
Date: Mon, 28 Dec 2026 12:38:54 +0530
Message-ID: <20261228070856.1339446-1-naidu.nama@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-GUID: wf3qiVL9tfDuToFohC7v6IGlUMV9zmhh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNyBTYWx0ZWRfX4LHtiXlQUNd1
 zNaF/SbbsvQzqZQkOngyr6VAU/K7cEsEkngKEOKU29rgHnkwtWGVFaUoLFjJb2vV1bEVRl5uTo5
 vLowVWw1T9x4mi7R4Vh5qZ/NCQf3cYf3eRDJG7SEX+2Ic+PC/y/kZ7ECgw4cdePHvO6g6JLqqDR
 ZKZUUuq10dJo6126fdtcZBa93o2RpGlJ/BEgi1Fbs0cQCM92vVBhke9B5Y5bMRHkvjA5xE3RRYD
 sP6rXnF3T4oeVMpRBQ2hgAqetI9A0jU70vXZb/iDotgt2ci8RzqwVi9iQH4fPAE717Y0RzqySd3
 Bp7V0CRrmXins5DU4ytlH3dXPe/ga7wUznnKhWA/1pfoAiDz1kwUnxmvuwZT7nPIpUeH54FgKbu
 CrrBJQ+IHgr7OEbEPopwjMTIXEw2nTzPToJQ9wkjCdbYykS5PM6qSlJy6dphWcHE+9UHlI/WJnd
 fs3gPz1U0Y3ES68YSmw==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b320b14 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=4PlCWb5gbN4MSf833pUA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: wf3qiVL9tfDuToFohC7v6IGlUMV9zmhh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNyBTYWx0ZWRfX27i6gtDQU5rs
 hTQLDvaUGz5AqZocye9ItC8W8xtHuJ7FUzzu5eNtUfKa0UpQgRc9aU7QM7yEtbqs323wqBrGWFA
 SYdE7tXbYNEVc+lGQLKXxqKI1ZFtvXo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230910_477279_3F79DE0E 
X-CRM114-Status: GOOD (  19.49  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The QMP combo PHY uses connector orientation to select the DP TX path in
reduced-lane modes. Avoid programming the inactive TX block when
DP uses fewer than four lanes.

Added a TX mask: select TX0 for reverse orientation and
TX1 for normal orientation in 1- and 2-lane modes, and select both
blocks for 4-lane mode. Apply the mask consistently to the DP TX
initialization table, drive and emphasis settings, and  PHY
configuration.

Keep the feature opt-in so other QMP combo PHY variants retain their
existing behavior.

---
This series is dependent on below series:
https://lore.kernel.org/all/20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com/

Signed-off-by: naidu nama <naidu.nama@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 84 ++++++++++++++++++-----
 1 file changed, 68 insertions(+), 16 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index e609815019dc..d830c1ee3076 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2616,6 +2616,8 @@ struct qmp_phy_cfg {
 
 	/* true, if PHY needs delay after POWER_DOWN */
 	bool has_pwrdn_delay;
+	/* Program only the orientation-selected DP TX block for fewer than 4 lanes */
+	bool dp_tx_orientation_aware;
 
 	/* Offset from PCS to PCS_USB region */
 	unsigned int pcs_usb_offset;
@@ -3441,6 +3443,7 @@ static const struct qmp_phy_cfg sm8750_usb3dpphy_cfg = {
 
 static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.offsets		= &qmp_combo_usb43dp_offsets_v8,
+	.dp_tx_orientation_aware = true,
 
 	.serdes_tbl		= glymur_usb43dp_serdes_tbl,
 	.serdes_tbl_num		= ARRAY_SIZE(glymur_usb43dp_serdes_tbl),
@@ -3613,12 +3616,30 @@ static void qmp_v3_dp_aux_init(struct qmp_combo *qmp)
 	       qmp->dp_dp_phy + QSERDES_V3_DP_PHY_AUX_INTERRUPT_MASK);
 }
 
+static u8 qmp_combo_dp_tx_mask(struct qmp_combo *qmp)
+{
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	unsigned int lanes = qmp->dp_opts.lanes;
+
+	/* Keep existing behavior for other PHYs and unsupported lane counts. */
+	if (!cfg->dp_tx_orientation_aware ||
+	    (lanes != 1 && lanes != 2 && lanes != 4))
+		return BIT(0) | BIT(1);
+
+	if (lanes == 4)
+		return BIT(0) | BIT(1);
+
+	/* CC2/reverse uses TX0 and CC1/normal uses TX1. */
+	return qmp->orientation == TYPEC_ORIENTATION_REVERSE ? BIT(0) : BIT(1);
+}
+
 static int qmp_combo_configure_dp_swing(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	unsigned int v_level = 0, p_level = 0;
 	u8 voltage_swing_cfg, pre_emphasis_cfg;
+	u8 tx_mask;
 	int i;
 
 	for (i = 0; i < dp_opts->lanes; i++) {
@@ -3642,10 +3663,18 @@ static int qmp_combo_configure_dp_swing(struct qmp_combo *qmp)
 	voltage_swing_cfg |= DP_PHY_TXn_TX_DRV_LVL_MUX_EN;
 	pre_emphasis_cfg |= DP_PHY_TXn_TX_EMP_POST1_LVL_MUX_EN;
 
-	writel(voltage_swing_cfg, qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
-	writel(pre_emphasis_cfg, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
-	writel(voltage_swing_cfg, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
-	writel(pre_emphasis_cfg, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	tx_mask = qmp_combo_dp_tx_mask(qmp);
+
+	if (tx_mask & BIT(0)) {
+		writel(voltage_swing_cfg, qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
+		writel(pre_emphasis_cfg,
+		       qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	}
+	if (tx_mask & BIT(1)) {
+		writel(voltage_swing_cfg, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
+		writel(pre_emphasis_cfg,
+		       qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	}
 
 	return 0;
 }
@@ -3959,12 +3988,17 @@ static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp)
 {
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	u8 ln_drv_lvl;
+	u8 tx_mask;
 
 	if (qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl))
 		return;
 
-	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
-	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	tx_mask = qmp_combo_dp_tx_mask(qmp);
+
+	if (tx_mask & BIT(0))
+		writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	if (tx_mask & BIT(1))
+		writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
 
 	qmp_combo_configure_dp_swing(qmp);
 
@@ -4133,6 +4167,7 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
 	bool reverse = (qmp->orientation == TYPEC_ORIENTATION_REVERSE);
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	u32 bias0_en, drvr0_en, bias1_en, drvr1_en;
+	u8 tx_mask;
 	u32 status;
 	int ret;
 
@@ -4140,6 +4175,8 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
 	if (ret < 0)
 		return ret;
 
+	tx_mask = qmp_combo_dp_tx_mask(qmp);
+
 	if (dp_opts->lanes == 1) {
 		bias0_en = reverse ? 0x3e : 0x15;
 		bias1_en = reverse ? 0x15 : 0x3e;
@@ -4157,19 +4194,27 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
 		drvr1_en = 0x30;
 	}
 
-	writel(0x8f, qmp->dp_tx + QSERDES_V8_LALB_CLKBUF_ENABLE);
-	writel(0x87, qmp->dp_tx2 + QSERDES_V8_LALB_CLKBUF_ENABLE);
-	writel(drvr0_en, qmp->dp_tx + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
-	writel(bias0_en, qmp->dp_tx + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
-	writel(drvr1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
-	writel(bias1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
+	if (tx_mask & BIT(0)) {
+		writel(0x8f, qmp->dp_tx + QSERDES_V8_LALB_CLKBUF_ENABLE);
+		writel(drvr0_en, qmp->dp_tx + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
+		writel(bias0_en,
+		       qmp->dp_tx + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
+	}
+	if (tx_mask & BIT(1)) {
+		writel(0x87, qmp->dp_tx2 + QSERDES_V8_LALB_CLKBUF_ENABLE);
+		writel(drvr1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
+		writel(bias1_en,
+		       qmp->dp_tx2 + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
+	}
 
 	writel(0x03, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 	writel(0x23, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 	writel(0x22, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 
-	writel(0x0a, qmp->dp_tx + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
-	writel(0x0a, qmp->dp_tx2 + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+	if (tx_mask & BIT(0))
+		writel(0x0a, qmp->dp_tx + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+	if (tx_mask & BIT(1))
+		writel(0x0a, qmp->dp_tx2 + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
 
 	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 
@@ -4435,13 +4480,20 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	void __iomem *tx = qmp->dp_tx;
 	void __iomem *tx2 = qmp->dp_tx2;
+	u8 tx_mask;
 
 	mutex_lock(&qmp->phy_mutex);
 
 	qmp_combo_dp_serdes_init(qmp);
 
-	qmp_configure_lane(qmp->dev, tx, cfg->dp_tx_tbl, cfg->dp_tx_tbl_num, 1);
-	qmp_configure_lane(qmp->dev, tx2, cfg->dp_tx_tbl, cfg->dp_tx_tbl_num, 2);
+	tx_mask = qmp_combo_dp_tx_mask(qmp);
+
+	if (tx_mask & BIT(0))
+		qmp_configure_lane(qmp->dev, tx, cfg->dp_tx_tbl,
+				   cfg->dp_tx_tbl_num, 1);
+	if (tx_mask & BIT(1))
+		qmp_configure_lane(qmp->dev, tx2, cfg->dp_tx_tbl,
+				   cfg->dp_tx_tbl_num, 2);
 
 	/* Configure special DP tx tunings */
 	cfg->configure_dp_tx(qmp);
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
