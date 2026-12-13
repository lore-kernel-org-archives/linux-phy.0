Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1133C606A689
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eBw8REAG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N8qoOuAs3tPLtQiAlZ8YGNq9Vsm3HAVSu7q0ph3o3y8=; b=eBw8REAGYes+4XWx71KUWUGDsc
	zI0Tc3TOCnv/sP5iBrn96p1JWfM9i338PtfnvYvilktvJqT0tgGM+Dp4b8EMrtZZCKkywqY+R6yzt
	9wlAIYhWE/ZHHOH2wlho/VSBhQ5Mh4PEOpvjKzKh4GRBmnHgXyHBeZImqu3UUyqVACkWXtSucNwIe
	1xs3r1crY//BZjpxw3S+G7s56O0jZt0ph/1+RQL1b6FPuzXGmkt9kDrKbLC03olNV2Otqp0SIqRWj
	0CWsUsRIdz1XyEXClNLh64xuczW8R8yp7acmhcKmK1tEIVSwNkiq+/MJhuS3ZHM7/VhrNIcJ1BbZf
	D8eITAew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhm-00000004gnv-2xyS;
	Sun, 13 Dec 2026 11:25:26 +0000
Received: from mail-wr1-f44.google.com ([209.85.221.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhc-00000004gTx-1DsU
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:18 +0000
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso1772029f8f.1
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 03:25:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
        b=AKjyAOaXnoYzfqCf8oO4INyyq7/cb2CsGO6z36UMDgH6lvokrcUmtYq++w3wxPB3qt
         kzYw/96V7EOy/oHDxjXBhm023BMwmNmvsIM9Bm1PevWIbGUY0SUTMHD7Jm1yXNJpkQbT
         /FetgBbmudiVLWPBIf3mVaAGYi5w+xi7c9KhFfsIkqfEVkGFTyck04PM61LJ+LaLL2bM
         5Qd5l3Zbe4b2H67Vp1uQ43a+js9wWWFKTcYWSTDw+M0l9sXdrWbLoqu5Xcjo741t5udt
         YyiD2roFLSXvxydw6mLNgSNzo+EiPa+6wR0k8OJ07fvun5f0pPR5QzUJ/PeL68N4PbwM
         TxbQ==
X-Forwarded-Encrypted: i=1; AL+hErHZxCie1HQWkqeoke4pdWHOtsHQyrLvXZX22MkKE8oOZJX3yqvWie/te0HSzNmck98iQ2i61Apoqjs=@lists.infradead.org
X-Gm-Message-State: AB4q+uF67k22JvboUnXV9ivHRNILdwmScbTyk8y6weVEGGMa+pFWibOB
	SArxX98FcnGoZ/P3GUrz1aF6RsxTCvrTPgMh5bf32KgFAfe5/rLX0DWS
X-Gm-Gg: AZFdTZcVysHfJ8TE+6LvbOkPfJQSnx2HQmNZqYQo03Z4l8tZ5JKufX9aUxdU2D16WqF
	Pzxc/7eeb5MIyTOYFQp1kq+P6kN+hbJFxPakOjsj8mYj2PwA2WXv+T8kk7yRP994XPBfxx7Yj8g
	BI55Yf7t/hnNNIWT3AM5+1cF3ZIKMt4qh+Lzvo5Nfpyy0VtJODeVpACXRepMiicAO3ZsntzUQ6t
	tUP0Cuv1N/Bphn4Lq3nNMxQgUFmVR83DdDMj/g8xED6ZFnTsim9OwxokqJyBKr6SMnuot5UjPqY
	JtYFPk+LuScV9gtKeg5mWRAjOn7F0XFi4zrnjOr5hGMfrFh63B3ZZsBNwi1ai5D8NOLs1kvM0O/
	hZCFBn/i2xPGFDsnqtYCy87iBBF69gXYaXDgvcwlvS2hjLg+FdnBVkL4rg1r0yOpQnzKKTR6v6M
	YtuCs0kS6pCqUtC2NMRxTbk6m6yhHzgltWZUvuXW/7sGu2gwAhlDj2p70Q7tBVib1UrU7hmdR3m
	oYKOJnuqHJsbhWGyhzGW8T2d019zvADvSYb88J5jct6J01+qG+ztG2n5u7bhm1ivFlPner6UBiF
	R1RIM2L3oXs/5lzgdSvqyWCFFGs/ivuYXHjy5g58Jau3Y+Y6B8wmrw9Nyehcz0FYpMC3pGgkOZO
	8jSFyxYZ6RwzQ3l/q2Nywb4z+
X-Received: by 2002:a05:6000:240a:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4e55532f2a1mr5186740f8f.1.1797161114622;
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 04/10] usb: host: xhci-plat: add Amlogic T7 support
Date: Sun, 13 Dec 2026 11:25:03 +0000
Message-ID: <20261213112510.961141-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032516_381386_1AD55836 
X-CRM114-Status: GOOD (  11.71  )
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

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

The power domain of the controller can be switched off in system
suspend, so the controller state is lost. Reset the controller on
resume instead of trying to restore that state.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..15725e5e8322 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT | XHCI_RESET_ON_RESUME,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
 	}, {
 		.compatible = "brcm,bcm7445-xhci",
 		.data = &xhci_plat_brcm,
+	}, {
+		.compatible = "amlogic,t7-usb",
+		.data = &xhci_plat_amlogic_t7,
 	},
 	{},
 };
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
