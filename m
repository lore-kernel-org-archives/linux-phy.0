Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B04D606A32F
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=drNYR4b/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=lbuNpb7n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/7BLaVt5APy4iXyhDkvgLh2pqBCoGyzWOo+2mJVj0CE=; b=drNYR4b/ke+dvE4eALJ49sWbZc
	cTqQ4XbkYQX246zJ6KoG3dVs1y6Z+U/wyMk7AC6wI/n2OHenIqrWhZRFIbrnDjr90hDbF2u/wSS65
	f6QZV+q06GcLT+TnFDO0lezn/V6BIbn1c0nUeLJjxu2DUhOCEbVFTG7T86EtI3JJv9q73AVMUvH3D
	Lnl4IftKM+GBBgZgntF317gaLGDXzmLBim91nGbQsa2xarK+2X1bDHNrQy8ZtfkNqOjvt3yQoENDL
	j4rJkn1KzF+XcfA+7hf/qWLltkSq3xGAsIIhMfJ26EXVydXUPSpbbA++H4ZDqBME8ZSMT/Wrf1TxG
	ILY4wqow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgT9-00000004Xs1-3I5p;
	Sun, 13 Dec 2026 10:06:15 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgS2-00000004W7V-2MwJ
	for linux-phy@bombadil.infradead.org;
	Sun, 13 Dec 2026 10:05:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=; b=lbuNpb7n0Hu4G299O+akzqeltX
	0xTEKNnbOMmLPxNHkVwqypEtFKTTSzAYX0OZDLZpox7AvtF1/dopKdFqnnE+BF9DDBdQE6PWWaYST
	hViWmcExiAcAvIcPZHktbwP5g0VfLAxZj9xJwE109C4VDNB7FoM9AR7ha6NhR7xteSRX/efaXRRfy
	I6hk2rFOadETa3DKrmX7ziXzRQja2HAIIaIwv6eN4GqLmcjxQwrQuA9r8hVk0WmD6PcFpYNhiPNnO
	5loyQpx5itIOg0FGe78dRKI8clTa0VZFjRVMVczQjLO0Y7dmyC9HI3f5phX2SVARX1VE9t77fumz/
	1nk+ltyQ==;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRq-00000003qhB-3Skd
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:59 +0000
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc36c77c23so4488925e9.1
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156286; x=1797761086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
        b=YbiJ9jVhK7Fepbd5eYmsnE77JhPRWYo6ZnhVidJGC0G7IgqiFe4UuOatU/wVQrmRX1
         olZ3dfC27JFOEhCRJsiZlcDryhcqwmKcfO2bAw59C6Xugiei2/cMt1PNnD3NzL1cMQqP
         UsQcUIuKlxhb3qO7AYW6q2bfzBiBLd5wJEqbphSC+fOALiWaLPz1JI1P1OeY5DKX16Co
         tr1y3h9RlSs9bB12pJPBaeAUM6VaZRUWbPCiTP/Y/jXvMmTi/yrMQsmVL/hUAyqFyJWV
         S4mXLEE2qy4EzPSD1hNtz4Nvs8wqIt7UTXVXTCvwZhhzPM4LRsx1nCOF9CQC0H7Y1dDk
         3Xqw==
X-Forwarded-Encrypted: i=1; AL+hErEPXZMlGBcn5WlORYxgVYz17r6ujUJI561ymEvUiBRDPLzsEGU/MIKaPZ14p7J/eoeYLUtm4swzJtw=@lists.infradead.org
X-Gm-Message-State: APuU4Z/MQ7SBQ3SmDsWTzsQwG3wesam1UY0mVBJHyN4votspI9oK+3Qg
	to0K/JeJ0/KNzaboKAc8TLSjXe4CmVToFc3nNPn4sLWFmb4oQkNBH+uJ
X-Gm-Gg: AZFdTZfozmVC/GMG6ysSivIAenxN+911+Tn3Ajdq/pJwas1ddCmd0ZNLJPzA+QMwKw1
	nxQIf9K1CE/EAG/KKeBX7AkaLUF6DEiFNr1quvLYqNgN6gJI/hy2AUNpYr1vObl7Hz7THPnMLHa
	lQe91/ofndVr1c3vxZS6u/e3t5pkbwTfwnMcFspL0ptbMm507mceDUfAjMbf5Z+Vbptq+OGmnUZ
	kCouAR4kgKb/Xf9QaaKHVs53tDnDWoJ65bZ1bqHo0jV2of6SYoLcByf9lk9F58vsHTsftnltVqy
	H6Mxpf9B5pvHGba4H8wZHHQ4nKNzyonnEgwqMM71kAHIbpZn+UVDyxb45r+T0KXk4vTJ0adVJKs
	0TDBK6C2qjLmG2tFLwbqQfiKc2L89EWCpDwH6Jcw0spoybQFdzedEOPtaWkwZMEnSLJlCvD+Ga+
	nmVyoXU9lkevaHw356t1cZlcugMsqHjXHxBcMXwJjqnoO2OyvkB/r4B7fvU0dDR25K+Yggz+o43
	r9Js+ry/mPp6RgfAVrt//7fw2c11k7WKgM4m4xXyTPLAz/CFwXuZTLB8YhnpJaA+T6GnXT5nxpL
	k1ScA0H5RmnceGoUZrA2KjgonZBinL7osGpME1j4pqbpNillFYno4I2cD0IVIgGHDOQFn+CNAIa
	EqEAnuaX3W1ftu3kpVIoQN+p+
X-Received: by 2002:a05:600c:5397:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bc9068fde4mr24910885e9.19.1797156285892;
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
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
Subject: [RFC PATCH 19/22] arm64: defconfig: enable the Amlogic T7 display driver
Date: Sun, 13 Dec 2026 10:04:18 +0000
Message-ID: <20261213100421.907799-20-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_100457_987549_3AC8F936 
X-CRM114-Status: UNSURE (   9.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.9 (/)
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

Build the T7 VPU and HDMI TX driver and its HDMI TX PHY driver as
modules, for the HDMI output of the Khadas VIM4.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..ab5d84911fd3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1027,6 +1027,7 @@ CONFIG_DRM_MEDIATEK_DP=m
 CONFIG_DRM_MEDIATEK_HDMI=m
 CONFIG_DRM_MEDIATEK_HDMI_V2=m
 CONFIG_DRM_MESON=m
+CONFIG_DRM_MESON_T7=m
 CONFIG_DRM_MSM=m
 CONFIG_DRM_MXSFB=m
 CONFIG_DRM_IMX_LCDIF=m
@@ -1654,6 +1655,7 @@ CONFIG_PHY_NXP_PTN3222=m
 CONFIG_PHY_SNPS_EUSB2=m
 CONFIG_PHY_XGENE=y
 CONFIG_PHY_SUN4I_USB=y
+CONFIG_PHY_MESON_T7_HDMI_TX=m
 CONFIG_PHY_CADENCE_TORRENT=m
 CONFIG_PHY_CADENCE_DPHY=m
 CONFIG_PHY_CADENCE_DPHY_RX=m
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
