Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6740760A2610
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gx5gXz+j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2uVqfWU1N5sN+VfZCj7sUQhT3NOz1qKlvfot5FdWVgA=; b=gx5gXz+jdBuYtyGWm9NiNYsXMz
	w0SxzuNIrD4BjBwsUgWY3KOSlt9gC+qhxLvYLfPkiJXlwtLelN+6aB3E5cJxHu6NBNDlm3kENb2ns
	8s/loMRz8Ff9ihOuggOcXyHTWHOo/2keo66ehIIXL9ldKlOTIZj4uD9k/2CpfMJmy3ezTkMGxg31k
	AnS86Jd7Nhke6OQH6TTXRdAOd6126v2Nq2ZJjRXiZI1aVB6r4BHxIr+8EKT44KYe8VcRxUbW84Umz
	Rp5mHTUU6nQhAQnpevTZ+2jsh28FamdPAk+0FfZpu0MzkAZcz8ysfWwPbnMUrk7AWAP7aSIuvI6X/
	2cHbP3ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhk-00000004giw-08TB;
	Sun, 13 Dec 2026 11:25:24 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchha-00000004gRi-0IuP
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:16 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso1772021f8f.1
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 03:25:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161112; x=1797765912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=WDF46OLYic+tPRYy9EOgICp3u6E23VFsQlmRK4b+deD3OTuyjYgDnCtmWe7oSYIVVJ
         BKB/R5Y6XdK19zRiVabOwx6TBybPXS+pNo9RmiluOcSaJi4OMYE0X5yyrOVTnuMHrRxY
         nYJcgn9W7tMag4hzUjFVaZmrevD/9hqqvF7+6ZBQO6XS2R0Tz/DWmHvhYy6sAxB8whoy
         dVy/SqXhN+IYqw4ZR4YxeulGQlCqWkxnamvqQV8EP5jb0QiMIT3mvZxMnq/Ng2KbDZiX
         o3hd2iQqrpgMIYwNVENG5TCzPrtj8m1PSCbjOjCLUaYZX6AgyBpnL9rOXIcqEY7mqH1w
         BBSw==
X-Forwarded-Encrypted: i=1; AL+hErHKrca7SMI3bgBWwVKyt8970oDG1EjylaNnMzSuSMa4kSt648uJzaliLh2zD/zuS6llr+IusWL2hqM=@lists.infradead.org
X-Gm-Message-State: AB4q+uF6ttEl4c3P4Y65Ots8l0ID8HpW94JpgePK+wtLmleBLTUmHvpa
	KqlXMzGkQcp/MioeXC9o1JUhOFpRpJoDGf7qqSdVs0WtCDJMlcyWfUfV
X-Gm-Gg: AZFdTZdQMn/L4HNa4HCPbrd7IHjZiPQbnYzpcmu+JyVLmCg3PM55ZNuZlY+OKG2Xy90
	NvOmEiuhREF5DeHcG+FKO8BV21hP7Uag4lMQtTmBezx1SdxNYa6OmLDc/nmmRg307LE8eMBRkOJ
	jHbGuGm9vj6TspYicMvjBFAX87v5As9olKoyDhvzTQnSVe8x3/pCC9XTMagX3eS582qxBfS5Cu9
	qOflXN4WlY0KdnS8bLi61T738rFQJ97u7PjMNQj+tFuCS7J9nVL5R9kubK1M6PPfFXjOisnwUG5
	uij9qldiB1sUaR2OY0voL/ndcPFnLsHRW44gUN7kn09EwF/NocM5C6esDJJk4tHuB5loNT+KF8o
	c4FtAve8zUANdyzc0sWhp0YzVGopcIw7ptuqYJgnnM0KrfPndf3UhpnFJNPad5TDiqGCgnthVJY
	R4afkxjUyZuNocn9HgIuUZ+IVNOuTPSYm1b6LkhdNZntwrFq6Rr2ZHa0tKnE8cYiYDbZXbLjlKn
	9kzXX9AB0EIvAev8F7iOo3rh+ZiiCZORojXSMysAX0p4GgJ+wXv9R/zZR0hZ3RD/IA9b/IasNHC
	uPvrpRYJF1zm0YgyHNrikNUkNCyxIXJLptHgv7TSVEuXic+XPabBRv+TN1qgzSjTY5quyjgtrTK
	kZ6ngD5D1QcRXahyfyPO9IhjA
X-Received: by 2002:a05:6000:2006:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4e5582402bcmr5342098f8f.17.1797161112129;
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:11 -0800 (PST)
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
Subject: [PATCH v3 01/10] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:00 +0000
Message-ID: <20261213112510.961141-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032514_165632_C9913709 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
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
