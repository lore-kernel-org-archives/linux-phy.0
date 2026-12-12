Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BF960A2606
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TtcQrDD9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9SbPiCvAdUhJnJSJkltBSSbsvttHw/nX19qQ2POSEjI=; b=TtcQrDD9JcUNVjheMOzhI2qx/X
	Ed6QhqNz+tPj02hpO0vq73HKAA9RO2ZGlW+riO+R/oI87QnTC8+JQBJF/Adk4q5cMTajmleLcR/zx
	NrJXhn5LokJwAv+uo7B1oXuACI+fD0djeWZBgIgbuKbpggnbCivCqWNxUjgHz11oBxRrYBWnkdRaD
	SuU1bjJHTQqEfGH2C7oFIqCS7I9FsgulM52J+RBUA2OR1h3KsIoITFGzi3ALJaBW2ryUONZHteTw6
	rpdnyceHyYC/vLxpH0Ls4Jg5/N+2IO+bpM6wKV+eOL7Zn9HtZNSq0y4hN+4r7m87FnEBbpEB/oeXt
	7dnQw2Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNo-00000002qLr-01jM;
	Sat, 12 Dec 2026 10:31:16 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNb-00000002q6w-0Qxa
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:04 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso12710975e9.2
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 02:31:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071461; x=1797676261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FpAlRBMRDKSRi0uz7D/mc6epSaVKTXJzb+zYJVd1eiQ=;
        b=Ob9cRDUL4Pst4Lv2sCBlddr+otAvcZqUl0KRaP4CyH//OO5UlR94nARK7lfvZ94IBU
         MltJ9fvXZ8Ae+xq8KZzgThkn+uEJ394SrH5ASyGenm818UYe5g09xpTwzgTzOeVKvaDC
         5+c8ST2wzLV3SxjHjUkiYYx68ofrX16SxwWDuUWlhbzK/wxYgbbWWSZy7PPOpU9LRKHG
         /gemG5cr461sf1WOOt+o7OZHLTLw9ZK1MEJ8m1py0Ul12ExpFu7kDkCazrhAkUKJI0Mr
         h3cedWiQOjgfMIMBhQ7mA6xiUKs7IZI8r85TTchvOY1MduBPRP2YW8pHj76Q5oyc+F5v
         //DQ==
X-Forwarded-Encrypted: i=1; AL+hErF5nQcgfWDEr3oLJ7f3n8Q/fnfLm6mpbbdBr+cLTYu33vuO2Zb+BtQVKCI84tVtdIE2VXC3WASxRgU=@lists.infradead.org
X-Gm-Message-State: APuU4Z8zylkthEmBfSncT6YIKjR6lVsNOCxyxic2ckmzNe814UCb6Cir
	1ZCixSTw2EHsB9Ape33uMVBj9CwgsNalKRXNcch3xOk3oBZowxNpkXmd
X-Gm-Gg: AZFdTZcFUZQkzK7VLPoqxS7428axfvcQZ9OslXsOcKarKheUpBr8ZKVYN/Hefc86LCI
	1TEpGpsI/wRnBS27sd26AB09klgyEy38kBHBAWiACLFyemwCNsSPC7SMujhxNwwYWL81qHojJTC
	ripDHYzdWni/cCboU3G/IYyom3MZ8tH6aAZn+5Ye/imoFlpvognAGqeMqsPMH+cuY34zRiztbM8
	AU4U3iKLuWtmy8u6fcfLjNLpWYdw1kPwH+IWTmuQpD9w02OuAekkCizyA3iViNYPBqtMVrhSnng
	Wp/19eRPvKH31WDJNbCL+tZHNT8jhnQfWwa5Z73K2tRgKhPJsUGc8T8uQpc5B8D2oBZobd9DilB
	v797AoLxEUxfAqTMQkXQKazl401o0K5Nad76GKs5aMVR1BzFrsrYsSFC8jhJ6wAoM8dDRcewOGj
	3fbUKr8uPr9s1Zhj0suqtL50Xq5PM+ST/9hcKdelLo0GDRatnNB50G8hv9HwqFediyy4xScILg3
	zEWCb6/aGAvptRq8cPDhM4IwyBWFEI94wbBqion02OLphJhgathMB4cF31iynT7EAKLesuxacCc
	139e7HMnA52UM3ThoJPooEapKGlZEQ4JfPAvbQ3qRxgycQI03vplEy5saXCQ2YmtgeoXwrSycGj
	E5LeKZMDsy58sKRfh2Fosy5fk
X-Received: by 2002:a05:600c:1d0f:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc34d69683mr20398195e9.34.1797071461418;
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sat, 12 Dec 2026 10:30:49 +0000
Message-ID: <20261212103055.170862-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023103_284619_D9CDB67F 
X-CRM114-Status: GOOD (  11.86  )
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

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..a84e1218d1c7
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/amlogic,t7-usb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 USB controller
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description:
+  Dual-role USB controller. In the host role it is an xHCI.
+
+allOf:
+  - $ref: usb-drd.yaml#
+  - $ref: usb-xhci.yaml#
+
+properties:
+  compatible:
+    const: amlogic,t7-usb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  resets:
+    items:
+      - description: USB block reset, shared by both controllers
+      - description: controller reset
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - power-domains
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    usb@fde00000 {
+        compatible = "amlogic,t7-usb";
+        reg = <0xfde00000 0x8000>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
