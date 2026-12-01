Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4226C606A681
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XISMRpX1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=BbX0Lj1x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vHHGIvJB2Tw8CRq3jhBXO7u6dUPUWujxS4ZXwAJV9O8=; b=XISMRpX1wQOGsxAIrC8lqVmRlF
	PUaScOQy8NyMRkqxL1ZK2JihR63ugy9jVS9XPuiiOr1hbdMIq3YDyVU5ItkOppTYrakceBSMBKLrG
	w5kxysMq0WmSUBJXqVDPjf/1M4PNZSB9xB3kX54fcnnXhVwygXSYu2oEFahMx9DpI7wUYa9Mo3miQ
	ki1uPc2vv1cHnT1q2k+9BLMbCIdN+Ed/SRF7bqzab4hSHD20/n27MuGmS+Fh2po+WY0XBvayBy60a
	rUSV0XtkEuY+Gwz4mseQiuQMwtFk+fPh+X9hlVUOzO4HCQVbsndqWiSxCRdXqVMfcxrYyVwplWIQz
	euHhajjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBbe-000000066wP-3d0Z;
	Tue, 01 Dec 2026 00:20:26 +0000
Received: from mout-p-202.mailbox.org ([80.241.56.172])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBbb-000000066vG-1IWC
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 00:20:25 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jdhNv3mpZzMlF5;
	Tue, 01 Dec 2026 01:20:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796084415;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0gPpT/EAZOiBDWIb+BqVonCX9cER9ebV8Yam2a1TuOI=;
	b=BbX0Lj1xD5F/gXW3OOqzR5YqBNFhw8Ow+SEGarLI5nNISnfKLflM3TeNJNeQ7OLka6Sffy
	2pHagklVWfgyOYjXXM3qrtsDzLOl1pAplaui01I1iYaxP7pw2fvoH1t1LvY25hw2EBqr9i
	JlcGLcfmlA17iAWidHel6R3/qizEbke73azp6mteWh/c2FzQp0mnLR59+T6P5oEITKfPSM
	o8gLuX4FX7YLaCsfFM88Q+JfJbdNaMIOIyBBCzFKayY0RL2ebcKnm1eaSSUFoZhQphvU4O
	odjGiAiVReP/BszRkfI7ja8jUc7cSdUHDK3TDFNvdKD/fPzQlonPBaS9ybgt7g==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-phy@lists.infradead.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Hai Pham <hai.pham.ud@renesas.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Phong Hoang <phong.hoang.wz@renesas.com>,
	Rob Herring <robh@kernel.org>,
	Tam Nguyen <tam.nguyen.xa@renesas.com>,
	Thanh Quan <thanh.quan.xn@renesas.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Vinh Nguyen <vinh.nguyen.xz@renesas.com>,
	Vinod Koul <vkoul@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v3 1/3] dt-bindings: phy: Document Renesas Multi-Protocol PHY driver for R-Car X5H
Date: Tue,  1 Dec 2026 01:19:31 +0100
Message-ID: <20261201002008.413380-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 3037475ae2e17246072
X-MBO-RS-META: z3chtb6ijb8frm6igjdpqmgzzuy5h3hj
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_162023_654554_DA592764 
X-CRM114-Status: GOOD (  15.85  )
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

Document Renesas Multi-Protocol PHY present in R-Car X5H (R8A78000) SoC.
This is a multiplexing PHY block with inputs from five IPs, and outputs
to four separate IO blocks. The five inputs are two PCIe4, two USB 3.2,
and ethernet PCS, each connected into the PHY with up to 4 times 2 lanes.
The inputs can be multiplexed to the four IO blocks as needed.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Hai Pham <hai.pham.ud@renesas.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Phong Hoang <phong.hoang.wz@renesas.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Tam Nguyen <tam.nguyen.xa@renesas.com>
Cc: Thanh Quan <thanh.quan.xn@renesas.com>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: Vinh Nguyen <vinh.nguyen.xz@renesas.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: linux-renesas-soc@vger.kernel.org
---
V2: - Clarify clocks, power-domains, resets, which part of the PHY they control
    - Drop no longer necessary renesas,num-lanes, the lane count for the PHY
      purposes could be inferred from the PHY mode
    - Increase #phy-cells to 2, to discern lanes in ethernet mode
V3: - Reorder phy-cells below reg
    - Add description: to phy-cells
    - Switch renesas,phy-type to uint32-matrix, document and constraint its fields
    - Expand renesas,external-ref-clock description and add constraints
    - Expand renesas,output-repeat-ref-clock description and add constraints
---
 .../bindings/phy/renesas,rcar-gen5-mpphy.yaml | 151 ++++++++++++++++++
 1 file changed, 151 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml

