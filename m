Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6910C606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 05:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jGDrh4KO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=HsAdg0TV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RJhlix39cS/XOeoIdVLCSpHDNiF8YCpIPAQpnz7RBX0=; b=jGDrh4KO0K88Ab3e6ePZO4QdXD
	0CUsLehXO+pefZr+szADwnCOTOELGE09NDWKJv3iUkosLqB8JXwI/ojqhSKIUN2U6p3dkFPpqOvSo
	X5rivFVbYk8a7j/jei8kchE0G/frwXrRxZLs4QdzSD4/pUo9CeZSb6mHvaLPw5EsvD3UoDRKuTk4a
	Uu3mfk+fi/NGwfLQidSAO0ebDqagMOh7wLNunh7Qk6yWSKb3XgS2V600F3wMk9hU/iQn0riWyjQYT
	ZCiPR0dGBUUN7rkKwghR8x522zmfsn6Ip0ty5W8OA8lLqPcu9SZv/zM+FVQfHvRDPInGsw4TrC1CS
	navXJotg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXu4b-00000003Jrc-05iK;
	Mon, 30 Nov 2026 05:37:09 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXu3h-00000003JK7-42RS;
	Mon, 30 Nov 2026 05:36:20 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 4A2CD4B6BF;
	Mon, 30 Nov 2026 16:36:06 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016966;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nW30UFUdhZHizMWjbBBOuA49qDGzNCFIVnat5N9hghc=;
	b=HsAdg0TVIERIAGtKoT8WQYGZ2pgaVuTEUQb0sgw8r2lyd/cf/sVN0FmWIsvEOaCDdKEI8r
	Dxd7E2bzFXS4jC4p4wLo2r8EQ1ppRGUNvOQk1EnUpjgH7NNA1zdKIVPCh/XLA52l285DgS
	/sIKEJThruhy3c9d4uJerzo5a0ERBZ1xt65/g9sU9u+JzbDcTMxyuHX6h3PulHdEHESN3w
	QjF6mCSddN799f7awywGbIbxsVUN01yt5ri/6wK09X7i7xykOoj/IR/u5A/JoVHIDNuju3
	y8CenBy3bMYw6iQXXt4m2GwzEvR2bvMEVRfru3ChDR8y5WxSaLtIEnyHnJGNkw==
X-GPT-Reason: This email is classified as legitimate. The mailbox
	alastair@d-silva.org matches the From domain alastair@d-silva.org,
	and the content describes a specific technical patch for a hardware
	controller (USB 3.0 on Radxa Cubie A7Z). There are no phishing
	indicators, no urgency/scare tactics, and the subject line aligns
	perfectly with the technical body of the message.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 14/14] arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 3.0
Date: Mon, 30 Nov 2026 16:34:09 +1100
Message-ID: <20261130053428.253765-15-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130053428.253765-1-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_213614_649394_D53160BC 
X-CRM114-Status: GOOD (  11.92  )
X-Spam-Score: -2.1 (--)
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

Enable the DWC3 controller, USB2 PHY, combophy0 orientation switch, and
ET7304Y Type-C controller on the Radxa Cubie A7Z. Add the PL2-controlled
5V Type-C VBUS regulator and wire combophy0 to CLDO5.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 85 +++++++++++++++++++
 1 file changed, 85 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 049e6b67c23a..cbe231de2423 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -5,7 +5,9 @@
 #include "sun60i-a733.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/usb/pd.h>
 
 / {
 	model = "Radxa Cubie A7Z";
@@ -60,6 +62,16 @@ reg_ps: regulator-ps-output {
 		vin-supply = <&reg_vcc5v0>;
 	};
 
+	reg_vbus_typec: regulator-vbus-typec {
+		compatible = "regulator-fixed";
+		regulator-name = "vbus-typec";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpios = <&r_pio 0 2 GPIO_ACTIVE_HIGH>; /* PL2 */
+		enable-active-high;
+		vin-supply = <&reg_vcc5v0>;
+	};
+
 	/* Board wide 5 V supply from the USB-C connector. */
 	reg_vcc5v0: regulator-vcc5v0 {
 		compatible = "regulator-fixed";
@@ -70,6 +82,18 @@ reg_vcc5v0: regulator-vcc5v0 {
 	};
 };
 
+&combophy0 {
+	phy-supply = <&reg_cldo5>;
+	orientation-switch;
+	status = "okay";
+
+	port {
+		combophy0_typec_ss: endpoint {
+			remote-endpoint = <&typec_con_ss>;
+		};
+	};
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
@@ -102,6 +126,19 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&dwc3 {
+	dr_mode = "otg";
+	usb-role-switch;
+	role-switch-default-mode = "host";
+	status = "okay";
+
+	port {
+		dwc3_typec_hs: endpoint {
+			remote-endpoint = <&typec_con_hs>;
+		};
+	};
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -328,6 +365,50 @@ reg_swout2: swout2 {
 	};
 };
 
+&r_i2c1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&r_i2c1_pl_pins>;
+	status = "okay";
+
+	typec-portc@4e {
+		compatible = "etekmicro,et7304", "richtek,rt1715";
+		reg = <0x4e>;
+		interrupt-parent = <&r_pio>;
+		interrupts = <0 3 IRQ_TYPE_LEVEL_LOW>; /* PL3 */
+		vbus-supply = <&reg_vbus_typec>;
+
+		connector {
+			compatible = "usb-c-connector";
+			label = "USB-C";
+			data-role = "dual";
+			power-role = "source";
+			source-pdos = <PDO_FIXED(5000, 1500,
+						 PDO_FIXED_USB_COMM | PDO_FIXED_DATA_SWAP)>;
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					typec_con_hs: endpoint {
+						remote-endpoint = <&dwc3_typec_hs>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					typec_con_ss: endpoint {
+						remote-endpoint = <&combophy0_typec_ss>;
+					};
+				};
+			};
+		};
+	};
+};
+
 &r_pio {
 	/*
 	 * PL powers the PMIC bus itself, so firmware must keep ALDO1 enabled:
@@ -342,6 +423,10 @@ &rtc {
 	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
 };
 
+&u2phy {
+	status = "okay";
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
