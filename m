Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405D1606A325
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EcZphp9M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kIOxHfkOJo4/L9SDJ3urxX/MMXSTQczgasKZkJXTosA=; b=EcZphp9MRHstudj/5TcWQpgTRD
	P2RMFI6JkHaE1beAbTcO9HpYAayKE/WP/7zzUxy4Lu2jZTL7Pg4NZWbVORq3k3UfftxkZFYN8KMHk
	eOQ8VEB7kOoFaa7c3Vd8x5HOCp/MBfYKdvht4HeLtNsUmgBypxbYxLoyMGPdPK5LQFcHaS40VUZA+
	kVF8EpTHfZy0MeBRnqeWPkwHPJQ5a2qbb2BEFOlS7y5HU5FPM/53oGt699Ng2r8n51CVbdiycqNae
	VWAL8+yzm1JZXuS+GsgkxwQFlp1Q34iCCFokIH9ZKm8XmlojkEk7Sd+BTt0H8USTAjuoGkU7P4l7o
	b5TvbawA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKO2-00000002qe1-1Lu9;
	Sat, 12 Dec 2026 10:31:30 +0000
Received: from mail-wm1-f53.google.com ([209.85.128.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNf-00000002q9I-2F2W
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:10 +0000
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso454555e9.3
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 02:31:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071466; x=1797676266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=TCpDSY75ujGoqScSuCWIeGy63ARUP7UTJlF18T4ugVfGqVVtvwKfNXiMdaCAHmAYSq
         pcAPL4ILxWuPV9Xu6KoSfhkYW7woZHZVUHFIbPusCdM1YuM2pd0R3K1eGaLG2SUcsZgf
         OZ7O/Nb79BRejvLFVilta0BeX7AiyempICDXAiPW+/1W4hlHkWCs/x0uYbcofzMyiJ0a
         UB0CMRQynbhVINhgTziBuE6vUPLzBeuVvPuv4ucFuJB32BMlB7Xbo61KG5jB7n6wXUEb
         gvQ7CHeyH3JoQ/S282cT7+kh8SzwX+Kn7Mg0vcl3akWJEdEUR5N6Xyukmi0j+6yIOF8V
         m2RA==
X-Forwarded-Encrypted: i=1; AL+hErE3FLT2/9UYo++ssWi7QUuP6r/arKw/EuuetE/U6fx4Fvo3rpC2fcyxkHNIoRQRK7VzUxZe5177kX8=@lists.infradead.org
X-Gm-Message-State: APuU4Z8AxX4sVQGPqxFBLqvTJicKvRBv6flS0YbyaHCLbSChq0XOTXQu
	y68jcWIGHU8K3PZxZrPa32lJtcmFyEhxTxlwH25NNy4QQKShZaYEXfVP
X-Gm-Gg: AZFdTZf3QGvs4NPiyZZzoRGavgBtiG+EHNrenw3IlolnTrQEoaOcX2pK5nIJ5brz+Cr
	D8TdapnMSoxQMRqXmKpqQaT008TehRiwiIcbUg4nxCy5iRUKb9ph4+HKoVSmN5mjEoB80S1pKPb
	qZiwDWZdzta5/1zHTrxQhslSrk6xk/YUHvMcm9yXBOAeVMN4jfRLFxFtG6PmYENy4QQ5yQ8T6q0
	+SR+09Sm3z/NFvjU88+dxbcqdZv7OE4gU661BCpmuZvIaVgpNaU/46LtcUhD+kg9TNentffrqWf
	8syicfROzeavFkOeXk3JmHpxz6J9g2+ieuTVADsoOUVSjZlR2aBKoJpNVOODjBb3uGbte7Ry2ZT
	pcUkczBsn5z+eMUPSeKvFjC+eBe3YsF7ldp37H1w4+QzOkMDjcHFS7jGb1IJ1MMYgn22YI7FvAU
	0VoTpqrUds0lZcORTj2H1eDqZ2BnK20xWTbxPqeUFJ02IScSAJ5WMsi78gSbc8v70OlnV8vpkNO
	0COoNTfDKI5hHU9JAixCK+h74XYV6nvrmhL3LLNUo4wai1+USiGxz7y1vwpGJUESnVUa7Y1wVHy
	brh6tQwWiOzJgrxqF7U3HD1qtjOa7CGfWSLHhlYzt4SkCpS2MsVUZTRrX5vLzY64hHThWV2L0Fu
	+a2tasN8nAs7ATAgCyls/uhWK
X-Received: by 2002:a05:600c:4e8f:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bc34ce126amr23453745e9.4.1797071465827;
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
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
Subject: [PATCH v2 7/9] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:53 +0000
Message-ID: <20261212103055.170862-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023108_665218_4976117E 
X-CRM114-Status: GOOD (  10.19  )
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