diff --git a/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml
new file mode 100644
index 0000000000000..7aa8fe18e151c
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml
@@ -0,0 +1,151 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/renesas,rcar-gen5-mpphy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Renesas R-Car Generation 5 Multi-Protocol PHY
+
+maintainers:
+  - Marek Vasut <marek.vasut+renesas@mailbox.org>
+  - Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
+
+properties:
+  compatible:
+    items:
+      - const: renesas,r8a78000-mpphy   # R-Car X5H MPPHY
+      - const: renesas,rcar-gen5-mpphy  # R-Car Gen5 MPPHY
+
+  reg:
+    maxItems: 1
+
+  '#phy-cells':
+    const: 2
+    description:
+      The first cell is the PHY ID within the MP-PHY, the second cell is the lane
+      within the PHY (applicable only to Ethernet).
+
+  clocks:
+    items:
+      - description: PHY0 module STOP clock gating
+      - description: PHY1 module STOP clock gating
+      - description: PHY2 module STOP clock gating
+      - description: PHY3 module STOP clock gating
+      - description: MPPHY common part module STOP clock gating
+
+  clock-names:
+    items:
+      - const: mpphy01
+      - const: mpphy11
+      - const: mpphy21
+      - const: mpphy31
+      - const: mpphy02
+
+  power-domains:
+    items:
+      - description: PD_MPP0 power domain
+      - description: PD_MPP1 power domain
+      - description: PD_MPP2 power domain
+      - description: PD_MPP3 power domain
+
+  power-domain-names:
+    items:
+      - const: mpp0
+      - const: mpp1
+      - const: mpp2
+      - const: mpp3
+
+  resets:
+    items:
+      - description: PHY0 phy0_phy_reset, and if Ethernet mode also XPCS 0-1 reset
+      - description: PHY1 phy1_phy_reset, and if Ethernet mode also XPCS 2-3 reset
+      - description: PHY2 phy2_phy_reset, and if Ethernet mode also XPCS 4-5 reset
+      - description: PHY3 phy3_phy_reset, and if Ethernet mode also XPCS 6-7 reset
+      - description: MPPHY common part module reset
+
+  reset-names:
+    items:
+      - const: mpphy01
+      - const: mpphy11
+      - const: mpphy21
+      - const: mpphy31
+      - const: mpphy02
+
+  renesas,phy-type:
+    description: PHY multiplexing configuration for each PHY within the MP-PHY.
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    minItems: 4
+    maxItems: 4
+    items:
+      items:
+        - description: PHY mode (PCIe, USB, Ethernet)
+          enum: [2, 4, 7]
+        - description: PHY mode index (PCIe 0 or 1, USB 0 or 1, Ethernet 0..3)
+          minimum: 0
+          maximum: 3
+
+  renesas,external-ref-clock:
+    description: |
+      PHY external reference clock select for each PHY within the MP-PHY.
+      In case PHYn clock input is supplied from external pad, set position
+      n to 1. In case PHYn clock input is supplied from repeated PHY(n+1)
+      clock inside the MP-PHY, set position n to 0.
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    minItems: 4
+    maxItems: 4
+    items:
+      enum: [0, 1]
+
+  renesas,output-repeat-ref-clock:
+    description: |
+      PHY repeat reference clock select for each PHY within the MP-PHY.
+      In case PHYn clock input is tied to ground, and PHYn clock should
+      be supplied from repeated PHY(n+1) clock inside the MP-PHY, then
+      set position (n+1) to 1 make PHY(n+1) repeat clock toward PHYn
+      inside the MP-PHY.
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    minItems: 4
+    maxItems: 4
+    items:
+      enum: [0, 1]
+
+required:
+  - compatible
+  - reg
+  - '#phy-cells'
+  - clocks
+  - clock-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - reset-names
+  - renesas,phy-type
+  - renesas,external-ref-clock
+  - renesas,output-repeat-ref-clock
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/phy/phy.h>
+
+    phy@c9a00000 {
+        compatible = "renesas,r8a78000-mpphy", "renesas,rcar-gen5-mpphy";
+        reg = <0xc9a00000 0x100000>;
+        #phy-cells = <2>;
+
+        clocks = <&scmi_clk 340>, <&scmi_clk 341>, <&scmi_clk 342>,
+                 <&scmi_clk 343>, <&scmi_clk 344>;
+        clock-names = "mpphy01", "mpphy11", "mpphy21", "mpphy31", "mpphy02";
+        power-domains = <&scmi_devpd 17>, <&scmi_devpd 18>,
+                        <&scmi_devpd 19>, <&scmi_devpd 20>;
+        power-domain-names = "mpp0", "mpp1", "mpp2", "mpp3";
+        resets = <&scmi_reset 340>, <&scmi_reset 341>, <&scmi_reset 342>,
+                 <&scmi_reset 343>, <&scmi_reset 344>;
+        reset-names = "mpphy01", "mpphy11", "mpphy21", "mpphy31", "mpphy02";
+
+        renesas,phy-type = <PHY_TYPE_PCIE 0>, <PHY_TYPE_PCIE 0>,
+                           <PHY_TYPE_XPCS 2>, <PHY_TYPE_USB3 1>;
+        renesas,external-ref-clock = <1 1 1 1>;
+        renesas,output-repeat-ref-clock = <0 0 0 0>;
+    };
-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
