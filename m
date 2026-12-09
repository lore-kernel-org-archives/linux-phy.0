Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0DB606A330
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IS2bz8A2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRhKjEYY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KNs7jLMdlkKe0s7OY4zsoEbbjCEDeXfanMiMzCyt6zw=; b=IS2bz8A2GIHmHWUXH/vkleFTNg
	JFB0TLork4lYfmUcUr6yKu+unqooltT+vHGptyu54IPp62Bh30Z/ZwMTCpFIo4rYgOIxc2RuZBZv+
	CCSEHF3ZJC68wpF+y79Ieh7RbnEofMrRFfaHCJBnQ1EmWK8sSPBPAg6Aojf8dJIxipgiEiyEvEi0O
	KPOA92VKRtMpFrnKJyYz6Mt5U4lJ9VFajBC6ROtLsOP4enR4U1Ac1ITSPZ+qw+77eHCgn385y1lbi
	uDfNsf//pwb4C2jG246COVDZi/8G764WR8cicgnNkRTqUAwywsg65OQV4SFxhzKAtytjhkcnMoWlN
	xAM+R9gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6q-0000000Bc5m-2il3;
	Wed, 09 Dec 2026 10:41:16 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6m-0000000Bc23-1wse
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:41:14 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so499431c88.0
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 02:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812871; x=1797417671; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
        b=uRhKjEYYintMGjp0ZPwy82kM4PHuDo22wdWhcAIrqXFvXt5U7dAre8jsgaEOw7ABxF
         C8XnuKkNFGhyVPaG9mWn3gwCOaY60I9Aas7jj1q3uOHJ1dkaf7XJI6mYSUPDLIXky2HU
         wXBzlLEfcrl/INRxUx86/hp15PcidyTjU1nMiRCSSnvcow4HCYnBH8ExxohWCW62xup3
         i8Mec/4CWEdZELGVd+z9clAoT7glXc3NRLvBK7L5L85UD9LR4QdYIWpIeqr6VFE2rGjY
         tbvEMqU8jMahvCMTxYMykvxBnMPAg96xY7V/CwoW2eJnWVeh9OT4VcY+R2rbKNrTEKvi
         P8TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812871; x=1797417671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
        b=Mm9+BjXLDBnm30dKJjb/ZRJVx31kODvBa3Qaaayfxq1zD9aPnMOM01NFtQC4JMVg6G
         +MVR4nnvyKwoXtzuSGvlLZw0owynHDWhjhopcutTAqr+HvU49kghtbrS5CBwcfKtDz8g
         6r/QBe6kdn+jJRHNnAjwjjeLAJBj8mZ+wWT4w2FukwMce7qpIEJ8H6uxS0MxVSiTPoZO
         jrmJ7wLeo65nbQTibhuB95CXwNBZmEkNG03ybtVfQxayutO4ZimyWtnoaQ2Gr+2W+Zrb
         9iZLkMMxVfIBRisKIkW4lc2PFWeYRV+C3PSjGQvypM7rTFaoPYJobFEXekNTu3AAjswl
         fnbw==
X-Forwarded-Encrypted: i=1; AL+hErEn2SNgiVYiDAjzTIVKax40GO6RNmwFTucL/Zo4NeNCPqN98/BOxXcV/Vnf5xNaFXcZIlEuPYTigsc=@lists.infradead.org
X-Gm-Message-State: APuU4Z9Enq9eYU5isfivugMuZRGfBlJyMkLWvsyPZCnxMNtWXkPfOaQG
	zTqJFZYBtr2UfZYhA6THfbyXSXgzD5yLyHKtSsTfoyQhn7F785Ri2Im7KkzN+cdA
X-Gm-Gg: AZFdTZf8DUhTz/gUK7NEZIeuVgzHexe1k1HQCY/xOFw6gKd9ZDkFQBCyN25FyX0Rlbn
	MkT3jiGpWKnJqEoZ52cMZbG1/4siJA+txAVUoGRZnm9LOSmg6DNqbfmUy6u1WPeZRE3juAPeBfE
	F9aJHML/SlXHk4C95Nf320aqPG6l7lrZOupsOfBARYv6L2AT62LH9AcT7PQPkhT24kinT6/QdWr
	aciE0QBzlmp/BkiKCtC/03XlXxvWCqT16SasSnsH+JUKgsRVOn1JM1NtiUAjr/GP/yVFyQmBsAB
	0ScALXTEMuGUMlq6xZ3835x/Sb8QuYl0UN27wfqcVv4P6XvtnV2s/yZ+HLPYzVNoaeoiN9A6giE
	jPhboxMXZwglMA1u64UGqj/KUFYEyZMUk5RGfqfDa7km5Q4lzIlYzIhkP1EDHY7VMh7PV7naawg
	c8kUmrugv0pnbwAcduwrd7QKfliIIsy/j/GcvrHhMCe8UxfRe0O/EwiEmJepYdO/4zyaHwTIURJ
	4aIPJ1zJzLA125VmR4CcRMO6VqHvJvDHwg8NlznJjEI1+RB6dTBkuqu1dThc5Rl0GOY7fzgL6H6
	Vy5oBDdZP2u5PHqOYek0eRw5QgpzEWghjBA0fYCfUeFeVHCzYBmp+rCMjLA93Wyu95IgRaNUyeP
	lwU0+nUKA0vgrlkt/JYiiz3QjXeUAKlcz0tk/wXPF1I97fIMULp6UK+ukmDxyh9Pm8ZjF
X-Received: by 2002:a05:701b:4246:10b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5f3840602mr4662696c88.15.1796812871434;
        Wed, 09 Dec 2026 02:41:11 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:11 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Wed,  9 Dec 2026 07:40:23 -0300
Message-ID: <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024112_995175_80064959 
X-CRM114-Status: UNSURE (   8.57  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Allwinner A733 USB 2.0 PHY uses the same configuration as the D1,
so add its compatible with the D1 fallback. The A733-specific
compatible lets the driver clear SIDDQ before releasing the PHY reset,
without changing the PHY configuration.

The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
block. With the OTG bus gate off they read as zero and writes are
dropped. Add that gate as a third, "bus" clock, required on the A733.
The other SoCs keep their two clocks.

Co-developed-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
index 580c3296a18d..d9e4484c2a3b 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -23,6 +23,7 @@ properties:
           - enum:
               - allwinner,sun50i-a100-usb-phy
               - allwinner,sun55i-a523-usb-phy
+              - allwinner,sun60i-a733-usb-phy
           - const: allwinner,sun20i-d1-usb-phy
 
   reg:
@@ -38,14 +39,18 @@ properties:
       - const: pmu1
 
   clocks:
+    minItems: 2
     items:
       - description: USB OTG PHY bus clock
       - description: USB Host 0 PHY bus clock
+      - description: USB OTG register bus clock, gating the PHY control registers
 
   clock-names:
+    minItems: 2
     items:
       - const: usb0_phy
       - const: usb1_phy
+      - const: bus
 
   resets:
     items:
@@ -84,6 +89,25 @@ required:
   - resets
   - reset-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-usb-phy
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
