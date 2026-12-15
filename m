Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB94606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EiLSDY1M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ucc4q205+XyEvdYuXPMjyLxSXRwxEh00/hJa5zjJ1Kg=; b=EiLSDY1M26zGtLp4+zkafy1BBc
	g4DlWetgZXFuvVrg2Ou8wzMWUFI1Vx9P4w7CWdzirSojDQQ7PM/CmuoOX2YmgXIxKJGfMMzwsH1fv
	LxwNPeSzDTXtW9cEGAZDVewTdpM6RJrnA3iX2J9f4XHOWmK1YwWPPNN9IQ6owwveFjzbQl9eTtaPS
	CqfDjLiivlGsGVQQ5Y5TPflQjgQoe+lcrBLKoNqyvH9jj/UTpNWCa4EufgHga2na+ivWKDY5Bhdye
	xsH7jFkZGtY90zv+rE4ZR6FN6NKcztqJiDXKKN1hJ7m5dXA2UF5SWqA0bH4aetR/YOP2KqkOiGy+u
	TsnwDzUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbW2-0000000BnLG-23Vm;
	Tue, 15 Dec 2026 23:01:02 +0000
Received: from mail-wm1-f54.google.com ([209.85.128.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVo-0000000Bn0a-17sh
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:50 +0000
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so10820495e9.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 15:00:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375646; x=1797980446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7lyGFl8L2I5Nlzw0vBZoi0BKSD/7fxqP1R48aifxwU=;
        b=zuAduqtvdXcqGuDVe/7Rc+HnDC4IRDySelszkh4viCtuRokLsSlupMZTT4bjv3IIbm
         YAmd73nigl9+B1VcL/4RM8e7dz0rj+A5Chx18oo6Rnes55S5IyINbfmfh/frHnduAsde
         cKKiwXH/iuw/vorLLXz0TaGYdcMNDGRKFtg9v/vq2lvhegepsAJprmE7cig3XjI11EqZ
         PI1tZ7H5vwlLGUTPNz1CW47a+S6TY95F/Glz+bkwZZrqL8cStzC4DSu1ZMgjKsV90dZz
         7g2kh7nAQejct2IBw9+vVKaIhf52DN0r4dumHDE9sNKeclUjuG5LitWN7k8/9dxCkEuc
         6Fmw==
X-Forwarded-Encrypted: i=1; AL+hErHeX6HTGa/B1Wr3XBn2unDYu22Mx4SsPdz9vmAgouYjRDzq2wiS/tqPCGbIydyIqw/We+8/VUkvVQI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEPv44G8Uq6Nn8OqtN5wo1Tc3ZQdDiqG/InBq/obDg4TKxiH2Mz
	yUQNAFT2zB1V39hf3QHgMGKleq3fc3ymgtR+LEK7Vpm/rk+hhZgzBP1E
X-Gm-Gg: AZFdTZdseVLPl0S3PwHpqwQftAH3ILJ1JVAQQz/9CHIgXvQchpmxp5fiAUoPPPqDAyO
	v4jMQKQpWGK5TQOkQZyS9FDTidUq+rsUu/YwFqQkpkH/zKhHwUt+wn1HT5R9yuZBWZ8qQe+CUwM
	sOFGhPMdu7vj2c0zGTgC+mxJS7gPe0mSqyKM6AAy3dQClp0vydOYmbdJJkF/pxyArydSF2vAxaU
	aEkuxMIm6PZ0fv6VnDnmSIsTur7rsiHwISR6fh4HIRhwRWXs/udkaMX+Wt5lCm6LYfcOL0ZbptB
	NAFSzikToBXOkV6fh4VZzVV/GpFbdmFqV9vJvzzL67j1NT9ipVzQPBRQwMfNcvbY0liy+0jaRWI
	/dPQ9uDZ5Ae3Jn1wR7VghyV2AV+rhDQc2XMnQFB4MKp+JGc8EG5ym5dK4xfX2MlGjTwpuijLr+a
	+XV7txxjdAPKgL9s+5xMZ3gNtYgIwLbbNApc7bJqzBWDv2QJJ6iKH8py1WBeTG8ec0IrRTfkoJn
	E1BUuqtwKeAISyhZ3wECVpC3wnKVhJFUfGQJvFqwtLa9G1AbOPWoqFdX97mXbhO+NLX5vkGescK
	2lXU6M2ZE9+YL0vMdOlI4BEEXOizd7akPAXxOT6d6E3CHT9SqTqHBrJ0cv5sgt8GmdbUBc6j4lG
	E8js8MpL2HiqEQqaONgvUWQc9Eg==
X-Received: by 2002:a05:600c:3496:b0:4bd:8c0a:316c with SMTP id 5b1f17b1804b1-4bd936aa38cmr7370055e9.7.1797375646306;
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 4/7] dt-bindings: PCI: amlogic,axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:34 +0000
Message-ID: <20261215230037.460215-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150048_769049_0A3B6492 
X-CRM114-Status: UNSURE (   7.67  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On T7 the memory controller blocks DMA from the PCIe controller,
except into one region that the secure firmware opens for it. All
device DMA must be bounced through that region, so a T7 node needs a
restricted DMA pool in memory-region.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
index d67cb7a850a3..7565371cb83d 100644
--- a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
@@ -15,6 +15,17 @@ description:
 allOf:
   - $ref: /schemas/pci/pci-host-bridge.yaml#
   - $ref: /schemas/pci/snps,dw-pcie-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-pcie
+    then:
+      required:
+        - memory-region
+    else:
+      properties:
+        memory-region: false
 
 # We need a select here so we don't match all nodes with 'snps,dw-pcie'
 select:
@@ -24,6 +35,7 @@ select:
         enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
   required:
     - compatible
 
@@ -33,6 +45,7 @@ properties:
       - enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
       - const: snps,dw-pcie
 
   reg:
@@ -84,6 +97,12 @@ properties:
   power-domains:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      restricted-dma-pool region that all device DMA is bounced through. The
+      memory controller blocks PCIe DMA everywhere else.
+
 required:
   - compatible
   - reg
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
