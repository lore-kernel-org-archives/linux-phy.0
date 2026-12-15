Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26852606A322
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 23:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uj2EuF2M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d74ouB8vLp1IbXyYnsssol5+q+cM3POAufVsvOsiEJo=; b=uj2EuF2MWuhJLX3QnU+LknAIF9
	N4K9Y5mSUcms+wBpQF6xy11/gNSm7vQCRHSeG4GGHr3S1NO7TmcICK7hAD8ciQaXq8zIH5f0rf4I0
	F2PtktvT+3Nb/C60yJbnJMVBCvSTY7repuotEqRJYsp1E18YXjqv0zOXiw94UahXUfILYFb8kMxMd
	iLHYpSY+ZkqR2EHUWbVTJIBIsyOfHqcEJYnywzFipzhatpFQYVwFohw18L/DmBUCPA8sfdH1lSjMO
	tyWleiioLvIZysSR2BguvndXAQ60xyIpc0x870HhsTAz2qLF095DJCXQ1/lqqzQ1LF79X97DztCN2
	KkzsZM8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVt-0000000Bn9H-3EQu;
	Tue, 15 Dec 2026 23:00:53 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVl-0000000BmyK-47OV
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:47 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so12602615e9.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 15:00:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375644; x=1797980444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Q9EH1yqI1RD/QeiQhYJT5x1MxBpUE0lb5m3aOiGK9o=;
        b=v0LYxsq+BKu8CkF8GwQDR9hM3p0S+zkgdgLHZ2rbQXVaxJfLa9MnjgHsjau0Avcoo+
         4HCINe98l1G3WKp0BasVNYgz3TJ10HQZetGBDvBWz76KODisxH2Syv2BqgIyphN/XsWm
         4CochtnM8YhkCgQEZIOEcg8LfVRBhBiQAGWkPxaMrD4PqxjJh2hockPKnBoNuCT4MqLb
         ZHIQr0C0SokMG4ScA6jm51V+tzxELdC8JtQ7feQOPED7e8RqcKGCqAIG4uvSg4BdyuaM
         zhoSqa6xJuLff3JwOQ405i8WUOp8VjP7JDYFZ7zOFR8imZczb2E74wVI4/uO9Vv8u07b
         WqDw==
X-Forwarded-Encrypted: i=1; AL+hErGAIY61SRHEGTa4yur3dHOin5b9ucggByLkvDs/cXA85adlyLMNheMo4U2nVdD6xjdnUrGRCcN3UjU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFJtownqRFrQrItbQsIWQuXnCx9OQerArdt+OLPBp2ebNqwZSfn
	PtmSHQTi+ysxCljgjM68KhoVL7wrmi6WqODIYqd71jqa5oNb6nT7Tygu
X-Gm-Gg: AZFdTZeSRLsOl/2vv9D2xphkMXabfjOOLF0oPBbblHJU/FMx1mIZKawxp22cAwHhlro
	WJJIfDSv/SUvPZ2POPjQJ4R/uz5/M3DF9iT7CEpUfcVOg4VZp0BPTflu5WnJcXvcSDPuNKVMgf5
	mXky1DDRH9shJumaN4rPYnF+2YRIy9wb0/KQBlOa7y/aktafJ3KtA1YrgRI6tukwYJJH43fPXQU
	Lx0cHFYn4aHC9lfbVCEqfxl+Qfe0qEvvAqYJa4WEgoAR98Ys6oo0ZHY/cmUCH6wVIb1jk/B15Vy
	to4/qQ7VtDZpEji0MgtO9ZSFqMIYPSjKjW8w5DwcDicvne7VaAaBPd13W8p1gxiVNdWZcV1PWh9
	ErOhoQLOBunAJLh+ck9u1GZzik2/NNqkoiZVA09hz7LK1jiA7nSfmU0PIQ2jRwk6W+iIDlQr+61
	Y2M7f7iQRbAH59P4qr4hxQ3G5NOnRSuWRE3hWhcQ2+oT9il7hB7H48Mys8jqJylsi7w93hwGtQ9
	VG9LLoQTFCfQ4xft+C6BXXAVVwYWvQ8k86R5hZgMr/JSqV2gMML1KinKNBOqfb2aiuhekGQ3XRs
	VoboTci5xhdYcdGjRpX72cFCuDzwQqC3zwASpteXBANuUy5z7XHeP/HN0UB0fkBOu052V41W2yU
	TPbKowIxeE1KRjqMO13bWnlVgj4xWiDvStXIz79HzuTxQwg==
X-Received: by 2002:a05:600d:3:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bd936b9fcbmr6082225e9.22.1797375644322;
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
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
Subject: [PATCH 2/7] dt-bindings: phy: amlogic,meson-axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:32 +0000
Message-ID: <20261215230037.460215-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150046_037630_A0E8F3BF 
X-CRM114-Status: UNSURE (   8.58  )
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

The T7 PCIe PHY has the same registers as the AXG one, but T7 has no
separate analog PHY in front of it, so it has nothing to put in phys.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
index 40fbf8ac3271..5a06b8fa8c15 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
@@ -11,7 +11,9 @@ maintainers:
 
 properties:
   compatible:
-    const: amlogic,axg-pcie-phy
+    enum:
+      - amlogic,axg-pcie-phy
+      - amlogic,t7-pcie-phy
 
   reg:
     maxItems: 1
@@ -31,11 +33,24 @@ properties:
 required:
   - compatible
   - reg
-  - phys
-  - phy-names
   - resets
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,axg-pcie-phy
+    then:
+      required:
+        - phys
+        - phy-names
+    else:
+      properties:
+        phys: false
+        phy-names: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
