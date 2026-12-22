Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E59606A333
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 05:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JtCSBkFg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rr55EvUtEq0S/UaNJbbXje/L2lrYNBIvrcdEXm50amE=; b=JtCSBkFgFGwiJuYGEYMvaYUQF6
	b7JyqsrmR9bB9W+7x9YpkvYcvTX+Fhqb9JUA8krxvFOoc1aJUnGIZj6cnEVFFgbFCu5Hr+ZRnExpU
	URAuRgpRSBN44uqQovJEIW19RIm5zK9W2Etdg2xA3CXbQ8gtHLVmfkswUOzl1/sjr3KsRAob8fcm/
	Ic6sjueaXN8KvdYeULeh1lcEv/furMmHndmdLsl/5S0wWCK6ALsHK/MT3f6sAWyTjkMKpdXtINQ+X
	BxGT61Mfsov+5W+nLwStC+JtZWCxWdXYPvgAxp57pn3WzwU4CXTjlymsKglpeBNNH3ZMTqCfAGBQP
	AT6EKVuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsds-00000009myM-1uWG;
	Tue, 22 Dec 2026 05:42:32 +0000
Received: from smtpbgeu1.qq.com ([52.59.177.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsdm-00000009mu6-2gS4
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 05:42:31 +0000
X-QQ-mid: zesmtpip3t1797918126tfcf12d8f
X-QQ-Originating-IP: g9SsMf0SdoettqHkc3dpVmJEj5yySQoTcYNfHrjNFaQ=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 22 Dec 2026 13:42:04 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14534319116868052644
EX-QQ-RecipientCnt: 16
From: Xilin Wu <sophon@radxa.com>
Date: Tue, 22 Dec 2026 13:41:48 +0800
Subject: [PATCH v2 2/3] phy: qcom: qmp-combo: Add Milos support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-milos-combo-phy-v2-2-b9c41cd57e46@radxa.com>
References: <20261222-milos-combo-phy-v2-0-b9c41cd57e46@radxa.com>
In-Reply-To: <20261222-milos-combo-phy-v2-0-b9c41cd57e46@radxa.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 dragon@radxa.com, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3509; i=sophon@radxa.com;
 h=from:subject:message-id; bh=seZgQuI5qkwh7ZGSjkNoo9Pu+fzPPhpZ9GoIiXyE1Ls=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlavMtKfmxWUmH7dZ898exuxrPKh7ZHu32pfPvClm35s
 s/MUzL7OkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEwkfA4jw6rEbWeK3m0+uVfl
 xN554iv3uzOnLuEJuX6sTqbR6cHC6G5Ghn0TfVdwsMffjjrzL91vw7PdvEdO52vOfnrkX/qyOen
 6kvwA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OSjQccS6YHkHao5KD9EIagVs16Jr+hq9vNsd08UZzo6Hyu9mapKZXALk
	m/mwGP7xDSa4z/GRRY5RB1nE2STUupv6NKxM/FyoGybGoX1e4/Txk1OiSvMjagA+jwK1qy7
	dvIc8/uMjAAZVfIuM9JIaERdCVcOK5Ow4Vra0vIK16X4z0xMnrq/2hUrkxa1V3JhSmRs9fX
	a4Xf/+c4PXNSQrqdHXtpfTJD+7J7LIRrOePgje8oqiWPf6jPAMKjiB34SzjjycjBRY1PdSB
	rRJ6lZvZAa+xW51OYkoCqeUSa4a8KnBL1OTOxz+EPB3dmTdFeZsP5aKsBN/JmllNHR++fvX
	stf7kF+o7WfwTqpoMbF/UfU+Og28q9XuBiBtpg5OawD76LR87mjUdDx/X0fOqZRfYo6O80v
	kqkSICnv7JzcC8Oneu36IBIBfWqPanaYoqQGVS5Y77EXoulxVBdv6OdgKMc1nVw3AFAEE6O
	8rs8gucAc7H+ymy5BLmo35Ez/pzckmeLrqqnibNz/DSV7X7Sgil7FBhF+TwXHEam2DVZgt5
	JnPY0f2tbkShXoh0QiYtEawUsRahrkUPIpP8lEBCw5MaR5H7D5X30Fi7A9peWhWh3br1pYZ
	Q0N4+RWd4+55B3VwVfTfmWbovTvq2f/mu6QMiMD/vhinfFh6JMavl0xtJW8X57fFPIHD+Am
	MMuakqNCXOzqfSAgYZztvboFry9XgBkproyOZdmvzs6/rJzU2QiejsC74BmrIuBgEpeVtwg
	GnxpcV3KK2QrffxeG/eTtBLHvMs0ZjFVFOrcUm0/c1NgvJ/miBkvgKh8V8TqOLNxuobb+l7
	wIlg7gMkinHVwR5mcGXLQ7lXQOxQEdKrL6SZH0nKOTp3FeswLaddA49puNCvFveLoS++ddD
	aTW+x9+EKWJSwm/1he8GuKuW1kRCcqIURZFnUk7YNOYrTepXww9xzZgjZt1lPBEeyTwafad
	5nBuy+/PRmCzRS/IXj4mGSds+mBfpPoW2XCoaXY1jsp7Xuia2alIR44tHVjlS9MlGweWN8S
	911alNFZ+xEdj31BtivT5ZWEYtkUw=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_214227_218187_59E742F1 
X-CRM114-Status: UNSURE (   9.34  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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
