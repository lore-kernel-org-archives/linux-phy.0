Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F1B606A6B8
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PPK/3rWT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ptXTfShG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZdBM0YLfByAzgHSw1wV79dj9WpMFgFH3qHwu9bmGTmE=; b=PPK/3rWTDs1tz3QpnBoU0qMR5R
	hRO9uurWfWVo0l4d+hHuixJeK86+TylKdO3ANum24UZsoEdXQ5yQ31f67B2Q0aMDoXAnMPOsc9bQT
	53WroUj13N/nQ3pXml2Iaj/exkVIcZsMg0xQzeM10Gx2N3hBIZDO06uLyO511JeBPtO7VdW7LMBaA
	+0bykG928D4hGtjMab+hIemoOY51pIIpb/GwoiHBJgJvQ5KdmK83tWMfibNYG7wYFWaRk0GEaSjDH
	ToR/l1EVbzADOnV5o59x2+LYLNPQfpohmE+UYL/TDegqWt5rGUOjosndfvkDuk6Bd2w4Otrcrafn8
	Gb/OUXCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgT9-00000004Xrb-2e7k;
	Sun, 13 Dec 2026 10:06:15 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRv-00000004VtI-0FYC
	for linux-phy@bombadil.infradead.org;
	Sun, 13 Dec 2026 10:04:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=; b=ptXTfShGf6AZt3Y0PyUthUR3HZ
	2Qfs8V8hA+7APSI974A1s0NAX7R/OM3VLTAJHsZgnMBw1GsKfIrCGrIkf77YSWMov3qon4pVUfwu7
	21aoBduUCTfmggE2b5zGtfYjRxdxLK3p0ijLjHt/svtcZPxZ9IeIa00qBRksuIODTkqexKY4Ii7eq
	NFHklHJ27Kesy9IyAIO9dfsf22XXcOdDsOLe52nQ0EBBIRGpxvJZ9nlyN1Nkf2FuT6rvsyyuhstHu
	zQojaYhl2AinGtn6HH/jZU0uutP/UZXAnvvgZNihskomM42oKifSKXSASjNdyUBzSP86Sgpz00igt
	k35xBI6Q==;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRm-00000001VQD-1Q2O
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:54 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so27727205e9.1
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156289; x=1797761089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
        b=GcP00xjjzPjzxmAPE3gv/jtv3D0VXCnTz/5rXwWGGMak6aBSTgPGDWro5rc86a6Lij
         zlO6btd7g9ClD0+SkP10krzQQ/LbegIc8Lujb7ukpFVIJ1Y0ulzjjo3molN3XDdJgPAV
         q9lTiICp3J94uH20TTpkqmW/N+bgPkYQbZGwd8a/evY7GHgZ0gfxb4doM/1SKYHEPFNu
         aWJSPNd3Z765ii5a8yA4PnbrP6H0tAEOQ6mss03f1FEEeAbTvTohs4WBPoVh3lrMeAs+
         55uAae2pqFkXulZXDO6G8jFvJMJqNDMaDIx9d/eHp039yQUmiV6kfAgNJueMr//FqIns
         1ukg==
X-Forwarded-Encrypted: i=1; AL+hErE8EbFeoNBxXcE1mGLnAutw7WZ+DUoRxgdShz19Jy33hwOl72fseu76DU8DsHkYyu+uyeeQ9ZqYL4M=@lists.infradead.org
X-Gm-Message-State: APuU4Z8Hx7wK9euHRBv29WxZZfMi9yiMskVPNKdBY5ZcSb4zfpkhd8mN
	DQbaym1sBNt6fWJdR+MA+BBdvK2HG9oQPGz3ff14p5yUcO90PUtszOk4
X-Gm-Gg: AZFdTZdfdtydrVyctMpBeCZ/o3e7QByeSWh73Rt209YMkm+U2dCKi+/D9J6jdeB1htV
	fGfVFPvfTWafXJ33zhOGnZpdzg9PPk8R8mANqwpyw96O8mNTmnb0xm79Zb+0qWGxV7BK62h8y4L
	v6QrUa5GLWmPwRfvaIUERWeTh5iUm66ssG0bF21uYsBoA87j8y2au64ogUp11s6mwc/SpZXjKmh
	2aYvtE+d8hvIj/7VeZD/G2E+UZGxp69Wwtxnsew+0lfrjPD4+R1ZnD9lSbC3IvmJIF0NGMnbS0j
	qYK8lBgW7mSXlpvL547vItWbh6lGNKL2Ail5smiByPUGTWOdfaWTK26nSLIV1ldAIjgVVKPqOIS
	QAeh/IFI/wMWixBljWGqZnuPjvI2Q0Clpls9U5yR4uF1Yzz/JvTSbbMuKgrjso0h8naneIMtpyE
	vW75ngo29h5Kk5J2hXzFwXHgMpFLQBs6e7IZHCjSGCBkUrPgLHJ5JbFLBH627gBbpZnG2AZTq2b
	zIVwaBLyvvBpEa2arfklZmTREhJSiFZmLmRvSXfXoDSpdOUX2m13Xeeiu8LUQLtmGuqCIjMGyuV
	dxNBoLj1sPgcqTsuMJqMasPyh8OZg/RC0tB+J6UbMRtBUAY7O/rdtakc9X3j54fXolrGc6iE/Nx
	8f94mJACx1CAXXVl2ES9urN4/Dy49zPRm14wmNYV2FljkNQ==
X-Received: by 2002:a05:600c:470d:b0:4bc:2b82:cf2c with SMTP id 5b1f17b1804b1-4bc368c8ddcmr55293805e9.28.1797156289052;
        Sun, 13 Dec 2026 02:04:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:48 -0800 (PST)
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
Subject: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Sun, 13 Dec 2026 10:04:21 +0000
Message-ID: <20261213100421.907799-23-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_100450_445289_9650803E 
X-CRM114-Status: UNSURE (   7.71  )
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

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 7409f3b51d89..f69a3158c4d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -299,6 +299,11 @@ map {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &gpu_thermal {
 	trips {
 		gpu_active: gpu-active {
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
