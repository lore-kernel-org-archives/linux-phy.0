Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B43760A6F70
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L0j6M0w3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bICkDksYUYgJL8jk5xg8PVtZwc6XVY7RobvXfOhMy5Q=; b=L0j6M0w3v9SYHiIALld+iTuQFC
	ivDSy7oPVtjBGGhBJCH9KMDJwonNzHQlfARfPFun5etFZwRSopbx+CGq3o0MdUds0HBV0uhAi0e8X
	QdsNrNSSoZMZ0pqYY3IAy7v16KC4k66jQ0f02S6EPuI/8chuTm1VmLCoW3zJuGC/sHT2j3B93SQur
	/lYYtnaQSKGkWiwqFPDrpldWsm0yca2qvPM3wbUXGev4kkCYHedW5YP/+iiL8S1rXrkpYfaE1BhUP
	3iwtF/toz60FbKOonBlZZDNBZ2ylmlHM4Y780sp2yWg0wiOOUJ7ZyUn2LndLyXGWKczwhW2kOwIIN
	1CPufQvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRg-00000004VZW-2Msz;
	Sun, 13 Dec 2026 10:04:44 +0000
Received: from mail-wm1-f54.google.com ([209.85.128.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRS-00000004VC3-2rbG
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:32 +0000
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354005e9.0
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156269; x=1797761069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
        b=KaFuzJlozFa5AdSLrtYP7jEQiPc3c9L6d7gcyPE81aQHijk7iMHMQ9mdtJeo2mmg7/
         YoQ/fHs/flGG6LhDVGxsWbM2JCZcQGYpBgnhhwP9sxV2qyMtL8SGFwqgIHaiH53FAe87
         Td96OmffSPdVL75PTZXystD1mxBeIBwfVDJZjwiEPaHETkC/0DYWTeP+1kivVZTi45ij
         bfC7PkLNOOJ/BA5fffr+QGOIXURhqPqZUK62fq7r8g9PyuKvRokqZvmFWGSUoC7LERTt
         aX7UXMknlJxdskDqa2ucbM5YrZr3UeHYUo7kshE1Kf3bs9fzkKlqLLNE7RYVW65YgqP4
         Uvtw==
X-Forwarded-Encrypted: i=1; AL+hErEMZuzDX1030HFQN9SCFrVVzLlRJj7fOetpJrPgM39y95pj90fvi9l+kn5he8eAJAsUt8gru6rnq0M=@lists.infradead.org
X-Gm-Message-State: APuU4Z8BRd6G2cCtrqBVfyG670vLYohgi6u95ABaFA+LXra3ULUUKOyM
	iiKGW4sBYW2dOr7HfG/kmUV0xEb572VC4GIjDI5ozZRJ4r6g4V0z80Xm
X-Gm-Gg: AZFdTZcMzn0tWhFdyPqysU4Hnbu7whD+1UdwBosduCOcXfknKkRx3Gq9pEeOV35Scqx
	4DbgvTuzov6G3EvhNU3W+al+xDryD9xwkIqXn0bck+4k4FcC5vR6ijU/5vD7eBkS1TmbrWKnwfI
	icQG4gzgPcpwwszfJFojQmW1yJydWww+40N6f0VBzzEPmjvT6vGFXmeCmnPJlaOMBKjQwNIkJtH
	Fss9ROEiydFEqZd7mqvquuJFabc7wGke3uPMPCIOncuAzJVxLwr3r/YPguHlXwQSQkf61Lt1vwr
	kROhfWGYvZz3SKm8XD7DudPrLfyyXFc0sqhY+FqEb+bQL1+XdlR77uVK5Qt27YTrTKpQ0Nk/3iy
	KqqSYWaCzwSl2OK+3TJL5+w3NliYFKYIWZ0yZUxZvrhmEMr9qo9pHKY6Om7Z0nBuuLSW6TvoCE+
	F+CHq5S6KdH4IcmsA8sPX6jkCl4YEFHHcVWffb6lRLUXyu9zS4EPNiRwdIAJK15QoTyDidp2kAU
	8N4JLB/Z0Lm9G1jV082olNcQ0kF3ZcbNZ8bq+pJQ+zGs47h8QiaLLBl0KHvbUe3+nK5Eu5z0kEh
	6QD/qZ23Z9bChnUoiuj/h8vl2ry8giKgTVQSmSNNnMXNWn8UaXXKE6vEqg4PP1i/YnipTrezHDA
	8Os5k4d56wvuL6tiqmu1i6Ise
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bc39e5d217mr28081225e9.5.1797156268790;
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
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
Subject: [RFC PATCH 03/22] dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power controller phandle
Date: Sun, 13 Dec 2026 10:04:02 +0000
Message-ID: <20261213100421.907799-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020430_794773_EBB26EAA 
X-CRM114-Status: GOOD (  10.88  )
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

On the T7, the secure firmware switches the power domains on and off,
but it does not touch the memory power-down bits of the domains. These
bits are in the power controller registers. While they stay set, the
memories of the HDMI transmitter are off, and the transmitter does not
work even with its power domain on.

Add an optional phandle to the power controller, so that the power
domain driver can switch these bits. Only the T7 accepts it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a28455910532 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -32,10 +32,28 @@ properties:
   "#power-domain-cells":
     const: 1
 
+  amlogic,pwrctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Power controller registers that hold the memory power-down bits of
+      the domains. The secure firmware switches the domains, but leaves
+      these bits to the kernel.
+
 required:
   - compatible
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: amlogic,t7-pwrc
+    then:
+      properties:
+        amlogic,pwrctrl: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
