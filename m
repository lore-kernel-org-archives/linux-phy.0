Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9B1606A32E
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 11:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jm0ICQZR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=KZadvjAp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYhGXTfb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/z6EgX/9oj5cZAVMOyATtZJ32MGYij0B683ZaNNuTnA=; b=Jm0ICQZRv+mOOagRTO49JcyB6H
	mzpbKbmTJ8aA9NOrqp7vGEO73dLOqqTryKO/rutkLV9O/WtDKeUSuV2bIzSOWomp61FdCq/m3P+J0
	FPM4f0BNzckLaCfuZsqRqkVsHJmthmZh6L731RL9RxrD2r0nKAdsRdKi3FptJkSzPmyqDoEkzoZ56
	QObmXrTK0tM14OLXg9mu7zot9llddTkeMlQxQ03STkdVMFaGrUZ9D6+JAMRl8ly7josutb1PEvISx
	MkKvTiUhGPor37okhYOPv27P6VzJnICMj7/clzzngHgXykrtefENPJ15Q0ZMNKXyDoSAFeqcD1EMz
	LFbn8pgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIe-0000000ElDW-0RDF;
	Thu, 10 Dec 2026 11:27:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIE-0000000EkCj-3VJg
	for linux-phy@bombadil.infradead.org;
	Thu, 10 Dec 2026 11:26:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=; b=KZadvjApPDjRnkeXJOmPOOurEj
	oqTjJp5O0hKAdkMFNrce6qioFdhf/Me5HQCXf606cJI6gxlZOS2GR8HXJ2sZ96uXc8TZ6JW503WKS
	XKZ67pKtVeWM+YQlKQG7FAwX6Z0DG5S73YdHkRWMguEM0LuMbN4PO8FVLHB6VbyLsuJu1LpMTz5jN
	pKs/Yu058dItUddvqN68VFzCaQkD5aejaT5bgml8DxxWbhX3ZLwcuXthGjUdZlXsBksGofFDJaFKr
	Ixh2XDf9c9czNgf0xrUP3QdNflFhm8N6bIhC9ceob3rpoJZ1b1elabvPwMXHHBitCciIG50K9cqHq
	hoYDlL6A==;
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcI9-00000001Zll-376h
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:33 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-389b2887035so627217eec.1
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 03:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901983; x=1797506783; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
        b=eYhGXTfbvHj1/paVq21ijjQKXebNG4lkSFbHhqgXfe8AuKKfmnlWo8t2IjtX3AgmLe
         l4o1QTjMmkBSStLWRvDx1Yna5EtnTXOQi6Rr8QBCo7qee5uYQ7xcfYJNbVSM1liCyrFy
         t+WUXVQUmvDHd2YuXNvwSV5EjY14mQaCTpiQ6HsPqZjGhLsv5SbNijzL64qZH/51/fw2
         PB0QxzSDEIth/YR0ba1ZJ1z8ryDnkbapUY9TN3Mq/t4AmqUywRVF8IF42dZ572o0FqW4
         BrOrbf1oxUTDgD35MzazaeMMm4O8Lo+wY0BmrKaOeggd3D5wrDKkHXtmxwJPjSOFB5LS
         55iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901983; x=1797506783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
        b=pema2TRQvcEmSnVvbyde5mfuxiA3DbESuyCMs5mUFUYnI0L+Wuk2Qft3jPp6HFjufe
         ftgl721Lo5ZXlr8Txmtu0YpTwCguZcL9iQUwewm01qWyihw/eZMPQGqhHn4oc89xLeqy
         VkiQV7pAC17VW8DLEXfQJ3cuk2AzVk59KUBKg0SN0m+I+uKoDawsyKPAMBuNgbj4l7Ox
         +Q1vILUQXN7STrMvv4SFEPqCNWuEcmHrOxefO6fdypcZnb/Hp3VMMzET4MAGsTDmfVcw
         nyiwOaQkkWjRFPYVp2cvlAq53wg3wugNW+fhhVmvly5Hb6P2h3/SLuPXohVaUJIKZjwb
         h5Zw==
X-Forwarded-Encrypted: i=1; AL+hErGHD7pG+M1oYAYKXyx5mPsA9DQg0OF5zh/pWV+OPxPdsMT9ZgN3zZ9/+qCFCyg1SBvQz5ZKsge5pU8=@lists.infradead.org
X-Gm-Message-State: AB4q+uE1C7L5q+/umFZOoxL67UJqLz45NBWnpoimet2zpccccQkt3pMz
	vAknOnAoC6o9PnkOmi7THCpiyn029jm+BnlxrPclVLVSr1NiNj9v6dVT
X-Gm-Gg: AZFdTZdp2agyVTz85+NCVIQBz062msU2rMsMu941PmbRX9xXJcCnOOnF+yHSsMR2HMo
	ODB/LYKk+ne8vMupZOYuDfUjU3rWlIqL63tO9KNuIQOUjU+rwm2t+wFo4azWAnHm3mzTQyfAqtB
	xMTyh9CqLTsQWJu5bAP/FjwTYP1fV2d1T+XmBl2eTueFi0c45NZRd1z4Yooe7ItWu26dXnBOJ41
	yImxr0jWyn/7T/uuezZpYkWPh3M1k5G0mC5SU1fvHaSVq/6gGHfyWW5uqt/v4oXBMtEXLIiEwKG
	4+En9BOvFhTRYAsGeMzIdq2mcoJUIrvjq0OCNzqIsGX6Ta4vbbVnXW9WvL99iTOYEEx85CBVIbm
	qnWsJ+vodwkjO9HtNIKuV/Ok4u4tU7HpGVKwD8sngBUW2XsWtRJSoIQAR6xq++/zanwNRUmxg1n
	QneEfQ0tkfjtqQ6Y2OveMR0r6fzlgett0gJBvGZ8N1l7iVSCE+hruOl8a5MywDn2nQB8SiY9azv
	ioXI+NxI7YxYVPTYgFIR95TFL7mg8pG3sVQInHjwX3XPwmxSW+rTn2CbYQMGQ/2mDbcU1Wwj58v
	OFa6GZQLMY5znN+3yhM7lA8uZRe0B9LAIvFZ/ZCYQG5iHhq5b3a+ifIBGSI+w/AWmJ3oZFExIoF
	FDut84RqtBYNgPFjFT+qBZrlx2ZKEzG1lVxAtpI6xgkfVnLwT
X-Received: by 2002:a05:7301:1623:b0:387:422c:fe14 with SMTP id 5a478bee46e88-389bc5ec474mr6093456eec.40.1796901983516;
        Thu, 10 Dec 2026 03:26:23 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:23 -0800 (PST)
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
Subject: [PATCH v4 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Thu, 10 Dec 2026 08:25:55 -0300
Message-ID: <20261210112557.36960-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_112630_053107_7B6A126F 
X-CRM114-Status: UNSURE (   8.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

The Allwinner A733 USB 2.0 PHY shares the register layout of the D1
PHY, but intermittent USB1 enumeration failures were observed on a
Cubie A7Z with the D1 SIDDQ/reset ordering. The A733 also requires
the OTG bus gate to be enabled for PHY0 register accesses.

Use an A733-specific compatible without a D1 fallback.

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
index 580c3296a18d..fcc0c15451ac 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - allwinner,sun20i-d1-usb-phy
           - allwinner,sun50i-a64-usb-phy
+          - allwinner,sun60i-a733-usb-phy
       - items:
           - enum:
               - allwinner,sun50i-a100-usb-phy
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
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
