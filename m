Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4FA60A260A
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hZOcf5rU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WwM52Op1Eb+sKEmUIAlswO2s4MVVTUnvuxRqhCqAfYc=; b=hZOcf5rU9YMSGpS/Jurw1ad3Lp
	WlHCmqVpqCG8kU2TYExu0C2sCS3YyC6KhwDMz8LymXO7BHz4i7/p5cez1LvVmunhCzDGPIIBTUYKY
	yYtPl0Fi/VZYptvpVJHQI3gsl+Qq/P/tyMmKok63m4heYOX+WBeosdzuR1RXbFJWEagV/32AJHCzq
	/Na04AyHbi5slUHPh0f8Dk+dD84s4vMsW68JiVbwsuigPy9N8WHz4mv4kX8yYRk3+Dw+6AKLZkLJG
	y1KW6enGZcM8Xovn90TtlxqA2t/h8kKHFeJBwTK9WJv1BBJTfIpjkCZGitlKTcrwFLyPQjKtEEGT3
	SyCT2ACA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhk-00000004gj4-0ZDx;
	Sun, 13 Dec 2026 11:25:24 +0000
Received: from mail-wr1-f41.google.com ([209.85.221.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchha-00000004gSI-32cZ
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:17 +0000
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1389234f8f.2
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 03:25:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161113; x=1797765913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ansyZbzqVc4rYrn9Esl7q/bzpmJdm/8oIkofP9DXoJo=;
        b=SO7fCyM6/ABFEuEujoElfVqQz3szo7JftwF49J2EOkp9Ea1fIu4yh4hl/Fi7C39lZM
         zguOnHIaq6m7nns3k2oUs3K576ESFeF6EE75Lwux9O6mWeiH3TOgk8cilNJIW2CiuHCA
         4OzPbaNmSP0n+SeuU3adxAiAfxAn+id5BAmuofgN9fYo2VYT5Ntcslj3g69kjYx2uCDC
         fxfyVHSDrOzD1+R4gTtMLimgeei8mPH843/WfGprbhu1wycG/ykL2NYttVeUsJTnktLC
         /SNhTMjTe3lLdNOvL0hGq+uKCpjNFHjPnTr/c3mLEExtBUMpby9x+Hgu3Eo4V7VjXymn
         LlIQ==
X-Forwarded-Encrypted: i=1; AL+hErHIqt+Nv7K+SfjnZqzrK3AosX5JGJBWbHYkIvSuROzhQpTr0g+dA9uZF6Ksc932P3JJm/qIgRJ+6wQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uEBDdI4VPg6RPNFS3FTzT1LqmMvfqVA1q4OAzTB2qK7ebl+OfDS
	5MUi7sIU5lyQwaEQjSOBy0h0ORSqM2aUxWfVOEcfqCej1aW2StjTAQIx
X-Gm-Gg: AZFdTZfzgyoVSpIZaJKem/2c9F4eoSSiCBFYQvVDHO5Abk5lpw5ZkM37tzVx0Ui4uwd
	2mL+5O2YA+0ix6NorH5zAzzBzGbSY9nBiQS8y0kORD0WwW2jsaS9bueCRrnhLB32vBIl3OfwI2C
	eplB1CSmAFlOCWJIUtehlBxUvOZzvCz6MDEzyJ6DFm7QHq0shRLHERPtrTLqF9JLjPvsPxkRX1V
	Slj/dlIB8QZM05mff+ZJ75xxe+6aPgXSVgx9qk+tc74SM/VRGn1Qe+5fwevOBFDDkJoXu7pXy4W
	3zbZ8ZbPWbQEUVaCwGIK9cvv/2MogpgxWP95dLsY6v2ZrCKGRGZPG1IXe4EvKqtOhLDn1+yQT58
	lqA+ofS0de4XY2SUTM0TUDEfnSvru7Djc8SV3KZfxRiuaJBRhp9Y+00Gaq02C636qXOjvAGdz5c
	2ySIk1yGHctTe3JON9g8L9Nc7eZ4xTuIHDDyj+k/7ShOYFJiexLVPJXZO9OIDmX919f87RLfWve
	S4fGB7kAlCPXhD617bqfLBv1gUjQhfAMEptKSctVlPmbvwBqybfNgBBNieiQXxZVHcQe3pHl8ZX
	1547Ban0RTzP7EEIRoPN1eMwurKqzxODpAoFYulNm47gfJCX5WRVuoMTuO2J7M/KUJNQVNxTj8o
	CLnIZ5PHxhEBo4GCf/EkVnTpe
X-Received: by 2002:a05:6000:2503:b0:4a6:ac28:eb57 with SMTP id ffacd0b85a97d-4e55a8cecd9mr5308383f8f.17.1797161112938;
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 02/10] phy: amlogic: phy-meson-g12a-usb2: add T7 support
Date: Sun, 13 Dec 2026 11:25:01 +0000
Message-ID: <20261213112510.961141-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032514_803027_DAA57361 
X-CRM114-Status: GOOD (  22.20  )
X-Spam-Score: -1.0 (-)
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

USB does not work on the Amlogic T7. The chip has the G12A USB 2 PHY,
but some tuning values differ, and the port also has to be released
from reset and set to host mode in its own control registers. Without
this the port never becomes ready. The T7 values come from the vendor
kernel and are close to the S4 ones.

A warm restart also leaves the PHY stuck: USB works after power-on but
fails after a reboot with "Host took too long to start", until the
power is removed. A short reset pulse does not clear this state. The
PHY must be held in reset for a moment and then released.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/phy-meson-g12a-usb2.c | 95 ++++++++++++++++++++---
 1 file changed, 83 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb2.c b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
index 5fe9d484d349..b20156ebf5a3 100644
--- a/drivers/phy/amlogic/phy-meson-g12a-usb2.c
+++ b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
@@ -13,6 +13,7 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/regmap.h>
@@ -147,10 +148,21 @@
 #define RESET_COMPLETE_TIME					1000
 #define PLL_RESET_COMPLETE_TIME					100
 
+#define U2P_R0							0x0
+	#define U2P_R0_HOST_DEVICE				BIT(0)
+	#define U2P_R0_POWER_ON_RESET				BIT(3)
+	#define U2P_R0_ID_PULLUP				BIT(4)
+	#define U2P_R0_DRV_VBUS					BIT(5)
+#define U2P_R1							0x4
+	#define U2P_R1_PHY_READY				BIT(0)
+
+#define PHY_READY_TIMEOUT_US					1000
+
 enum meson_soc_id {
 	MESON_SOC_G12A  = 0,
 	MESON_SOC_A1,
 	MESON_SOC_S4,
+	MESON_SOC_T7,
 };
 
 struct phy_meson_g12a_usb2_priv {
@@ -158,9 +170,31 @@ struct phy_meson_g12a_usb2_priv {
 	struct regmap		*regmap;
 	struct clk		*clk;
 	struct reset_control	*reset;
+	void __iomem		*port_ctrl;
 	int                     soc_id;
 };
 
+static int phy_meson_t7_usb2_port_init(struct phy_meson_g12a_usb2_priv *priv)
+{
+	u32 val;
+
+	val = readl(priv->port_ctrl + U2P_R0);
+	val |= U2P_R0_POWER_ON_RESET;
+	writel(val, priv->port_ctrl + U2P_R0);
+
+	val |= U2P_R0_HOST_DEVICE | U2P_R0_ID_PULLUP | U2P_R0_DRV_VBUS;
+	writel(val, priv->port_ctrl + U2P_R0);
+
+	usleep_range(10, 20);
+
+	val &= ~U2P_R0_POWER_ON_RESET;
+	writel(val, priv->port_ctrl + U2P_R0);
+
+	return readl_poll_timeout(priv->port_ctrl + U2P_R1, val,
+				  val & U2P_R1_PHY_READY, 10,
+				  PHY_READY_TIMEOUT_US);
+}
+
 static const struct regmap_config phy_meson_g12a_usb2_regmap_conf = {
 	.reg_bits = 8,
 	.val_bits = 32,
@@ -178,7 +212,15 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = reset_control_reset(priv->reset);
+	if (priv->soc_id == MESON_SOC_T7) {
+		ret = reset_control_assert(priv->reset);
+		if (!ret) {
+			fsleep(RESET_COMPLETE_TIME);
+			ret = reset_control_deassert(priv->reset);
+		}
+	} else {
+		ret = reset_control_reset(priv->reset);
+	}
 	if (ret) {
 		clk_disable_unprepare(priv->clk);
 		return ret;
@@ -224,7 +266,8 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 	 * (0xac5f69e5) is the G12A R18 value with MPLL_DCO_CLK_SEL (bit 13)
 	 * set, which is exactly what the A1 path adds here.
 	 */
-	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4)
+	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
+	    priv->soc_id == MESON_SOC_T7)
 		value |= PHY_CTRL_R18_MPLL_DCO_CLK_SEL;
 
 	regmap_write(priv->regmap, PHY_CTRL_R18, value);
@@ -248,14 +291,14 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_ADJ_4_0, 0) |
 		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_VREF_4_0, 0) |
 		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_DBG_1_0, 0);
