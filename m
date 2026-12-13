Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9415F606A699
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yJoWa5/e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CE1+LXfsQz/3IVAl4Nd8br+6ckQQ8NuwUi06hSZi+cY=; b=yJoWa5/eeQB/auyq1QMuWzoDxY
	viZ/FnRibLhsBwBI2UcYcCWWJCHpOlGPKJ7kMJiyDceLk87z1mKqGXlQ4qM/cy11SGOOl7d1glk5U
	5/6iBnFY8mmIbPc3wX2DInwGLnXrjx5jWQKlDh5GsJKGVYrMPn+iM3KOlXVnBsqHAWEjYPGY4Ia92
	N0jd9rWRc+xMyNIzRLnWO7H+vpwJARo0CB0ryOqiqMlL8Yoi5kZFkGa44yC/hOAK1hxX6jJK+ORIm
	9AMSBvhrNiAR2TnVJI/ILqGqgBujP32iDLjlKAGCuMfd0/PfqttFpXPxPiKbiL6RA95whdZnLXrmb
	ikmwa4Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgST-00000004Wvi-3aGG;
	Sun, 13 Dec 2026 10:05:33 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRi-00000004Vcn-3Y2v
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:53 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so27726865e9.1
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156285; x=1797761085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
        b=XyvPYceX4qndlIXAfYYlmxgBS75BcC3d4NeQOh85l842LzsS8Tr+5eUFSQR+YD7d55
         RhQtYg+t4Qmxd0LB0M4WkUNil+qcKgv70sPH9dgL9PHOm2JQztmlQtFv6deaPB8I8E7B
         eaULp6KEVuzyGnocJzY19TURSvAd42PljAbLPBnBDJZ7kDH1TldtMGgSJ8BXPtK7OZqN
         HICY7pOOJcB1UzGoY8DZ44r0sOMALgclGgsapaKSjDF9ybGCpc/4KZHVQLGHdtivhlk1
         3G+jhxhCfOAN56q/tNgTokAgTgII2S+5o1K4dH1dEPTPDXAihNW2V6vnAvmVifiWCH6X
         gb+A==
X-Forwarded-Encrypted: i=1; AL+hErG7EsosraswIGJKojulfOmLqhroELsIB7JUEz1TQdlZo+XOHu1DVLyGCYPXQNy6uS/E0YxYcZNW+RE=@lists.infradead.org
X-Gm-Message-State: APuU4Z/Un0FcLnKgRWCl8jN6yrDmvlgl/GdXQpUcuo4cDjCkcETQCQ4a
	wcqeif+XuMsnSogGjLPdmcxw/OmpeZe+VmYaptG3TxgkciCT/KThSa2F
X-Gm-Gg: AZFdTZdvyqB3R4qabEa+s5KDl4i9BLVb4iD0GaYlRkais59cB8qqkOa2gB9HzKSUwAN
	f3k3xl7m8v7JcfN6tKk9Sbou/wafMrRcux8Wy82qFom8qeSKMF7Ul+L75zzhxRr84b4j5ve9uz4
	bkGP15cvv519rfSqHOMSERY8Kn2MAoVleccgs7jjwbTPNgCs/CqDLStZ9cVzL2ywVcs59vhmbew
	wq2WVfFHglLwZOIPbbwBe9kuFTowpGp3IN30mFvnKczx/9nNJGh0aBR/6g/RhBc6XmhuF2ETxqO
	wVKkrmxGF2W9oLVgoFP0AyqZ8c7S8OYlM47glYtGd5j/X0OGz2XJPqRzphNoaqYGHlzixrNOuPv
	bIWvceFmHfBD+g/JV1aaXGAfM41MdzyuacjVYS/R883Pl13FmFd67dHlLkvGdFNEaFKppWWxfgD
	OJgzDF0pe8m7fbHMeQhDNbjfECtFInkBYvBTb1BRxCRJD9cnoddfhF2O73USqTvLzyaD3aVoafR
	9IRgt9QfsGivNgcolrJtkCcSF1I0j3Nui7KskceIxl+arVioIfqJRdX7/pP00ohAmEJy1rLcfOH
	0AzSUJub70YH0mTT8Opf2nofJy/wwIlRmUm0w0TlRNnWrPj8bxhdf4TgKAgg6BZtzJ1ewT7TcgP
	Ox81qqn22aX1jjGd3/NmX1aOd
X-Received: by 2002:a05:600c:3b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bc368d1299mr57301385e9.32.1797156284932;
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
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
Subject: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
Date: Sun, 13 Dec 2026 10:04:17 +0000
Message-ID: <20261213100421.907799-19-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020447_065615_E4EAD4BB 
X-CRM114-Status: UNSURE (   8.78  )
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

Enable the HDMI output. The display allocates its buffers from CMA,
and the default 32 MB is not enough for a desktop, so reserve 256 MB.
Keep the pool below 4 GB, where the default CMA area also is, so that
devices with 32-bit DMA masks can still use it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7409f3b51d89 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,15 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			size = <0x0 0x10000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+			linux,cma-default;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -475,6 +484,10 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&vpu_hdmi {
+	status = "okay";
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
