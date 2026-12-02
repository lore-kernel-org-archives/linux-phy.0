Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4067606A329
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 04:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CCm/B9Ow;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwyKZ9qr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1QXiaUS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MWw/MLiXzsa/USCKAXbLmi6QQI0ZNtDZSYPDXvg0+tw=; b=CCm/B9OwAPtuPf0LCeGuc+ex4u
	c1kZZV4EyTGOPmrZqWdwjGQLab6ZyWERPJegELlNOsaBGrPAaGLCd7uRueYuVYLsNtOF0KlVYidsF
	GmMxegf6t+P1l+pr3d62Knu1EHsQeR2Gqo1zLN9lLfAqt5uCZl0yQU5Gj9oz8UkjHIIVABzPsK7X8
	iVId9TrOaaETJtcnyv6xXXBTqu7Aw3HVRrmx/Xkc/V1cyxJSqf5O2FjSIA4zxphuDn/k91CbWPEPN
	/V12EhMMn1MJtSisdzSAVQxK+HOnulI4Sz2+bOEVf8aUieA6/xrKTSprKpuejsOG9BeK2i7+Uj9as
	vDoc1g9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcGk-0000000AD5y-1ihb;
	Wed, 02 Dec 2026 04:48:38 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcGh-0000000AD4s-2o9K
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 04:48:37 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u8UB1858200
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 04:48:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nI
	TyMjzD/E=; b=AwyKZ9qr6QOClqbHoeDvI8T4tLmpSCamTLx8g22TKqHXM8RIaFS
	2pbpnqBBKRNoQsaNHaSh1b7x8ADM3VgIYjvbP5MNjNuj0ZEp51Gk+u1PegtScVxF
	93hLpI25foRt2pP8PCm7StEuImkcB3xEg+xEpYdKISCOjpt5T9kSbk60tnMkKf+n
	ZeFBOJNcFdgerLxajkkrgYRHfDGesL5HuY1BwXUsiPyMrTV/iQVUFLwOjHElauLb
	Kkqmz/v9tELucdfAuxcqQ4RUpFbGtoMIyxLd+o9MRW9DUeFoQQ6A+yvDW7BqjTxk
	uTZUvFzApAVsocagwxGxbuEDC4WoDBVfbbg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9hg8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 04:48:34 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso12502116eec.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 20:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796186914; x=1796791714; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nITyMjzD/E=;
        b=c1QXiaUS3uXrMlYf+YkPxxlhxZOnoETan4PSyF6Xa5oOAmtLRn8L/BGEtM/TtvPMmV
         FXv0RBz1H7uG0t5x2Csj3LaY3kokV3grd/rvtg/V3CGjUoOtT1mI4n2stfuBG4F2aHul
         2LBs2wRFtBtTqRBQhRzbThpc/QKmbqot9yWu4kWYWkfHmuK9ci513Ihl80HEg8zsJvmT
         p8Byw+L5pJcW77Sz9CNQC3po0XCQg1UpbDFtyb6hbh3M7qYuxKz/PfBMKrW1VFxEwYI5
         4fCrogD8bTIqOmXl2Nz1ihSDRlHYW3Q2QVz12wTUfjgMviv93Isyysw8Nq72ytBoZXuu
         3+TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186914; x=1796791714;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nITyMjzD/E=;
        b=arn5N3mKg1szHi4eDuWb+AYLalnmIsMrHa1WoJDopSG3hXcj+6lsSJAmSr+S60idMj
         bd7XbqylolNOJdVYKeCFjIPv7Fr6SKOTW8l42dU2ngeaDfbKZdgapYzdLA5ccpIxpgjC
         8hdC4Db3Sgb2WDYHKX3VTyCHljRvfyw2ZvU8sWxHrXHUlliDfcj51aWFjIckY2MndkP/
         3sAuLnb1omEc/t990qix6zgH02VJ72QnTxY4xlRji+JcaSSVT89jW7owq4ABO+bV4cn7
         Z7VV+sO4HPrg2P0rqWgTiQyI33ip0JjDipfDHj9jbo9TAQ23SCcSSmDj5cc4HyfHpEyu
         tLzA==
