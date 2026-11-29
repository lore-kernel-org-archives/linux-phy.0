Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2EC260A261C
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 09:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d133lknE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6/x3hNZd5cdcG2ayAEwMZoKFZIGoHMRcLtEziychUOE=; b=d133lknEQNtbcnfItesARt65nt
	iFjS6rtOgS4NOiM0epPO5zstDdBdajgbi3giCYXaK7DdNVo/b69Y1aR3TfMpQh+yNfPAyOtYIf7Yw
	PK8LAJAfZ8MMUZeuUDFJ9WV0tJMMXqBbmhvNXOoF8GP/1iwTCHkRIZ1jJwdXQZnv8iMYewHp3/R8R
	uxAWrzEO8KwpJSb/KbSmyMofYYGGAguAHWwytAWHeNo4+dDCik4fDoB+gUVdagzTbk7duVb2bITcw
	rCQZL7YCNZHqXnCuCAIu+5NyIGsdpb2tzH44Z3gJQQ87X2FaKf9pe4dT3DRCVJXTUeAjDPjZGKwXt
	zzWrq91w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCk-00000001jhQ-0Vd3;
	Sun, 29 Nov 2026 09:28:18 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCg-00000001jbC-1gQc
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 09:28:16 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so96365225e9.3
        for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 01:28:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944492; x=1796549292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z9Z3fjHHlJ0blDSv+Sl8/GTMfNxhD1Pr9xRbM9ZlhP0=;
        b=QJp+XSZCxQt11W0xO5RoaUJrQ5oCgJnSbh1A1P270PH6oVf6gBkMF8/4LcGwVd/0BN
         mz7ynKGLDrE4srPS1nrpoxBJijbtyG80I/gjIGMs5o4N08svQhpod2kZddJo0PpGD3N/
         PLUiIIpWYGYsceBxg6MxyAETlTStptqE0aKThun5k8SIg6yuoESSArmcD1LKuMAnbAen
         pk1MwggSF90j3MACwAWNxpDZrQULmKzGYNR29vv+t5aT10GSbSaQbcnVZtO4FdTZ9EP4
         yDoGCaVxq0Tc0fgAvwatOud8jc0iH3cOtPJxrxJ1s/zMdcf84M7jms/+Q6pqS65kN1Xw
         OnHA==
X-Forwarded-Encrypted: i=1; AL+hErE0tcabFrvtwgQdjsnmgANqeaoAIQzqJNTYpX7DB7NI73uOnGW7MefFGo2tJrw6n9LBJmqJF6Pjnh0=@lists.infradead.org
X-Gm-Message-State: APuU4Z+kLUmGSbHtCnAVwjJD4GSswjxUok3iJ9EX5+sAU3GtWUpVIMqn
	7t+pR6xK/zS4kFZh/cJcUDu4T/BXWy71Vz0xGB9cdPeZbE93FgXlUn/2
X-Gm-Gg: AZFdTZdvyLzUk38DtOlq3hTJrFTkb9HBz950o8LjRht3A9orh8B8x45oszrfhq7z1rE
	9GshqPkMObQ+lK1A7byxD9QFQ2L0vJ//upysuLHZDug9aNOFvgyUkXmGiF34reO/QiQHYRD5b39
	0oKhrrKnAmTe9/ceDAdK43TM2WhDObGpjyZK57v7H9SZbpNE+kXs9quL3bQi9+FZx9d2ZciSuRX
	fZ2PA2kl0z8ZDlzSuwSrs9de/wxn9fyYl/nbaxjxUvTUac2zRYDeuF6s+zt33B3VfzV2gKgfurx
	1T/o1XSASmoeEPro/bfHkHN1187wHUSxs+uwJryMo8EtSNRy2uLQ3ZIw/tbeHuWM5wJPL0rqiX6
	Og3oA4EMUWKw3H/+89JjclspgxRupf+PulhygbkyerD7CxD5MOR0OyL0svdVfPhUaJDrOAtOYpm
	FYQHtwr59432WX/ciBHuXMIyespaZ35lWxOKNcKnFs/RQFJgM3CbYwwhjjWTAQb5eVufgmXF6pG
	8e2Hwmkc+bvgcZ/TfgWCxba3/NLhk3c+nj/APrrFEXT9Xl0VXqKnoUpuH5KfLr5/JeRIzn71/YF
	msmQSAjtWh0Cjzf6u1Q9dxcjAgQEm1F6i9WXhjM6Cg92MJvjQojuRwXuSvl99Wx+d+BLf105lRX
	f5FCV1joLSTNmc/g5afBDV3+E
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr654712925e9.24.1795944492338;
        Sun, 29 Nov 2026 01:28:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:11 -0800 (PST)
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
Subject: [PATCH 1/9] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sun, 29 Nov 2026 09:28:02 +0000
Message-ID: <20261129092810.146043-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_012814_467745_A8306BDB 
X-CRM114-Status: GOOD (  10.14  )
X-Spam-Score: -0.8 (/)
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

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