-	/* S4 uses edge-drive trim 2; other SoCs use 3 */
-	if (priv->soc_id == MESON_SOC_S4)
+	/* S4 and T7 use edge-drive trim 2; other SoCs use 3 */
+	if (priv->soc_id == MESON_SOC_S4 || priv->soc_id == MESON_SOC_T7)
 		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 2);
 	else
 		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 3);
 	regmap_write(priv->regmap, PHY_CTRL_R20, value);
 
-	if (priv->soc_id == MESON_SOC_G12A)
+	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_T7)
 		regmap_write(priv->regmap, PHY_CTRL_R4,
 			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_7_0, 0xf) |
 			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_15_8, 0xf) |
@@ -263,13 +306,15 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 			     PHY_CTRL_R4_TEST_BYPASS_MODE_EN |
 			     FIELD_PREP(PHY_CTRL_R4_I_C2L_BIAS_TRIM_1_0, 0) |
 			     FIELD_PREP(PHY_CTRL_R4_I_C2L_BIAS_TRIM_3_2, 0));
-	else if (priv->soc_id == MESON_SOC_A1 ||
-		 priv->soc_id == MESON_SOC_S4) {
+
+	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
+	    priv->soc_id == MESON_SOC_T7)
 		regmap_write(priv->regmap, PHY_CTRL_R21,
 			     PHY_CTRL_R21_USB2_CAL_ACK_EN |
 			     PHY_CTRL_R21_USB2_TX_STRG_PD |
 			     FIELD_PREP(PHY_CTRL_R21_USB2_OTG_ACA_TRIM_1_0, 2));
 