X-Forwarded-Encrypted: i=1; AL+hErEfJxeDJeUBcSy7F/TcJHzP1v2S3kF2+wDEToYG1TTR5NLxpJdAXL1H2WzFcpSzm4c4CntS2oO//kg=@lists.infradead.org
X-Gm-Message-State: APuU4Z/23VePZ/T8Vcrzaqw2c/KiRk2IKKRMSfYALLa1ahjKgjUVCYFo
	hnsJSPk1J2bLlR7bgfDXQAiELLmONpxA8N6d0HYT4YgTCr46w3203t/P/Xyczp8evhATngF7HBF
	iTb4tzBxuTG3EADHUYg0RXAcD3rxKfAWFkOS6Orchr6EzmWR1IR7pBRVY9pvQYHGgvZ4a5VNBcC
	Op
X-Gm-Gg: AZFdTZd3wConB4ur90Tot0kMfbsv/b5dduLvkvkWYbw6CTnw8bol2jaXvuVg+gG6vuh
	mrPSiVsyn3JQ9DJPCDgnwriMhnDTBPy1fWfCd3RpY8leDJsgXD4wqcCWqQMuet4ZQB122aXWKix
	W0gah3TY3x3NbdzB7NccHvOXHY+khSnpF7ZA4ngQgamCyQvPbrgK01LHjnuajhfpyP7YvvrH7po
	1tE0fn2Sn6aNrQgTmRUM3pdagZf7Q0OF9iY7SoBAEQDzCRzvbT1bva/f3/ZsraO7WIy0gWZKZDN
	tseFjYM6U5N8HNAkdgx76ZqKhCWP2RIjBYNPveYF0jqZ98o2BNdVqE4T2P5LWSHXUaPSpYUqucw
	2T8dCb/GSHdaf+aa4Rq/7G3twTuL1mb0gzP6SdE/nio4u7DafwdxVqcZ2xLKGQUOqN3ziz2t9YT
	ImzHnbFkKPZ+M0uoUBkGGJm8JqsqQ=
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr26770062eec.40.1796186913527;
        Tue, 01 Dec 2026 20:48:33 -0800 (PST)
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr26770037eec.40.1796186913021;
        Tue, 01 Dec 2026 20:48:33 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm140598726eec.10.2026.12.01.20.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:48:32 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        abelvesa@kernel.org, konrad.dybcio@oss.qualcomm.com,
        dmitry.baryshkov@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence check
Date: Tue,  1 Dec 2026 20:48:31 -0800
Message-Id: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fa322 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=en5Wsr_ZPYP0Fusxmy4A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX49l110aeuOHe
 z5yaEkB4ish9E8GvOz2YdjGgZrSmwtD9HlfyGoVP2ANje8WgFL6XizvHa5HRgvvKHcHBwDKejNo
 nx3W3V3Ktz5oytv43mEVD8Vx4S3Ne2c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX+CjUL3O5MFIW
 FMNsxAkMPJRk/D4Rn9edaYiUUPROLMMJpczo03KGjr8zgn4MHGlg63FE7QzpsUrpBnibx7lpKek
 bD22kvADp1J/rxDHkJRDRNxKBwTUGLSuROos6zOm9RsQEo3HtSFPLOOX8dRrLzGeqeiHlz2m7Id
 dZBNpIpUsWpDr9hyU3XrLj1OsA+sNWYhPozi6lTVldJFfagx99eZM9+SwwnaF6BkpytCFtrFK1e
 ept4U4wg1sSdKqfta3vHvdG483XzxBJ5mi1mMmQyp6MOLo4D0HA964ljYukZk45tobEJZdw7vFh
 AzjmDob+hzbt3ZZarb1CjxqVfe5tQBwLo1Z02i5o4EtSYzzG4vpmL6dWbxGC5seNI2d4fUep/Ws
 W4sG+AynFxiAr+Z3L5zhW91uB8UJtQMR8Q5HbQM8Ib7KimPwg2W41JJsLfCbWr+mhDDCVz5VLvO
 VvYTHRY2K1kV9vGXUfw==
