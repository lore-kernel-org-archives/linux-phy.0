Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61087606A6A2
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fe0BnWT9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x+yVziRdL4xaEuBCsnaxM3Z0MHnSQv5clU5JXPZb5zI=; b=fe0BnWT9J9lXhuImPBhcUdfYng
	vZFPenK7MNeN96S5qSwU3McUrseQ8R3bKUckQLl4kFe/wEPstwo0S+KHk4iszp6CQvX8Mdg4QPMqu
	WHiPdaBub+fX7/RC1UZSNYkG9MVtjec9ziDAm/wVtCuM30fQqYX5vVzOOHIZPDms70ONxYurEOI64
	+3O8GSqDwaFhhZMEdaqXuRvmxgS9HiRJD3wY9uFwAhWbNCZkoKKDDgao5JL1PAMR0D8nXWFHEKKH1
	Dtw1OKeS0XQtGtxGR0JV25sIi8rBKLyL29bW3lFtkur8XUrZ6qdLwmZypIHlNXJGnyGl3Ht2g5pIM
	BG57+sPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSN-00000004Wfx-2YPE;
	Sun, 13 Dec 2026 10:05:27 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRg-00000004VXn-3FHQ
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:50 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc36889656so6758915e9.0
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156283; x=1797761083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
        b=E2X8gbTz/P9BdQidSRkMQJ4LxgxoQXbCoO9lQMytwF7PxyAAI2umggbiT/49N+h0s6
         qxzjIdOBSM7BhN3bTf6Zh65kHCZ8kvQqQqSIF8pSRz765M4om6WHCl0PH1wqxfe6BozJ
         v9CaEkwezmhdaesMTbNueLWxPLv/Vr6kqhCmhmvfAauvzg7f0tDgu/054u//FlNQOtpB
         0xM05jhLh3Qt174Br67+an+EsHk3NO5Du2qTXoFmFpWSD8s8o15KTHJyOlYAH6XK9Aou
         zaVqtzOwj5Yh5XquHiFZ53yr0bDwhgQzu61KhMZ+fyh7PTzMOqCfn86F1bU98vBA8hvO
         gkMg==
X-Forwarded-Encrypted: i=1; AL+hErEt61Sl6vYOyDRr9nRxd0uETkmXKcVuy/zPUxpsHofPx0JvxZthaFqmIS/nQB0SWbEmkXNouZBvPwU=@lists.infradead.org
X-Gm-Message-State: APuU4Z+7LhtTnxxXZHMEesUafJY+itH7iSok0waD2bKNNfjssC6krvbn
	9OUkMQnFg10zSkU7mJbJqeOOjrqzhfmGTvWIihMjG9z5Ndpo/YpGphgL
X-Gm-Gg: AZFdTZeyYKy26yIxXE9dEIQv0ihjUkWSDKFWnW0BgbIBlFEkaI4SsFZqXk4rw4T1taB
	kyYMz3J/rsUw02CO+AeMW0LFueNE1oVpoxnge0At//8AznPZeeIZoJfnPuNOS4obAuI4xuZ75qJ
	6NlebrSQoM9I5wi7qlbkDT1xnrn8EwGjngwaJm2GeCSWJCznsysycgRIP9sWufbmhBNqsNwRDLU
	4h1Y2mRTCrQ0jbmjADb2k6hTNIqrdmPErXCdr93Oi4+RonT9moRdlwoZk+DoSW9SRF+VgDy33BM
	G2GjwfCB2sb1e90bcmO7JqyVxZLamqxQnfQQdviebZnrCmL3NBzrx92rudrlaTHXK9a/BjznBTX
	Tmwn0/hEnWvcB25pV2lAlVGFLtgNp+p9kqQx2EMAcD29zo8gp5fLw66qrTtslxBWWct8FrXvqk3
	G0IWOVPiVS4rokhIB0Qc6DKH2BBdreKEOdscfxX/LNkRmZFD6C82bFG+wDsx1f9lBU59JbAKdin
	qYFanZ0ohr69HprVWOkLSeuy7wm86TOx9MMMBmuaz9aAaoAh5pfcC8iQz4dDiKZRG0sYUiNwADF
	zDuiGBuhtFbAmZTnFfKLfmU8dxKny/IVGcg2O8M1G8K9Q8xlIE54xSMtvOgIGyrG5Mb6HEVsZ/y
	+DfhlL9bFGqa+T4jANQ/oPGS+
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr51800545e9.29.1797156282899;
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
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
Subject: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video clocks of the peripheral clock controller
Date: Sun, 13 Dec 2026 10:04:15 +0000
Message-ID: <20261213100421.907799-17-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020444_916235_B9A89110 
X-CRM114-Status: UNSURE (   9.84  )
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

The peripheral clock controller node maps only part of the controller
registers, and it does not have the HDMI PLL as an input. The video
clock tree, the VPU clocks and the HDMI transmitter clocks are outside
that range, so the clock driver cannot provide them to the display.

Map the whole controller and add the HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bdc519a49aa2 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -268,7 +268,7 @@ apb4: bus@fe000000 {
 
 			clkc_periphs: clock-controller@0 {
 				compatible = "amlogic,t7-peripherals-clkc";
-				reg = <0x0 0x0 0x0 0x1c8>;
+				reg = <0x0 0x0 0x0 0x208>;
 				#clock-cells = <1>;
 				clocks = <&xtal>,
 					 <&scmi_clk CLKID_SYS_CLK>,
@@ -284,7 +284,11 @@ clkc_periphs: clock-controller@0 {
 					 <&gp1 CLKID_GP1_PLL>,
 					 <&mpll CLKID_MPLL1>,
 					 <&mpll CLKID_MPLL2>,
-					 <&mpll CLKID_MPLL3>;
+					 <&mpll CLKID_MPLL3>,
+					 <0>,
+					 <0>,
+					 <0>,
+					 <&hdmi CLKID_HDMI_PLL>;
 				clock-names = "xtal",
 					      "sys",
 					      "fix",
@@ -299,7 +303,11 @@ clkc_periphs: clock-controller@0 {
 					      "gp1",
 					      "mpll1",
 					      "mpll2",
-					      "mpll3";
+					      "mpll3",
+					      "ext_rmii",
+					      "vid_pll0",
+					      "ext_rtc",
+					      "hdmi_pll";
 			};
 
 			reset: reset-controller@2000 {
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
