Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AFE606A322
	for <linux-phy@archiver.kernel.org>; Sat,  5 Dec 2026 15:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BE6GT4P9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=ZIb+T0qo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n1gM4aV6BrJ6j+XAcKQ8q6SInJJ/WkF6B+sUYOBr0rE=; b=BE6GT4P9NuzuIkW2bd9ZOzpE2U
	DFguxbqCxs1lEbf7XBaJCK6j1nbXGyHh8P67ZJZyWQKLBncPoUgl1y6ZiYo3BbxqN4boctoGaN5Fa
	IpnHxkghrP8tCtZaLe0gIif5ICkGA6+oSGxfOgggunIL1zaX8sKKO7iHqYEfarhvtGpQ7a2hkRwvB
	4PzgbewEjH7LY2YzXcJDnWiwCXNj+q8H4wpks90+sv5527kNCqhZgXCZHlpVY+zbkoACAn+ca7Vb4
	VT3tsafp9YPR1BIad2JPMKn92JkD4uT3VFEacpALasNdv6np4TPz4iuAOnGYzd1+2e1N758pko9TD
	VpGAjzlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrST-00000002Zkx-19nx;
	Sat, 05 Dec 2026 15:13:53 +0000
Received: from out-243.mta1.migadu.com ([2001:41d0:203:375::f3] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrSP-00000002Zjb-2928
	for linux-phy@lists.infradead.org;
	Sat, 05 Dec 2026 15:13:52 +0000
X-Envelope-To: linux-phy@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Ubxs3QCk06CjWQ0wPUVYzljx8W5MGPzReteclOU6Jb8=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483626; v=1; x=1797088426;
 b=ZIb+T0qou1rOelq5jcBv3NLLDYWEd51zPJ6OsSY3h+PatmnGZmKXMUi9iZxO7CQ77OkFvwPe
 LUSDCPYvJ4x/Cg3e/fcynlML+da0ASgFblSZNNwX+qNyJK8CT0s0YCS6lf02iBv3dxNY7NhVZuz
 +1XH1O2pyxqPfA74KrMZ6RWKJ+Zg8lCyyr+UeN1MJqApQJe1QefXgwkcWYzGk+8dxaUlGeWH/+u
 nO09YNEWEDd8O0MaL7LjUlIsB+nyXXHSfknJ+bciaWYiL2vDDYOETsxX9iyQw20tx7yfRMykAej
 cVJ/vxr3VPsrMkxfs0qYqYEuuxrjcsNgTQdjOVSNQGzfQ==
X-Envelope-To: linux-phy@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9d7478db39c02602;
	Sat, 05 Dec 2026 15:13:45 +0000
X-Mizu-Trace-ID: 9d7478db39c02602
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org
Subject: [RFC PATCH v2 0/3] drm/meson: add HDMI support for GXLX2
Date: Sun,  6 Dec 2026 00:13:14 +0900
Message-ID: <20261205151317.4017910-1-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_071349_706079_220289BE 
X-CRM114-Status: UNSURE (   6.16  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil and Ronald,

Following Neil's rebase request, I ported the July GXLX2 HDMI RFC to
Ronald's v6 HDMI TX PHY series [1]. GXLX2 (S905L3) combines a GXL-like
display pipeline with a directly mapped HDMI controller and TOP block.

Changes since the July RFC [2]:
- Describe the GXLX2 HHI PHY provider alongside the HDMI TX binding.
- Move the PHY rate table and provider matching into the dedicated PHY
  and HHI drivers. Keep the DRM changes focused on controller access.

I built and booted this stack on a FiberHome HG680-LC with a local board
DT. The binding and board DTB checks passed. The HDMI console worked at
1080p60. XFCE worked at 1080p75 and at 2560x1440 at both 59.95 and
74.97 Hz. The latter mode has a 304.250 MHz pixel clock and exercises
the GXLX2-specific 297 MHz PHY table entry. At 1440p59.95 I also heard
both channels over HDMI with 48 kHz, 16-bit ALSA playback. 4K output
remains unverified on this stack.

To reproduce the tested stack, start at linux-next commit
6d582d78fad9d828e575ca0cdcff8ea47a77220b, apply Ronald's v6 [1] and
the independent DW-HDMI regmap range fix [3], then apply this series.

[1] https://lore.kernel.org/all/20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr/
[2] https://lore.kernel.org/all/20260718111527.119231-1-zinan@mieulab.com/
[3] https://lore.kernel.org/all/20260718090710.70534-1-zinan@mieulab.com/

Thanks,
Zinan

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
