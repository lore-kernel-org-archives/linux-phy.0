Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DD9606A6B6
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HxK9F9og;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8CJumJs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CQSzuoofMVF4IWlUIkGYlWI2zIQw5MOIPh3Af0AxlcI=; b=HxK9F9ogF/D9YckNRAO6ldSp0Y
	rRlS3HuD2mOQbzFb0gaYLKzDvXbvumc+ZpdanHUumFc1dKA1eqlHvkSGCbjmiKz9u1ta/LHwPrR5X
	LhFv+1/s27aq11LPZ+tNV2OZN6G+uk2ymYfMaUm96IRx4TRtopd4gRJqaTGgjWNiBTwKhj76KD+/q
	0nyKDU5HH1loGsgmbfPUdM9VBOhwRGhbegHD4mYBMmE9YCPAIqn9UpkUlNkRcodjGYKwvDpfXieZb
	SDHVKaT9Q+Cw7BBnx2XtVbydtdlbVX1km2Y9ycOkodk/DD2svTBmIAFHGdvBsMruVDK4MOzLyvyx0
	gZHRSADg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgV-000000078D5-2oUO;
	Thu, 31 Dec 2026 09:42:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgT-000000078AP-21KL
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:42:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A737A618BB;
	Thu, 31 Dec 2026 09:42:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710176;
	b=2u2qCLhwPnURXL80umR8b0s3lyZMG0qUrqqC6xxIcpw9v+SxDEH6jEsEWDEKcJq6/nyp
	 m8GYLLbi5XdKZx6jkXVXgA4+rMo/3TpS531F4paP26uBfJLSGnVsDgwg1t+UL+aWGwgrv
	 WPNNS+UpJlZjDCV67pJ0RbQ15u1vYB5a2/1GAovFE2Mz3ybJcwsCO/jkN/Y5ZXtwLXsVs
	 UWwHFwag2pspJJj38XcdFDbDN/rpEtHyW60ejBB1N3zOeadCkCSvatLePDPQhgaGQJ+y6
	 Z8SVhSmjzjQxJiUjn+PknTj5wD54NhddLnADn8UpEOUloI6uZwmcBwo5IlHrF8EmHqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710176;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BOPsubS26VbRt7w9H2wd3RTTCkpWUy0GzUa/uu47Mho=;
	b=sNHjE6f/VWMwD5X6AFWXAv8mZA8RsYZaMqJIkVYJ3XmEX2ueFj++6jE31cBj5g4Wh86j
	 5RPfYLGbK7rY+T/L+ryla5Iv0y4hyjDsnvDvE4k7yD7yPgDb/3v40kHCRojcgBncSSPJY
	 EHxiAKUBNKJyMf5kFaSpY9AUlfWX/qK8vP8jXPwQCbH11ucVilihxIKmMxoxoEuS2moip
	 /fn9ww1o/kjisQav8FI0kFUKROkpPkrt6RIheNE4Y3PkogrHDdRE0HGDstsJAnApkQ5zy
	 gO8ADzUN7YN9qjabDNjG66DdhOq4prQXxzl2Owo8afE2rNRQb+9dxKYSmYykCTLkaGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E03371F008B4;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710176;
	bh=BOPsubS26VbRt7w9H2wd3RTTCkpWUy0GzUa/uu47Mho=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c8CJumJs+OwPp/q7BfEPr8w3xLyIDJHQsB2OGGRU5SWjRjZgFzL4gTCzL6XvX5y9P
	 Z+sW5zXO9xdkmtWXrx18aifS69SiV5bz8z0BHRwsZDF/o7CFKNThdciX+KvVHHSm+w
	 ImfFDHWlEw/iQcl6MiyPB8Vw9TpjER1IH9kAHqALTQCj2hzSLxlm85RPXmiSk0TChI
	 JToF+tPZYJIYLoeOnrmQIsxnehwH4VIu6ofr+D39BkvL0EV6JYJdHzdoPSTj9rz7XG
	 fcU8+0P46hMz9HPLIhn4fPto4hXagvwZrV/3rKbDxYoS/SF1+O8ara6gTmJjfTQZui
	 e1qRMxzu/gEjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6457758E3C;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:48 +0400
