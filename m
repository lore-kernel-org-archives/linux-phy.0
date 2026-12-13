Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2CF60A5BDD
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kpo6d6T6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+r29VtLF+zz1AdF5FVWAXgADDhXm+81LikKARHxrCzw=; b=kpo6d6T6ByeY1Ejv/lGTO+F9tM
	MNBAceYDqv/Dh60cWcAJOyhtPb5Uc1xpLKkxXtOueDhCUISv4126Za5oWxhplT3nX52Cs1x1PNDfm
	P4G6p6KgYM4EjCyKUGpP0LnB5L3Nu4Sq8nSqz0G4bOJWxR9eDZXKrHgr7UxUdbxIyjR4h76fmodKU
	15TswrMqpTv9Lhl4RNzj7YAiLDUaWIgnudrNMpB7F1Y9jZPQqCsVTMAoLGNoHI0zvEdvUbIXXmd94
	rZvODc3JNJR4rtaBrj7JJ01BnghsEXL1k81IRwSIB+x9xw7+/nv+xTskpBSdnjEhChJTmELcGvgLT
	0NwrEqhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRZ-00000004VNI-2OFA;
	Sun, 13 Dec 2026 10:04:37 +0000
Received: from mail-wr1-f45.google.com ([209.85.221.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRQ-00000004VAM-3Ksz
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:31 +0000
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1464847f8f.0
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156267; x=1797761067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
        b=LRav/u5GLtSIFquXPuJh9unQRkCV6onGxoahcTinfpPeBWjCyBjYBVvxjEFVTF0WU4
         ONkD9KpIHDyXG3sE+9tFsT7ozEkjxc9MhYbqjCbKuMoImMrpFSbD5EJU1dM/LBFRppjA
         EYhnPYZs5pG2Ws7P/nFaXSrk12VJquwOh+b/wR/Odunf5aqx3pzCcPP8oBJYK6vAaCah
         ENRN0IVbWfFnPNA4fE2RBSO+szgUbkcQIMA3ZCJHUfRfLIoW++/veN5sdnqXASeKL0FH
         HjbCz9k5scZZ+UBeeqU365nTOXJJLHSpQZX8go/d2B+GKRx4hmDhBFx8dFidNLXq8vNN
         Mn0A==
X-Forwarded-Encrypted: i=1; AL+hErFCsywEWyJssjWIWJQ8LCNK4HL84bkJY7NPNBuOuE85PlAH/n2X6azNMtGZ+DhL75DUsi0MVlL8MKw=@lists.infradead.org
X-Gm-Message-State: APuU4Z86mjkrVb1zABR0tW5/M1adEWjkjFg2PrCJDAl8sgdFqf83DhQh
	7iPeTB/4epaXy1euRR87kUUAw4sjifR9zUZMrhtIb1YnZjG4qEfL1sL8
X-Gm-Gg: AZFdTZfx7vN6Mo5vNpdMBO/ge6jl+pGoxL7OEjBTAQYv7fw2PwwBvUTQZPJ28M4EIOC
	/uVN8qXqPglaXwaaxxddiEurPK0gdl55CSCH49CToD4WA6cr5+lsKWblfFby2XKu63X2VrUw8/c
	/pcOa02a4a+PnD4GqxYD7dHBG77iTkgXODWr1mlKGwoCra26Fa0ETedt7GwB6KbpPsK46ugOMrY
	vrA1qbsGh6uBemVsYlIkQqFb8ZXw0GBAozSHPB8DTHMDXuPgUoEqZq6QvLOJiAsFHW3ydm/ZCpn
	qQCLUnHE+idxNAP7NXlmclGFCSgb2/+en3qiEDU0PMeULWc8uXlOFzn1utoOXn3kBg100ZcDg7m
	OQM5dToGDkGvJjp7UUabRNvosz61lPtr76DoOpINeOxhm4Getwoyx8CSSnHs/qYExDArNMk4zAQ
	kqKbkIyxnxMnrbBc7KwFWG5w/y4+FkkqRNGvPAE+JJIRJ3c9H3tiK5wLmAbXP9rcZRR8ORGgz12
	55UYVrDpIYptyOzguSHamfrLntFHn8GuSXmZDk/ZYnNr57oJ5xn2XLRPRN9qFMgktnuOM7kZxBf
	vrAjKeOfL8HDA48mheQB4K0b8mc1bSIlGBrOaqo5r2MPkdLamXxjANKivm6ZbnQenhMGdNkCH4K
	Unl3EQhf25hG0oeErwMSFTr7Z
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc368a49a1mr52692125e9.15.1797156266632;
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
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
Subject: [RFC PATCH 01/22] firmware: meson_sm: add the HDMI TX encoder routing command
Date: Sun, 13 Dec 2026 10:04:00 +0000
Message-ID: <20261213100421.907799-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020428_838709_B87B2B96 
X-CRM114-Status: UNSURE (   9.91  )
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

On the T7, the selection of the video encoder that feeds the HDMI
transmitter is made by a secure monitor call; the Amlogic vendor
kernel does it this way. The firmware names the call for HDCP. Add it
to the GXBB command table, which the T7 also uses, so display drivers
reach it through meson_sm_call() rather than with a raw SMC call.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/firmware/meson/meson_sm.c       | 1 +
 include/linux/firmware/meson/meson_sm.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/firmware/meson/meson_sm.c b/drivers/firmware/meson/meson_sm.c
index 36ef089f7146..c47918ae1495 100644
--- a/drivers/firmware/meson/meson_sm.c
+++ b/drivers/firmware/meson/meson_sm.c
@@ -49,6 +49,7 @@ static const struct meson_sm_chip gxbb_chip = {
 		CMD(SM_A1_PWRC_SET,		0x82000093),
 		CMD(SM_A1_PWRC_GET,		0x82000095),
 		CMD(SM_LOAD_VIDEO_FW,		0xb200000f),
+		CMD(SM_HDCPTX_IOOPR,		0x820000ab),
 		{ /* sentinel */ },
 	},
 };
diff --git a/include/linux/firmware/meson/meson_sm.h b/include/linux/firmware/meson/meson_sm.h
index 3b90b49d0552..cf48453a1bb0 100644
--- a/include/linux/firmware/meson/meson_sm.h
+++ b/include/linux/firmware/meson/meson_sm.h
@@ -16,6 +16,7 @@ enum {
 	SM_A1_PWRC_SET,
 	SM_A1_PWRC_GET,
 	SM_LOAD_VIDEO_FW,
+	SM_HDCPTX_IOOPR,
 };
 
 struct meson_sm_firmware;
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
