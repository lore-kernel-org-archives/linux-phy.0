Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82634606A686
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HcziPcfr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GhaZwUW/QI8PfaQJbH3No0e3Tb2laDYs4DDJuugoUIQ=; b=HcziPcfra3fLDFAJ2Qvk4zhPnq
	K4B7OPUSmYvRJ/4erAcTc5pVe7q0Zf23EPyAshX8o6pZmIYhiQVUKxvKc9O5HDuRQO3lOyaThEA5g
	QndPaL3oPtfnTNe6TKAPbVtOdpm9WqGPakFqwR+yEEKFJ/PvYuqDx7ShgBlFdy2/VF/wF+5N8YxoP
	63g9wMYuagb/ZYFLIJWbp/QyZrwPmX6rr6R89awHjTeVCNupkitc3YE7cwoRuFNxQsWuFVlTIHUUC
	R8lscEHNx8p4zMlmLeqlq4LftWv+3vhPMOZRDs3PvUyzguvuyufzeqGR3kzWlBe86NtK1liL93szT
	mWjFN+6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSh-00000004XJP-0XaT;
	Sun, 13 Dec 2026 10:05:47 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRk-00000004Vhq-2ttb
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:54 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso18829715e9.0
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156287; x=1797761087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=woYyYXQFGRQQiofBgU/4Lhdg2GyilRIAvqN+VwTiBB8jy3k6FAVg+c7x7FrV0Is/4p
         4Q6C9KNPovnIh/WAoN8O5USgkPWiI0ODBpv1a64VxZuAsm9sGo3OAgcfQoy0tazgKwai
         BkIM9nQ4OC+EYRg65QfFNrVi6Kk6ZzsqLBjwR5rIb/0Zb8lNwtm+2W62cAGD4b7RlhWQ
         dckG8kFUXE3mWAv4wY7JzBBYoo3h6u8bkAZ9qOedbQvxLsM+bQ7RqW8Wv6CMeNMRY95y
         Gmg5S1mxOQm3z/Nfh4PO8hzNsxrcG9A/Ht6xNh0F8TVDP0symc44lKab3k3tGt8XVvoa
         mLiw==
X-Forwarded-Encrypted: i=1; AL+hErF5664iJu1d+XFPFYKNVwBrumc1FRLFU71yPwzNnwqDvXtcnZYvHY4WnyKdNnPaHIqKvKOKwpZy7+I=@lists.infradead.org
X-Gm-Message-State: APuU4Z8rLCkQqhPg0PBr3p/yt/qZhhIkgpZ7akabGb04YqRnfF04DXAb
	CYqp6w+9cepOZz5Zcs4NRarPrUPKZNnJ3DyjNqL5uGBbmPUMwTwyqu/h
X-Gm-Gg: AZFdTZcDNtoUXK9xehovJnhFE9xqs4c4Ssy/loOaO4FuDywHiXqlOG3KWs4oD7FmdVX
	skFchxntw6sh1thztHE+MhZkYNlSI1nGqrGZeEielNGHamhDIvlWcXXE5zIojzNiHvRxv7FIJi2
	24HhUSMeterMajTdIaiVQ63dZ4d7KmrbSjiCUo8wgzUDM1aedJQRSrUDVqJ3GIxGzko9Ws8QSyX
	D0jXCHflpK7tQP1VzolkQXXC2ubkrhm6kEO+7KqwGVpyXfvBkCfEUXPbQZF+myFYsz5xVw+o0j9
	v74q6B1O3Gx1t1eGLBwC3VYje+Z8dIo4dWWGYpTJ0sfT1GSPwRGlWg33gqT2FhGeTU9qdmeL/ux
	28gY+GZbKbPIKdam+v4S18NvoPWN/oFuouyRZRsYD7lHOH9DxU9t755A6WOn9giBrlgSjiX4c/8
	iQV9+J2dgJI/o9CgXw3p6bB2YAL1zOLWrI6GuR14n00fhq8d3oi7kxBk22BYwnHJLpu3QIIBdSf
	BPf9OycEWyPSHa8A51CC5QhzO6lisrF0p31M0Av+PmHalhrt/ULVnrdFiFSgoC8LTfkVeLwL3tm
	2xpBxL1G4TM/js41rWaAxbZxQwHd9pDgQneOkA2pQHvDV1BAd4GYKCigQynZqcohVqWqqBosDfd
	lVaDBHisih8wQaCgEafcDiID9
X-Received: by 2002:a05:600c:4513:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc368de066mr57707975e9.31.1797156286957;
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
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
Subject: [RFC PATCH 20/22] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Sun, 13 Dec 2026 10:04:19 +0000
Message-ID: <20261213100421.907799-21-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020448_781507_A5986FFF 
X-CRM114-Status: UNSURE (   8.97  )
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

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
