Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D27606A31D
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ftrUiWqr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kIOxHfkOJo4/L9SDJ3urxX/MMXSTQczgasKZkJXTosA=; b=ftrUiWqrItzrwlY0uWV5ykOVLu
	p95he4lX5zn3l03OylPbkdbU6V6C8jZH8fU0txS7fAnoM4Ys0JV7kABFbjzLe0Z4vgMs0wrA4UJ4r
	r4WFPlGZ6ojhrgtDL27aCQJKIT2oPyf4+wCidi9np91jI14Q/EPKRcuBQc9TZQwW6mBKrcYka5mml
	fv5DmoWYJpqqDB2cbZ2WLEyZP/h3Z2y7uyRl8o/GGpXvd1N8JtmnaKyjE3XpyRKMH3HbxEEGMB7Kv
	AlExcoVqhSufQKB+FNwRd//2KwQCslpcnzK1enRX7tmeqbb/I6WaIgRz31gmwwi3M556dsgauumm7
	Y6C+QG+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchi8-00000004hFl-0Q3w;
	Sun, 13 Dec 2026 11:25:48 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhf-00000004gY3-0mvI
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:22 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1635084f8f.0
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 03:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161117; x=1797765917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=Va79VMrgLsNdFSl7YfI6DICPfIQnYvJlRoHgjh5WPgu1jIYg3HMCDxNpL0cuR7/M8L
         45sCpvnjGcMIcju0vqpQZctDbOVtyJri6rwDt/INq9/qbPWPt/Ddro5LpNwNqfFOPhtA
         5ZXCrIGD4soJcQSYQbOxmM+Wgtta3hVegcv5zhFZYkQC2NHgVrMR1VGCopI8F0Yfxz62
         VLUpZm4x4RnKRjmuJSFPmS+HevFwjnmBW0xtuP91UR99gAvzl9gnDfk4TmCJxBzsRrpu
         Fx4ZpfpRlRQRvZqs9Z9w2mWvjafnxerdfdry+wPbmgYVko/lTvogKrZTJaOkE8uXG3hE
         rgow==
X-Forwarded-Encrypted: i=1; AL+hErFLASJnFdmlh4XuzQGj3TeQPCvxWuIly+ckyUPwykKzNCrFWMCr7hdumrr+kUCaisCZR3pDr4PKI+g=@lists.infradead.org
X-Gm-Message-State: AB4q+uGW+MlB7OxWEBkfidNJDBDsnO1AJSgLwaoCm34OebdZUHcmvd0A
	cAoJ8qUq8Ai6d21TdvmjZ1Do5P/I1BOYDQjJ+bvHPWf16EYBjfqKz9en
X-Gm-Gg: AZFdTZeNLsp5krC0rk9lX+vieDON3hhw9YVc4z57vdtpWMg82PjEQNugFBt8ZagTW0i
	CdU8Urvzr+vqLuhVhLOnUFf67THKjiOPd4/3qhZ0sizAFhgpBPsns1syKVmXyC/cUM2TNPhJ0H7
	ETEfpWJNhgIwydktAmCJ6KvRL7PyE3WcBtsuvX3Hrc1brsRtskwmGMCeU2pdY9ve0t2G3JPelUH
	Sd3IdF6WYCNfVXaoQQGZS+nfA5kH9aVPmhP2HXtpaA6OP7XLXphe1MB63zCHnv7oPs0Dhck6mOR
	xaiCr9xV2KCHDQ5DBq9fQoWCZjH51fT8f0aB2UPIxfSgQaxKQnAGXqz1VEZJ0fcZnL0aCnj2gVA
	kuhZQo1aoM//LeJon4i2vu16kRhf47xI737RzSH6+jOs1ULk/Mp8sinVn+137EaHUGc5wilNn8t
	W9rZL+SlQyaMw7pi+z1lfT8F4wGxZkN8szK4Vivih4gYJPUgsKH0zpuOLp6Ljy45Fn+x7ZjVBtU
	fXC9+LPvNcApDfzhaQwcdUvqfLr3nxLJbPto1PxrTIpsOlMoulkkBV8TXmo8uzwGfxuHUxdglwS
	9sDba8TrMmio5O274P2FzO9tGUfM45OCaPzfrtAikF+CAs/79CHddRuMmNawrLMsACpZlmy03oI
	+ka4qi+jgfaqk9wzz4D1F1/IJ
X-Received: by 2002:a5d:5e90:0:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4e4e6d753a7mr6179558f8f.45.1797161117117;
        Sun, 13 Dec 2026 03:25:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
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
Subject: [PATCH v3 07/10] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:06 +0000
Message-ID: <20261213112510.961141-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032519_378803_AD5CEEA4 
X-CRM114-Status: GOOD (  10.12  )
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

The Amlogic T7 has the G12A USB3 + PCIe combo PHY, but it is not
described, so its USB ports cannot run at SuperSpeed.

The T7 PHY needs different settings, so it needs its own compatible. It
also has a second reset, for its register interface. Its USB 3 lane is
tuned through USB control registers outside the PHY range, so it takes
them as a second register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       | 46 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
index 1a5a12adb72b..63ac68fe0efe 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
@@ -14,9 +14,13 @@ properties:
   compatible:
     enum:
       - amlogic,g12a-usb3-pcie-phy
+      - amlogic,t7-usb3-pcie-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: USB control registers
 
   clocks:
     maxItems: 1
@@ -26,11 +30,16 @@ properties:
       - const: ref_clk
 
   resets:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY reset
+      - description: PHY register interface reset
 
   reset-names:
+    minItems: 1
     items:
       - const: phy
+      - const: apb
 
   "#phy-cells":
     const: 1
@@ -49,6 +58,29 @@ required:
   - reset-names
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb3-pcie-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
@@ -62,3 +94,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <1>;
     };
+  - |
+    phy@62000 {
+          compatible = "amlogic,t7-usb3-pcie-phy";
+          reg = <0x62000 0x2000>, <0x3a080 0x20>;
+          clocks = <&ref_clk>;
+          clock-names = "ref_clk";
+          resets = <&phy_reset>, <&apb_reset>;
+          reset-names = "phy", "apb";
+          #phy-cells = <1>;
+    };
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