+	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4) {
 		/* Analog Settings */
 		value = FIELD_PREP(PHY_CTRL_R13_MIN_COUNT_FOR_SYNC_DET, 7);
 		if (priv->soc_id == MESON_SOC_S4) {
@@ -287,23 +332,39 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 	}
 
 	/* Tuning Disconnect Threshold */
-	value = FIELD_PREP(PHY_CTRL_R3_SQUELCH_REF, 0) |
+	value = FIELD_PREP(PHY_CTRL_R3_SQUELCH_REF,
+			   priv->soc_id == MESON_SOC_T7 ? 3 : 0) |
 		FIELD_PREP(PHY_CTRL_R3_DISC_THRESH, 3);
-	/* S4 wants a higher HS disconnect reference than the other SoCs */
-	if (priv->soc_id == MESON_SOC_S4)
+	/* S4 and T7 want a higher HS disconnect reference than the other SoCs */
+	if (priv->soc_id == MESON_SOC_S4 || priv->soc_id == MESON_SOC_T7)
 		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 3);
 	else
 		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 1);
 	regmap_write(priv->regmap, PHY_CTRL_R3, value);
 
-	if (priv->soc_id == MESON_SOC_G12A) {
+	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_T7) {
 		/* Analog Settings */
-		regmap_write(priv->regmap, PHY_CTRL_R14, 0);
+		if (priv->soc_id == MESON_SOC_T7)
+			regmap_update_bits(priv->regmap, PHY_CTRL_R14,
+					   PHY_CTRL_R14_DISCONNECT_THRESHOLD_S4,
+					   FIELD_PREP(PHY_CTRL_R14_DISCONNECT_THRESHOLD_S4,
+						      2));
+		else
+			regmap_write(priv->regmap, PHY_CTRL_R14, 0);
 		regmap_write(priv->regmap, PHY_CTRL_R13,
 			     PHY_CTRL_R13_UPDATE_PMA_SIGNALS |
 			     FIELD_PREP(PHY_CTRL_R13_MIN_COUNT_FOR_SYNC_DET, 7));
 	}
 
+	if (priv->soc_id == MESON_SOC_T7) {
+		ret = phy_meson_t7_usb2_port_init(priv);
+		if (ret) {
+			dev_err(priv->dev, "PHY not ready\n");
+			clk_disable_unprepare(priv->clk);
+			return ret;
+		}
+	}
+
 	return 0;
 }
 
@@ -348,6 +409,12 @@ static int phy_meson_g12a_usb2_probe(struct platform_device *pdev)
 
 	priv->soc_id = (uintptr_t)of_device_get_match_data(&pdev->dev);
 
+	if (priv->soc_id == MESON_SOC_T7) {
+		priv->port_ctrl = devm_platform_ioremap_resource(pdev, 1);
+		if (IS_ERR(priv->port_ctrl))
+			return PTR_ERR(priv->port_ctrl);
+	}
+
 	priv->regmap = devm_regmap_init_mmio(dev, base,
 					     &phy_meson_g12a_usb2_regmap_conf);
 	if (IS_ERR(priv->regmap))
@@ -391,6 +458,10 @@ static const struct of_device_id phy_meson_g12a_usb2_of_match[] = {
 		.compatible = "amlogic,s4-usb2-phy",
 		.data = (void *)MESON_SOC_S4,
 	},
+	{
+		.compatible = "amlogic,t7-usb2-phy",
+		.data = (void *)MESON_SOC_T7,
+	},
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, phy_meson_g12a_usb2_of_match);
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
