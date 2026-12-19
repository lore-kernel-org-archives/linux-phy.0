Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6C9606A687
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 19:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cbGf2CpQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ByMDCi75
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qtf/6/Vh0Oe5KGvOdfb6Q1aFJ5JPwsGu1Lzq1m00VnA=; b=cbGf2CpQKky+m0MQvMzEeye7kK
	srIKdIM8sNYQeITfGgP1aMtuXmZrzsyqctieZm9S11XcVeOXvXQTPjAyQOXVrQv5Oe96sWjrDiB+I
	n5ssFSNjN5gw16D/JSlfVQoAjHQS546HZH6E1bhQledAaOeUzUOa8hDQOKwBTihbrt8bUqCOkTsKv
	0CW+xGLmPd1V3mfzRHDZE9IG+IsyHlhFyVAXy4VfBqk/kE0/V/ENtXE4cMTsCpcH/xzawNR+ejNj3
	8qmAk1UcBj+nsrHCHN+9ib5xXkAVVDcAsqqAPY9e8GU2nO+IR9YqzSSnGqnLYo/bf2wIBpYbp8mZR
	Rr3pXByg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezyl-00000005Gks-2gCZ;
	Sat, 19 Dec 2026 19:20:27 +0000
Received: from mout-p-103.mailbox.org ([2001:67c:2050:0:465::103])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezyi-00000005Gjs-3vQu
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 19:20:26 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jsDr36JFQzKp0c;
	Sat, 19 Dec 2026 20:20:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797708019;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MoGrSTui+pKbH3Vfk11c1RLT1x/SZneV/tYHbsSn7cI=;
	b=ByMDCi75pvERwYZvTi8O3iatQLPeanfCMKJ9oe7UztXUOwdob7BMHsPtFr0cC5zJfu3yv0
	DdxbdZ0VBxvib8l3NkzJK92GgeKybSV7RiFb6/i4IJoj2fRVC9/Ld4+PsWkytp6rzExlv6
	gD3nJmbBo88DTVBxRvMz22RUFZSVWRLMJ5F6S9fetrkJpnPIyxrzEaZRcS+f5G5sBmMez9
	iqJ1E8zHpk2U8jsSnZENjlnjFTuZKktto4Vl0PzNtIRSBj4+OhBEc7yswpcOIy9FhFi609
	ExngtAitR0lra3jE+z5OdKvHhNUYYhnP2Ojib4xzIF1E8XSc6g6QWk6pWMSdzA==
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
Subject: [PATCH v6 1/3] dt-bindings: phy: Document Renesas Multi-Protocol PHY driver for R-Car X5H
Date: Sat, 19 Dec 2026 20:19:26 +0100
Message-ID: <20261219192003.84129-2-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
References: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 39605462303885c0ac7
X-MBO-RS-META: 36geyxcb7etnfeaxusksw87rth565nq7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_112025_284895_17A26912 
X-CRM114-Status: GOOD (  16.78  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document Renesas Multi-Protocol PHY present in R-Car X5H (R8A78000) SoC.
This is a multiplexing PHY block with inputs from five IPs, and outputs
to four separate IO blocks. The five inputs are two PCIe4, two USB 3.2,
and Ethernet PCS, each connected into the PHY with up to 4 times 2 lanes.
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
V4: - Rename and reorder power domains and resets
    - Describe two clock, the module stop is now handled via power domains
    - Update example to match hardware
V5: - Write Ethernet in caps in commit message
    - Replace USB with USB3
V6: No change
---
 .../bindings/phy/renesas,rcar-gen5-mpphy.yaml | 150 ++++++++++++++++++
 1 file changed, 150 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml

diff --git a/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml
new file mode 100644
index 0000000000000..ad4a930b98420
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml
@@ -0,0 +1,150 @@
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
+      - description: Bus clock
+      - description: USB suspend clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: usbssp
+
+  power-domains:
+    items:
+      - description: MPPHY common part power domain
+      - description: PHY0 power domain
+      - description: PHY1 power domain
+      - description: PHY2 power domain
+      - description: PHY3 power domain
+
+  power-domain-names:
+    items:
+      - const: core
+      - const: mpphy0
+      - const: mpphy1
+      - const: mpphy2
+      - const: mpphy3
+
+  resets:
+    items:
+      - description: MPPHY common part module reset
+      - description: PHY0 reset, and if Ethernet mode also XPCS 0-1 reset
+      - description: PHY1 reset, and if Ethernet mode also XPCS 2-3 reset
+      - description: PHY2 reset, and if Ethernet mode also XPCS 4-5 reset
+      - description: PHY3 reset, and if Ethernet mode also XPCS 6-7 reset
+
+  reset-names:
+    items:
+      - const: core
+      - const: mpphy0
+      - const: mpphy1
+      - const: mpphy2
+      - const: mpphy3
+
+  renesas,phy-type:
+    description: PHY multiplexing configuration for each PHY within the MP-PHY.
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    minItems: 4
+    maxItems: 4
+    items:
+      items:
+        - description: PHY mode (PCIe, USB3, Ethernet)
+          enum: [2, 4, 7]
+        - description: PHY mode index (PCIe 0 or 1, USB3 0 or 1, Ethernet 0..3)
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
+    #include <dt-bindings/clock/renesas,r8a78000-cpg.h>
+    #include <dt-bindings/power/renesas,r8a78000-mdlc.h>
+    #include <dt-bindings/phy/phy.h>
+
+    phy@c9a00000 {
+        compatible = "renesas,r8a78000-mpphy", "renesas,rcar-gen5-mpphy";
+        reg = <0xc9a00000 0x100000>;
+        #phy-cells = <2>;
+
+        clocks = <&cpg R8A78000_CPG_S0D8_HSCN_PCI4>,
+                 <&cpg R8A78000_CPG_USBSSPCLK_HSCN_PCI4>;
+        clock-names = "bus", "usbssp";
+        power-domains = <&mdlc_hscn R8A78000_MDLC_PD_APL 0x68>,
+                        <&mdlc_hscn 3 0x64>, <&mdlc_hscn 4 0x65>,
+                        <&mdlc_hscn 5 0x66>, <&mdlc_hscn 6 0x67>;
+        power-domain-names = "core", "mpphy0", "mpphy1", "mpphy2", "mpphy3";
+        resets = <&mdlc_hscn 0x68>, <&mdlc_hscn 0x64>, <&mdlc_hscn 0x65>,
+                 <&mdlc_hscn 0x66>, <&mdlc_hscn 0x67>;
+        reset-names = "core", "mpphy0", "mpphy1", "mpphy2", "mpphy3";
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