X-Proofpoint-ORIG-GUID: 32z3SzgeJxNpuWDhC-QL9F_XSPuLL90I
X-Proofpoint-GUID: 32z3SzgeJxNpuWDhC-QL9F_XSPuLL90I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1011
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_204835_726159_C29F7237 
X-CRM114-Status: GOOD (  16.49  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver decides whether to clear the AON toggle enable bits by using
the USB AON toggle enable register offset as a presence indicator. On V10
PHYs, that register resides at offset 0x00 in the COM AON register space,
causing the check to evaluate false. As a result, the AON toggle bits are
never cleared.

Add a dedicated flag to indicate the presence of AON toggle registers and
use it to guard the corresponding register accesses. Also rename the
aon_toggle mapping and offsets to com_aon, as they represent the COM AON
register space rather than a single toggle register.

Fixes: eca0e717aab1 ("phy: qualcomm: qmp-combo: Add support for Hawi SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 27 +++++++++++++----------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 3acf28c7d7b2..35fcf8681c62 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2513,7 +2513,7 @@ struct qmp_combo_offsets {
 	u16 dp_txa;
 	u16 dp_txb;
 	u16 dp_dp_phy;
-	u16 aon_toggle;
+	u16 com_aon;
 	u16 usb4_serdes;
 	u16 usb4_pcs;
 };
@@ -2592,6 +2592,7 @@ struct qmp_phy_cfg {
 	unsigned int pcs_usb_offset;
 
 	bool invert_cc_polarity;
+	bool has_aon_toggle;
 };
 
 struct qmp_combo {
@@ -2600,7 +2601,7 @@ struct qmp_combo {
 	const struct qmp_phy_cfg *cfg;
 
 	void __iomem *com;
-	void __iomem *aon_toggle;
+	void __iomem *com_aon;
 
 	void __iomem *serdes;
 	void __iomem *tx;
@@ -2749,7 +2750,7 @@ static const struct qmp_combo_offsets qmp_combo_offsets_v8 = {
 
 static const struct qmp_combo_offsets qmp_combo_offsets_v10 = {
 	.com		= 0x0000,
-	.aon_toggle	= 0x0400,
+	.com_aon	= 0x0400,
 	.txa		= 0x1400,
 	.rxa		= 0x1600,
 	.txb		= 0x1800,
@@ -3065,6 +3066,7 @@ static const struct qmp_phy_cfg hawi_usb3dpphy_cfg = {
 	.pcs_usb_tbl_num	= ARRAY_SIZE(hawi_usb3_pcs_usb_tbl),
 
 	.regs			= qmp_v10_usb3phy_regs_layout,
+	.has_aon_toggle		= true,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
 	.vreg_list		= qmp_phy_vreg_l,
@@ -3428,6 +3430,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
+	.has_aon_toggle		= true,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
 	.vreg_list		= qmp_phy_vreg_refgen,
@@ -4095,17 +4098,17 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
 	void __iomem *pcs_aon = qmp->pcs_aon;
 	void __iomem *pcs = qmp->pcs;
 	void __iomem *com = qmp->com;
-	void __iomem *aon_toggle;
+	void __iomem *aon_base;
 	int ret;
 	u32 val;
 
 	if (!force && qmp->init_count++)
 		return 0;
 
-	if (qmp->aon_toggle)
-		aon_toggle = qmp->aon_toggle;
+	if (qmp->com_aon)
+		aon_base = qmp->com_aon;
 	else
-		aon_toggle = qmp->pcs_aon;
+		aon_base = qmp->pcs_aon;
 
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		pcs = qmp->usb4_pcs;
@@ -4155,9 +4158,9 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
 			SW_USB4PHY_RESET_MUX | SW_USB4PHY_RESET);
 
 	/* override hardware control for reset of qmp phy */
-	if (aon_toggle && cfg->regs[QPHY_AON_TOGGLE_ENABLE]) {
-		qphy_clrbits(aon_toggle, cfg->regs[QPHY_AON_TOGGLE_ENABLE], 0x1);
-		qphy_clrbits(aon_toggle, cfg->regs[QPHY_DP_AON_TOGGLE_ENABLE], 0x1);
+	if (aon_base && cfg->has_aon_toggle) {
+		qphy_clrbits(aon_base, cfg->regs[QPHY_AON_TOGGLE_ENABLE], 0x1);
+		qphy_clrbits(aon_base, cfg->regs[QPHY_DP_AON_TOGGLE_ENABLE], 0x1);
 	}
 
 	/* Use software based port select and switch on typec orientation */
@@ -5386,8 +5389,8 @@ static int qmp_combo_parse_dt(struct qmp_combo *qmp)
 	}
 	qmp->dp_dp_phy = base + offs->dp_dp_phy;
 
-	if (offs->aon_toggle)
-		qmp->aon_toggle = base + offs->aon_toggle;
+	if (offs->com_aon)
+		qmp->com_aon = base + offs->com_aon;
 
 	qmp->usb4_serdes = base + offs->usb4_serdes;
 	qmp->usb4_pcs = base + offs->usb4_pcs;
-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