Subject: [PATCH v5 08/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Add
 support for USB3 PHY on IPQ5018
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-ipq5018-usb3-v5-8-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
In-Reply-To: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nitheesh Sekar <quic_nsekar@quicinc.com>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-usb@vger.kernel.org, 
 Stanislaw Pal <kuncy7@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=11024;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=v4/cBoNtjwophtTS626YsuJ3VZB2xkghP6OFl/vuaWQ=;
 b=YNJxGwSdrYyE4BwjRPi/Nlad+HESnbH4Ebwo2cM8GJaLNMQoi+Kt5TFLJf3GbB+evmjhB0+1T
 RGPlkFYBVfvCvE+QDxIWT9/6U5S4kjIgvYdt3CUrlUVDuNfLzWbq9y4
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: george.moussalem@outlook.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: George Moussalem <george.moussalem@outlook.com>

Add support for the USB3 PHY on IPQ5018 chipsets.

The PHY outputs a 250MHz PIPE clock routed to and gated by the GCC, so
register a fixed rate clock. In addition, add the register/value pairs
for the PHY initialization sequence.

The code to acquire clocks and resets is the same as for PCIe so no
changes are needed. Add a USB3-specific helper function to acquire the
required regulator and TCSR syscon for USB mux selection. The PCIe and
USB3 pads are muxed so select USB3 mode in TCSR which needs to occur
before the DWC3 USB3 controller resets. Otherwise, the SS link doesn't
train and remains stuck in RX.Detect.

Add PHY ops for USB3 power on/off sequences to account for USB3-specific
delay timings and enabling/disabling the PHY supply.

Rename the existing reset delay timings to describe they are for PCIe.

Lastly, remove the qcom_uniphy_type enum as the driver makes no
distinction between the PCIe GEN2 or GEN3 PHYs. Instead, leverage the
existing PHY type macros in dt-bindings/phy/phy.h to distinguish between
the PCIe and USB3 PHYs.

Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 .../phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c  | 179 ++++++++++++++++++---
 1 file changed, 157 insertions(+), 22 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
index 49cfc8fbfa67..a5e750430daf 100644
--- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
+++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
@@ -14,15 +14,22 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/units.h>
 
-#define RST_ASSERT_DELAY_MIN_US		100
-#define RST_ASSERT_DELAY_MAX_US		150
-#define PIPE_CLK_DELAY_MIN_US		5000
-#define PIPE_CLK_DELAY_MAX_US		5100
-#define CLK_EN_DELAY_MIN_US		30
-#define CLK_EN_DELAY_MAX_US		50
+#define PCIE_RST_ASSERT_DELAY_MIN_US	100
+#define PCIE_RST_ASSERT_DELAY_MAX_US	150
+#define PCIE_PIPE_CLK_DELAY_MIN_US	5000
+#define PCIE_PIPE_CLK_DELAY_MAX_US	5100
+#define PCIE_CLK_EN_DELAY_MIN_US	30
+#define PCIE_CLK_EN_DELAY_MAX_US	50
+
+#define USB3_RST_ASSERT_DELAY_MIN_US	1
+#define USB3_RST_ASSERT_DELAY_MAX_US	5
+#define USB3_CLK_EN_DELAY_MIN_US	35
+#define USB3_CLK_EN_DELAY_MAX_US	40
+
 #define CDR_CTRL_REG_1		0x80
 #define CDR_CTRL_REG_2		0x84
 #define CDR_CTRL_REG_3		0x88
@@ -42,11 +49,9 @@
 #define PHY_CFG_EIOS_DTCT_REG			0x3e4
 #define PHY_CFG_GEN3_ALIGN_HOLDOFF_TIME		0x3e8
 
-enum qcom_uniphy_type {
-	QCOM_UNIPHY_PCIE = 1,
-	QCOM_UNIPHY_PCIE_GEN2,
-	QCOM_UNIPHY_PCIE_GEN3,
-};
+#define TCSR_USB_MUX_SEL		BIT(0)
+
+#define PHY_IS_USB3(phy)	((phy)->data->phy_type == PHY_TYPE_USB3)
 
 struct qcom_uniphy_regs {
 	u32 offset;
@@ -71,6 +76,9 @@ struct qcom_uniphy {
 	int num_resets;
 	void __iomem *base;
 	int lanes;
+	struct regulator *vreg;
+	struct regmap *tcsr;
+	unsigned int mux_offset;
 };
 
 #define PHY_INIT_CFG(o, v)		\
@@ -92,6 +100,14 @@ static const struct qcom_uniphy_regs ipq5018_pcie_regs[] = {
 	PHY_INIT_CFG(PCS_INTERNAL_CONTROL_2, 0xf101),
 };
 
+static const struct qcom_uniphy_regs ipq5018_usb3_regs[] = {
+	PHY_INIT_CFG(SSCG_CTRL_REG_4, 0x1cb9),
+	PHY_INIT_CFG(SSCG_CTRL_REG_5, 0x023a),
+	PHY_INIT_CFG(SSCG_CTRL_REG_3, 0xd360),
+	PHY_INIT_CFG(SSCG_CTRL_REG_1, 0x1),
+	PHY_INIT_CFG(SSCG_CTRL_REG_2, 0xeb),
+};
+
 static const struct qcom_uniphy_regs ipq5332_pcie_regs[] = {
 	PHY_INIT_CFG(PHY_CFG_PLLCFG, 0x30),
 	PHY_INIT_CFG(PHY_CFG_EIOS_DTCT_REG, 0x53ef),
@@ -100,15 +116,23 @@ static const struct qcom_uniphy_regs ipq5332_pcie_regs[] = {
 
 static const struct qcom_uniphy_data ipq5018_pcie_data = {
 	.lane_offset	= 0x800,
-	.phy_type	= QCOM_UNIPHY_PCIE_GEN2,
+	.phy_type	= PHY_TYPE_PCIE,
 	.init_seq	= ipq5018_pcie_regs,
 	.init_seq_num	= ARRAY_SIZE(ipq5018_pcie_regs),
 	.pipe_clk_rate	= 125 * MEGA,
 };
 
+static const struct qcom_uniphy_data ipq5018_usb3_data = {
+	.lane_offset	= 0x800,
+	.phy_type	= PHY_TYPE_USB3,
+	.init_seq	= ipq5018_usb3_regs,
+	.init_seq_num	= ARRAY_SIZE(ipq5018_usb3_regs),
+	.pipe_clk_rate	= 250 * MEGA,
+};
+
 static const struct qcom_uniphy_data ipq5332_pcie_data = {
 	.lane_offset	= 0x800,
-	.phy_type	= QCOM_UNIPHY_PCIE_GEN3,
+	.phy_type	= PHY_TYPE_PCIE,
 	.init_seq	= ipq5332_pcie_regs,
 	.init_seq_num	= ARRAY_SIZE(ipq5332_pcie_regs),
 	.pipe_clk_rate	= 250 * MEGA,
@@ -151,7 +175,7 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 		return ret;
 	}
 
-	usleep_range(RST_ASSERT_DELAY_MIN_US, RST_ASSERT_DELAY_MAX_US);
+	usleep_range(PCIE_RST_ASSERT_DELAY_MIN_US, PCIE_RST_ASSERT_DELAY_MAX_US);
 
 	ret = reset_control_bulk_deassert(phy->num_resets, phy->resets);
 	if (ret) {
@@ -159,7 +183,7 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 		return ret;
 	}
 
-	usleep_range(PIPE_CLK_DELAY_MIN_US, PIPE_CLK_DELAY_MAX_US);
+	usleep_range(PCIE_PIPE_CLK_DELAY_MIN_US, PCIE_PIPE_CLK_DELAY_MAX_US);
 
 	ret = clk_bulk_prepare_enable(phy->num_clks, phy->clks);
 	if (ret) {
@@ -168,13 +192,90 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 		return ret;
 	}
 
-	usleep_range(CLK_EN_DELAY_MIN_US, CLK_EN_DELAY_MAX_US);
+	usleep_range(PCIE_CLK_EN_DELAY_MIN_US, PCIE_CLK_EN_DELAY_MAX_US);
 
 	qcom_uniphy_pcie_usb3_init(phy);
 
 	return 0;
 }
 
+static int qcom_uniphy_usb3_power_off(struct phy *x)
+{
+	struct qcom_uniphy *phy = phy_get_drvdata(x);
+
+	clk_bulk_disable_unprepare(phy->num_clks, phy->clks);
+
+	reset_control_bulk_assert(phy->num_resets, phy->resets);
+
+	regulator_disable(phy->vreg);
+
+	return 0;
+}
+
+static int qcom_uniphy_usb3_power_on(struct phy *x)
+{
+	struct qcom_uniphy *phy = phy_get_drvdata(x);
+	int ret;
+
+	ret = regulator_enable(phy->vreg);
+	if (ret) {
+		dev_err(phy->dev, "failed to enable regulator: %d\n", ret);
+		return ret;
+	}
+
+	ret = reset_control_bulk_assert(phy->num_resets, phy->resets);
+	if (ret) {
+		dev_err(phy->dev, "reset assert failed (%d)\n", ret);
+		goto err_disable_regulator;
+	}
+
+	usleep_range(USB3_RST_ASSERT_DELAY_MIN_US, USB3_RST_ASSERT_DELAY_MAX_US);
+
+	ret = reset_control_bulk_deassert(phy->num_resets, phy->resets);
+	if (ret) {
+		dev_err(phy->dev, "reset deassert failed (%d)\n", ret);
+		goto err_disable_regulator;
+	}
+
+	ret = clk_bulk_prepare_enable(phy->num_clks, phy->clks);
+	if (ret) {
+		dev_err(phy->dev, "clk prepare and enable failed %d\n", ret);
+		reset_control_bulk_assert(phy->num_resets, phy->resets);
+		goto err_disable_regulator;
+	}
+
+	usleep_range(USB3_CLK_EN_DELAY_MIN_US, USB3_CLK_EN_DELAY_MAX_US);
+
+	qcom_uniphy_pcie_usb3_init(phy);
+
+	return 0;
+
+err_disable_regulator:
+	regulator_disable(phy->vreg);
+
+	return ret;
+}
+
+static int qcom_uniphy_usb3_get_resources(struct platform_device *pdev,
+					  struct qcom_uniphy *phy)
+{
+	struct device *dev = phy->dev;
+
+	phy->vreg = devm_regulator_get(dev, "vdd");
+	if (IS_ERR(phy->vreg))
+		return dev_err_probe(dev, PTR_ERR(phy->vreg), "failed to get regulator\n");
+
+	phy->tcsr = syscon_regmap_lookup_by_phandle_args(dev->of_node,
+							 "qcom,phy-usb-mux-sel",
+							 1, &phy->mux_offset);
+	if (IS_ERR(phy->tcsr))
+		return dev_err_probe(dev, PTR_ERR(phy->tcsr), "failed to get regmap\n");
+
+	phy->lanes = 1;
+
+	return 0;
+}
+
 static int qcom_uniphy_pcie_usb3_get_resources(struct platform_device *pdev,
 					       struct qcom_uniphy *phy)
 {
@@ -206,6 +307,13 @@ static int qcom_uniphy_pcie_usb3_get_resources(struct platform_device *pdev,
 
 	phy->num_resets = count;
 
+	if (PHY_IS_USB3(phy))
+		return qcom_uniphy_usb3_get_resources(pdev, phy);
+
+	ret = of_property_read_u32(dev_of_node(dev), "num-lanes", &phy->lanes);
+	if (ret)
+		return dev_err_probe(dev, ret, "Couldn't read num-lanes\n");
+
 	return 0;
 }
 
@@ -233,7 +341,8 @@ static inline int phy_pipe_clk_register(struct qcom_uniphy *phy, int id)
 	struct clk_hw *hw;
 	char name[64];
 
-	snprintf(name, sizeof(name), "phy%d_pipe_clk_src", id);
+	snprintf(name, sizeof(name), "%sphy%d_pipe_clk_src",
+		 (PHY_IS_USB3(phy)) ? "usb" : "", id);
 	hw = devm_clk_hw_register_fixed_rate(phy->dev, name, NULL, 0,
 					     data->pipe_clk_rate);
 	if (IS_ERR(hw))
@@ -243,10 +352,19 @@ static inline int phy_pipe_clk_register(struct qcom_uniphy *phy, int id)
 	return devm_of_clk_add_hw_provider(phy->dev, of_clk_hw_simple_get, hw);
 }
 
+static int qcom_uniphy_usb_mux_select(struct qcom_uniphy *phy, bool enable)
+{
+	return regmap_assign_bits(phy->tcsr, phy->mux_offset,
+				  TCSR_USB_MUX_SEL, enable);
+}
+
 static const struct of_device_id qcom_uniphy_pcie_usb3_id_table[] = {
 	{
 		.compatible = "qcom,ipq5018-uniphy-pcie-phy",
 		.data = &ipq5018_pcie_data,
+	}, {
+		.compatible = "qcom,ipq5018-uniphy-usb3-phy",
+		.data = &ipq5018_usb3_data,
 	}, {
 		.compatible = "qcom,ipq5332-uniphy-pcie-phy",
 		.data = &ipq5332_pcie_data,
@@ -262,6 +380,12 @@ static const struct phy_ops qcom_uniphy_pcie_ops = {
 	.owner          = THIS_MODULE,
 };
 
+static const struct phy_ops qcom_uniphy_usb3_ops = {
+	.power_on	= qcom_uniphy_usb3_power_on,
+	.power_off	= qcom_uniphy_usb3_power_off,
+	.owner          = THIS_MODULE,
+};
+
 static int qcom_uniphy_pcie_usb3_probe(struct platform_device *pdev)
 {
 	struct phy_provider *phy_provider;
@@ -281,16 +405,15 @@ static int qcom_uniphy_pcie_usb3_probe(struct platform_device *pdev)
 	if (!phy->data)
 		return -EINVAL;
 
-	ret = of_property_read_u32(dev_of_node(dev), "num-lanes", &phy->lanes);
-	if (ret)
-		return dev_err_probe(dev, ret, "Couldn't read num-lanes\n");
-
 	ret = qcom_uniphy_pcie_usb3_get_resources(pdev, phy);
 	if (ret < 0)
 		return dev_err_probe(&pdev->dev, ret,
 				     "failed to get resources: %d\n", ret);
 
-	generic_phy = devm_phy_create(phy->dev, NULL, &qcom_uniphy_pcie_ops);
+	if (PHY_IS_USB3(phy))
+		generic_phy = devm_phy_create(phy->dev, NULL, &qcom_uniphy_usb3_ops);
+	else
+		generic_phy = devm_phy_create(phy->dev, NULL, &qcom_uniphy_pcie_ops);
 	if (IS_ERR(generic_phy))
 		return PTR_ERR(generic_phy);
 
@@ -305,6 +428,18 @@ static int qcom_uniphy_pcie_usb3_probe(struct platform_device *pdev)
 	if (IS_ERR(phy_provider))
 		return PTR_ERR(phy_provider);
 
+	/*
+	 * Select USB mux before the controller comes out of reset. Selecting it
+	 * later in .power_on leaves the SuperSpeed pads muxed away while the
+	 * controller resets, and the SS link training remains in Rx.Detect
+	 */
+	if (PHY_IS_USB3(phy)) {
+		ret = qcom_uniphy_usb_mux_select(phy, true);
+		if (ret)
+			return dev_err_probe(&pdev->dev, ret,
+					     "failed to select usb mux\n");
+	}
+
 	return 0;
 }
 

-- 
2.53.0



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
