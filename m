Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BA7606A31A
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wYZDw47U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2uVqfWU1N5sN+VfZCj7sUQhT3NOz1qKlvfot5FdWVgA=; b=wYZDw47Un9v7HNz1vcd61EkGl/
	3vkjgVHxKurwn0nczU/kq9lxBeQMyP75FL5oO96IYT3k7x+nHz2qu4f1hYS9QMaasUtVfGJ3GuUFd
	IV4ZCKFkpcWrmYE5kMA/tUe38HfS/9npKcDZL/TSQYcmaKBfdu0aKDu2gZ9/JMb8tiJGM70RWFvj9
	lsWA3fx+q3LPd4PBS7LwoR0LNJ7C2mkXLTe+r37vV9T+4CPEhhNPuFsp3DYvuVgLZ/TqixQRnnbKJ
	KbHekZiYQ+tpIK60uH7BB0Sd2gsGhOWmwdADkd8gZSi8tRDPayarlaUrIUOSVJh7sML2T/9z1qLDY
	0JLFQEZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNj-00000002qGy-2zcv;
	Sat, 12 Dec 2026 10:31:11 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNY-00000002q4K-4605
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:03 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso14556095e9.1
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 02:31:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071459; x=1797676259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=asSnRxAR14YxU0V5h845hBmZ2rq93f6GXDxz6Mgw7KOhURVicE9BTyN3BVWn4LkYl0
         O5FjCJGcPtbPup7j63zfckRclEfKw2SfBh9fDQxl/kjJjO5Vit50rFzMYYKuQ4F8dNpp
         DrQBM+Q5d4cDjJ/7a2LZWeeIo8JSj/P1uaia4La0XTXUcJ795OK/DJk0jYYLljkwPW7c
         SJqpofwW1lJEb0KWXSjJdkZ5lNC5/8Rvmu2H87GRSfGur6Y4QWfndqlOQ0cnVql7crTI
         K8Nz8MyvVwTUeAPJMzqTc6bDpCDDuNMJoKukyJHoIH9R3AntHOKfjgHd3ZA5MhWvAN45
         R0TQ==
X-Forwarded-Encrypted: i=1; AL+hErFhoEhV/Px5ux/bLhqBPImeQfTEQbI+M6EjPNjKJMjKetaIa4Rdu5RsbId59pQam7FuhLWwKDGsgco=@lists.infradead.org
X-Gm-Message-State: APuU4Z/rNOAhjvQg4HttkLQtOID5yC9b6DU8KpqfRFXNU1Z7REkSh1/o
	BDg3VN889w1T/fMh7eejtOmKlItDPXHkajS3GhBiw8lCwnGreZnJ8OWg
X-Gm-Gg: AZFdTZdJ5R3HlIXBHQ60CFThCEzn37hSnPPbL88rnYAb30IQK33WN/3Vk5u7C0/dktb
	SkR4hz5aNmSl93AZbGRIkk7LLGFLOePHgO8lyFyT8a7po4zPUMSG8J+K0p5pxDLRoja/eewuiGB
	1gYuHvA0CM2pFTd0kc9eLKImH3V3crlgbPHg9Q2UYB+kPNFDYYYxudvzDfXY7e9a43AkeH51W6e
	hkOHofYm8zk6czR07FzktyKz9/tLO6tHZ4OuxQpp/lVF51ds6ULH0CorPrrEICEhU+XUNde930y
	5+Wu+PD0f4ApMt/h2kFRePFrpl6QhPAn1/ynn5tP4HCazyOw9N76dawwbQWmLF/2OZGLc4AtPrS
	P+7qEYhkGyozKZ+ZGqeK+FLl7f5BHeUki4NTiXw3iOgGeudbwdK3wyKrYWQ6DgqyDp9w83Y6KgC
	lZNcmI3CskYAW8Ul+FnTNzfUiKnekGgO7nIza1E6c2VKh+qa3SqUzBTTL5Z2GfNPqHn8UXOG9WP
	Q9nLQ2l0KkQ0XM+7fFJLCOsYSMw6avmkb4n1XlrtofNA5OT2rJa6JvcYjGNlBrUV3lsdNnUJdwY
	DxdgRZ7DlV++0RXxjQu17nOF09vIR/lbALE/XJJnt3sixA5VTekhuxRZtsnPAE/6Ov3bhbaHOQB
	ABnH1l+DR6sADB/qzjrMyv5R7
X-Received: by 2002:a05:600d:82d0:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc34d95228mr27131395e9.33.1797071458935;
        Sat, 12 Dec 2026 02:30:58 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:58 -0800 (PST)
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
Subject: [PATCH v2 1/9] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:47 +0000
Message-ID: <20261212103055.170862-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023101_044830_55C64787 
X-CRM114-Status: GOOD (  10.06  )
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..d80821ab8eab 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,9 +16,13 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,t7-usb2-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: port control registers
 
   clocks:
     maxItems: 1
@@ -54,18 +58,31 @@ required:
   - reset-names
   - "#phy-cells"
 
-if:
-  properties:
-    compatible:
-      enum:
-        - amlogic,meson-a1-usb-ctrl
-
-then:
-  properties:
-    power-domains:
-      maxItems: 1
-  required:
-    - power-domains
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amlogic,meson-a1-usb-ctrl
+    then:
+      properties:
+        power-domains:
+          maxItems: 1
+      required:
+        - power-domains
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb2-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
 
 additionalProperties: false
 
@@ -80,3 +97,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <0>;
     };
+  - |
+    phy@3c000 {
+          compatible = "amlogic,t7-usb2-phy";
+          reg = <0x3c000 0x2000>, <0x3a000 0x20>;
+          clocks = <&xtal>;
+          clock-names = "xtal";
+          resets = <&phy_reset>;
+          reset-names = "phy";
+          #phy-cells = <0>;
+    };
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
