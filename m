Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7638606A32E
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 11:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ywm4DhSl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7Zt7WY99rZWWUokiEWkfkN/zWPSOP22ZX7uPgXVkIKI=; b=ywm4DhSl4amM8haZtdjmHvWscA
	k2dJRMlxMBypfkuFcYMCf3bmG66T5xOfX3JyT9VXBS2iQpGR/eeHjP+yJbvs6qkPAZJsmR67GXF27
	+JqdwMyz0OkuRFy9vpxZzM1p84/uKZWzjTVSLX/Qg5zWDoqxb0jDwxefon61s3CzuBCNVT0oLT+Bd
	ethHu96HFX1J29l8SosIp6P0Zmw1ff9rZGcFsyHyMsV8amjb2fEyn/RrLlGpGFoX9sawDeYSzyYGv
	BOR8313iXtO/w32yZowLpdj9Jg3PpL/k8xKmV/A6tyhTRYU211X06ZHN+ELoGpCgLj6s0PIrcw4y0
	r+G7VtCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyM7-00000000Vmc-2LM4;
	Fri, 11 Dec 2026 11:00:03 +0000
Received: from smtpbgbr2.qq.com ([54.207.22.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyM3-00000000Vdp-2OZM
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 11:00:02 +0000
X-QQ-mid: zesmtpip2t1796986773ta6d75ba9
X-QQ-Originating-IP: 0x/fvYa94jkgQsM8L7mj8fjK3RxHdhCs3ll8JOrc9yw=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 18:59:31 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14762926744825246755
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 18:59:18 +0800
Subject: [PATCH 2/3] phy: qcom: qmp-combo: Add Milos support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-milos-combo-phy-v1-2-a3676a0fb109@radxa.com>
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
In-Reply-To: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3448; i=sophon@radxa.com;
 h=from:subject:message-id; bh=xExQIOPRZUM/dGFcrzcsB5uHwBRbJGqkPFsz7D9lxgI=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnS13uffMp5vfvW9dCzFe4yEl7q1hUb5L63nKhx42her
 jD3jrNuRykLgxgXg6yYIotCPMNc9srca0/FSvVg5rAygQxh4OIUgJucwMgwMdeu5qh307v/c9f5
 X5ooHxJyfVXs/51frvcdvSDn/etHGiPDfIOPhVFas9+9igqse/yh1PzR4zv+j9fdnPD1TsravXy
 buAA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: N8nNIaELF1sd7nlp8SH2pUyXdDTaFxvmjuylGgPzq1vuYgohvY5+Gk5C
	Ur9VJ8kE/qUkfRbH72pZuY+Vhp57v7aG4adm+UYBxmSA2+ei30xK02Sn4+eEiC7Duj7iv4G
	LaFY2XxAnqgHmmJAYlHp0AaskiVYKyNwlES6PsudhYtWNN1pNrCpyf0qFHmfc0DHNIwB4mn
	x8pZe8chRqykhVsv86lOMnLQkHaoMcQ5FAwF9sUWG3RlNwMpaMALiTnS/lMnwHqxIrKa3Yy
	hW4wevzv1aG7Sa6JaJFvrTWpkVpuekE69KV4wpbT8eLEpFl6PODnbGLeXGrsLQma0OPuRBh
	k6iOOlp9mQoc0TmTLuQwPC4dlgC0fCnVGcsoE6rfAffcGtOFLaVthOLNIyDaR20s5zhVAWI
	sDc9sRnyHMBQaXxj2J/8fYnW3h1n89bToBF70+MwC0h6XqfshstaH1ZgGrOLpx4Jlb6BS/O
	6tAE3O3xhaTzztAWOehR2W7PcZwNpTgPYL8bxwyHnb1ZQ02/3uJmRoRCTf2dBpSAkgjXhFN
	w86k7rFmUPvvgv5T5iNBiGvGGQpjebSnIsZQNrNDDcDfUw+lzJwFAwh4T8w8gp4ErAnHBRa
	+u7nlgu5G1kcsfIo1F2/FI4KwMD5LrEGtZd+aRjs8F4ytDfMu1usZ3JEji+Dg72HHq03PHq
	GSQPmF3AytYUwSayu6CQX4Ceipuc0mA+tR0nFs/pzftjVEqr/hnDUxej6mqBj/LWKiSaal9
	lZK6ELhdrHjvzmDect8RxVUmbKIqr2w3hX5cN2c86HORybQvarvgAkzxdtgFWZ80+Yu0BC1
	TMAH8Q67GsbFZGJuXWagYPBPSN9UcOSHguEn19yAA9Ayj+Z3CYWD5Mh+l68eB2c8oI6AZ1v
	YFBfyn90jeFvSZwH0hVWe3qvq1YqLm67bCNobYaGTwPa0qI3ArvuJavgBUPETmKAaVNuOb4
	r+uEm74V0y5CocKMEefwwE0cd3kc/EKsNDEZ392iaR0Rq2Li6s558of/f5NRTuDMUoONnat
	lQ+i63KjXExKHVrRgWfsB5Unrz/F3JtHoM4Pl9LsFU750e+tAA6CWTy5f2dakNKVIwVbbHW
	g==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_030000_501332_C2849648 
X-CRM114-Status: GOOD (  10.17  )
X-Spam-Score: -1.9 (-)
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

Qualcomm Milos has a 4nm QMP USB3/DP combo PHY with a 19.2 MHz reference
clock, using the V6 register layout and resource offsets.

Its USB3 initialization sequence is a combination of existing tables:
the SAR2130P SerDes, the SM8475 RX and the SM8550 TX, PCS and PCS_USB
tables. This only differs from SM8475 in also programming
POWER_STATE_CONFIG1 from the SM8550 PCS_USB table, so add a separate
configuration for it.

The DisplayPort side uses the v6 v1 PLL tables together with the same
voltage swing and pre-emphasis settings as SM8550.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..35ee44f91ab4 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2778,6 +2778,51 @@ static const struct qmp_combo_offsets qmp_combo_usb43dp_offsets_v8 = {
 	.txb		= 0x5000,
 };
 
+static const struct qmp_phy_cfg milos_usb3dpphy_cfg = {
+	.offsets		= &qmp_combo_offsets_v6,
+
+	.serdes_tbl		= sar2130p_usb3_serdes_tbl,
+	.serdes_tbl_num		= ARRAY_SIZE(sar2130p_usb3_serdes_tbl),
+	.tx_tbl			= sm8550_usb3_tx_tbl,
+	.tx_tbl_num		= ARRAY_SIZE(sm8550_usb3_tx_tbl),
+	.rx_tbl			= sm8475_usb3_rx_tbl,
+	.rx_tbl_num		= ARRAY_SIZE(sm8475_usb3_rx_tbl),
+	.pcs_tbl		= sm8550_usb3_pcs_tbl,
+	.pcs_tbl_num		= ARRAY_SIZE(sm8550_usb3_pcs_tbl),
+	.pcs_usb_tbl		= sm8550_usb3_pcs_usb_tbl,
+	.pcs_usb_tbl_num	= ARRAY_SIZE(sm8550_usb3_pcs_usb_tbl),
+
+	.dp_serdes_tbl		= qmp_v6_dp_v1_serdes_tbl,
+	.dp_serdes_tbl_num	= ARRAY_SIZE(qmp_v6_dp_v1_serdes_tbl),
+	.dp_tx_tbl		= qmp_v6_dp_tx_tbl,
+	.dp_tx_tbl_num		= ARRAY_SIZE(qmp_v6_dp_tx_tbl),
+
+	.serdes_tbl_rbr		= qmp_v6_dp_v1_serdes_tbl_rbr,
+	.serdes_tbl_rbr_num	= ARRAY_SIZE(qmp_v6_dp_v1_serdes_tbl_rbr),
+	.serdes_tbl_hbr		= qmp_v6_dp_v1_serdes_tbl_hbr,
+	.serdes_tbl_hbr_num	= ARRAY_SIZE(qmp_v6_dp_v1_serdes_tbl_hbr),
+	.serdes_tbl_hbr2	= qmp_v6_dp_v1_serdes_tbl_hbr2,
+	.serdes_tbl_hbr2_num	= ARRAY_SIZE(qmp_v6_dp_v1_serdes_tbl_hbr2),
+	.serdes_tbl_hbr3	= qmp_v6_dp_v1_serdes_tbl_hbr3,
+	.serdes_tbl_hbr3_num	= ARRAY_SIZE(qmp_v6_dp_v1_serdes_tbl_hbr3),
+
+	.swing_hbr_rbr		= &qmp_dp_v5_voltage_swing_hbr_rbr,
+	.pre_emphasis_hbr_rbr	= &qmp_dp_v6_pre_emphasis_hbr_rbr,
+	.swing_hbr3_hbr2	= &qmp_dp_v5_voltage_swing_hbr3_hbr2,
+	.pre_emphasis_hbr3_hbr2 = &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
+
+	.dp_aux_init		= qmp_v4_dp_aux_init,
+	.configure_dp_tx	= qmp_v4_configure_dp_tx,
+	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
+	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+
+	.regs			= qmp_v6_usb3phy_regs_layout,
+	.reset_list		= msm8996_usb3phy_reset_l,
+	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
+	.vreg_list		= qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+};
+
 static const struct qmp_phy_cfg sar2130p_usb3dpphy_cfg = {
 	.offsets		= &qmp_combo_offsets_v6,
 
@@ -5681,6 +5726,10 @@ static const struct of_device_id qmp_combo_of_match_table[] = {
 		.compatible = "qcom,hawi-qmp-usb3-dp-phy",
 		.data = &hawi_usb3dpphy_cfg,
 	},
+	{
+		.compatible = "qcom,milos-qmp-usb3-dp-phy",
+		.data = &milos_usb3dpphy_cfg,
+	},
 	{
 		.compatible = "qcom,nord-qmp-usb3-dp-phy",
 		.data = &nord_usb3dpphy_cfg,

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
