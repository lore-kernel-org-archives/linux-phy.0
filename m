Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E7960A2639
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fEMmt3Zn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I4kMO8SQ6OUoE+7S2hWVNTu4D2g/DxXv+EpwjTY9L/M=; b=fEMmt3Zntve/h31HGtsx8KON03
	7FtU3dKqTwQbjAwQVz6Q/swAlxWCxjjPHWFZtFJLUXnML+3M+FkTtIdxUEhaP1KzC7sWU3nQTF5bG
	Y4h4LvRk3ZRgrC4et5RfoCwUgRl/b7eP49vuL2x/oYcmUITq2fm0+FTpgdz+keZZmjKE+HJfPTl/T
	NsTMeQ6q3/YL8dVVZXSOimMBniJjUvo6HCq7+Vo3bwNMACvnDGiqVJMGSngzVSyXGrUfZkJo9JvZT
	4s8ODEV8cUQoviPkH/NgZLIUtyWXrjP1ostRPC83z1y0Za4JurlT5VWlLhxB52oLJsbUw6FmJZh8q
	3Aa7nQxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRi-00000004VfW-3dEi;
	Sun, 13 Dec 2026 10:04:46 +0000
Received: from mail-wm1-f51.google.com ([209.85.128.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRU-00000004VEQ-1v0j
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:34 +0000
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354335e9.0
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156271; x=1797761071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
        b=eku/cFWjhoynWnSPaPnBLIE6Bvq06vWhqf1lKiLGQV3AWHQfg6MnftKPSBPVXuSOGV
         bQcvcA4UGPUEgyW5ZIisp4tBpd+sLm+CwbBU3F/q0n70YjVxzI5W6hvNGz0a1/SH9STX
         Y9HipZlct/QKCtKV/8cBMMqRfT2AiN+3jc2D2KBtfLqxQ8vqL6v/w/IpgmM1MIxdOJqY
         gYhgLiRD3RZrd5lVkyZsryqCuRJtRZ3rqhdrQijOpPUcHtLq9Ipq/14i99XEgrvqGTSc
         b8ZZBB0UQKW2WqvK+oixwql6r/Li0vW1C5jnOytSehEJM0kOGHzZhbqmTkEXeyDYVUB2
         Ovgw==
X-Forwarded-Encrypted: i=1; AL+hErGX/6VeXcFXXHVJiG3Z3oDyec8vaF661b6BiU52xRCEvnVJTNe5LoonBAw9duSSYeNX1JKnQH71yQQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z/0k+rtv5L5kNYcu+hJJ+Q8FbQNdYqS5GNk6Hl9krcQ2l2h9lmq
	S7T6ryQgK8ZC0S1ZYx3UMc0ZkOTFwvhwDJRw+u/gBz4Ts897gHdeXj7p
X-Gm-Gg: AZFdTZdIg+1xic55tGMWmV/8A68kWmEuLBAmMP33EN3qsBvwCFeMATcu58vhtoUw07I
	g6LRbXDQ4sceaBBGdjUR/0hCA25yyIUCeChL/yxYs/NCOxe582PlZvLCC6fCWHjbTi1VZImmb3N
	SFLWapNwIhPorJvzNW0bAxKZwwEOrVvrOwIMijtfUEAb3suVgJjotVnqag9Imm5z3+tFUdgfDgq
	dkcJ0zVa7MNYgRlS40BxPZwSm5BH6NEt9Gx8m45/3MlTBi8O7x9urRYF1Dk52XNfOUCZvGcphGg
	tXxmULcK9Ei8j8H5NFaNrJQTqFXEna1RcGHR2PZgRSx1xPiI2X5zDn5MQ/ri7XTb513NMXrLXAY
	uzXmLH4yYghuRgc/wR2jErFtXlBH6ezDrKACfXnBcSXiuxDhhVxPAFpOWsJRLTlhcMCyj4H26Tj
	3bTYI8yGVhjJf2b0C7LwACN6Kuyx8uO5hEmxI5ZdtHWBMhzq+sctFabnDt5VpNFaPh67MFj33KE
	KIC25ts/QGU2riGO7vgSZGW502lecLXc+NmpHhcZ6EXSfdRVyDioWBC19Tyo3kxw27OXZriNBHR
	SRIZBVTF0DBmanDv1Z64z2nZtuvlu4+SPS3bZg4rO1SkCrMw4lHkhYJOT5C7J7TUjJw/wvlN2NA
	6z1YYqBhy25HkVyNIeYRySPZF
X-Received: by 2002:a05:600c:8b85:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bc34d1a582mr61042955e9.9.1797156270714;
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
Date: Sun, 13 Dec 2026 10:04:04 +0000
Message-ID: <20261213100421.907799-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020432_638767_FF42B5EB 
X-CRM114-Status: GOOD (  12.58  )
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

The analog transmitter of the T7 HDMI output has no binding. Its
registers are in the analog control block, next to the HDMI PLL, which
has its own clock driver. Without a node of its own, the display driver
has to map that block and write registers that the clock driver also
owns.

Describe the PHY as a separate device.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml

diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
new file mode 100644
index 000000000000..8fe27b1b31d9
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
@@ -0,0 +1,39 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,t7-hdmi-tx-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 HDMI TX PHY
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The analog transmitter of the T7 HDMI output. Its registers are in the
+  analog control block, next to the HDMI PLL.
+
+properties:
+  compatible:
+    const: amlogic,t7-hdmi-tx-phy
+
+  reg:
+    maxItems: 1
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@fe008200 {
+        compatible = "amlogic,t7-hdmi-tx-phy";
+        reg = <0xfe008200 0x18>;
+        #phy-cells = <0>;
+    };
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
