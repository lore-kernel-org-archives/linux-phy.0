Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269BD606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 01:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n3pg7hdS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfBS87DK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UQSWnePbDy8iROqCan+vfEhauZ5gRB5LwLs1KvF1mhI=; b=n3pg7hdS1fzZRZwsIfMwuXKQ1U
	IDAKeu1zXaAnpYjFwzrdLziHziDHm9Wn27neHJ62U0Zmk9MCf8qUSpNi6FDNeBXytQnu9f9zFzZRE
	loaafl3+FxFFLMrg5jEVbms5RMiwKY2s4wdb4Nh1TxB+wPIRh6+eddR5hgVzBQQtRIbsOWdSvFRoy
	guIrWbHkS8gQf+2IkVG1P+zzG87J0sq46nDssMx37yJJ6Elr379yWIr43+PatuObTA3UGgzZXT8jh
	132LC0xkAjq4K8C9hUYSqhgtRDdEXOpxklAOyoNt596gOmZm997RA+x1cOmKewJWEskNYMFfV9j7Q
	f3w9TOMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZKo-00000009ta8-3bAn;
	Wed, 02 Dec 2026 01:40:38 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZKe-00000009tUO-3ZYD
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 01:40:35 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1321746a91.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 17:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175628; x=1796780428; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=;
        b=DfBS87DKL5GWBFOiTTT0fRbkgnBtBmlpPOO65gdmz4qXfYKbEdnLh4EDICpJYfHve2
         P3hovsGPsQ5wP9c6862D27LtS6YJnRfca9s0tocazmxn4z92sgBQJS9pJtycxpH6W0Nh
         LCaOSZxj32mgHfHHXwV8ua6SIRxX7OPPwn0d5/sTpH18wNGjzcbH6bNJ3U6qd3Z7icqM
         kkXoQexkofR5KJwro2kqJpHZfyQLAhV2Z+G2mVCJla+opVTYUlY+oy51tmNBvKJ1S1b0
         8J+LSO+/j3BxSGFGbeM6XiEd2NFeDle91s3+XOhirtdkrpyJGWvDZkI8iXPHtGAlicCt
         3BiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175628; x=1796780428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=;
        b=m8zCLy17SL+RfUKwQy6j0hcKCrY3rftEIGnEedaOfsPph4Ezot7XjDUAPCQ8rXFUDK
         jKd5B8kHFFlcK28OTs8H7mH5bL/EXjwCjaASeW3wpXpXRL+GAGPTiaXM96hUsdM0D2gx
         SOSoVFyFKKpDe+vhuz4BUc2HZddxy7ngUuoiX+mhkSYrzD6yKN1nwkY4gSVOErWEQCSV
         nhECmWW2kDMkSY3k+0Edl6GmcSxpF4tkSC6ZwkO4XDW01Nqo5CHH+C7fF1bbWhicjqX3
         fyjQwexv+R/fXKOchtJoSZQ1f7UAeIhHP+ygjdXVhUjFCkoILho+D8V33JC/NfulXQaB
         DLnA==
X-Forwarded-Encrypted: i=1; AL+hErF5m9OE/9N5nhjDPkcsnG65GAcOweADxycPkXVA6IyBY0ZPwDQFZzA6A8XC7+RAnGYgFKhEgbQkzHM=@lists.infradead.org
X-Gm-Message-State: APuU4Z+ml8F6xkHVfrC9BExvsbqbqm0NWS60MUGLhZ5Vq5jw1dwWNGiJ
	13PGLVsL7lrFjFpOePTXn3SQ1hJROku+Imnw/tCFv3IYklyOsuclhXGS
X-Gm-Gg: AZFdTZeLl/xqOh/G5GPMSs1O1FUBMXCgivy9IRi/mbYKOfbr8RQgHM4cAWPnOf/6Ptw
	OjzgPjhP+FUwKBTFrTpf7OX807rVNV/pRldhXXTqzDbvwJNbWhd2UCo4q4Vwy7Kr4nvIhmge7z4
	YsvRxEe7OD+ipzFSufHNO/jcl/OTlbpQloV0wbBfWevj8k/M/mtQEG5ojW+ua5uubS1Up2M4f0k
	9qNIJV9Z87XdSeF6JdaxLP/BuB5pOR+1LUtsD0r5ZieMFASkW8x9DglcbbBvIXyOLQWUQE1B3tY
	vffsWMA0Cb+4EJGIwJT9R7+V1yNXyKYZLZI1W7TFlMeMnTrSL8aaRyKIJZ3noNnQ4s750p4etXL
	ieOz3BzkKX4ll005OI4hXESnHelObGAia+7TAjTsuCBMLdnXWqyaOZmHnoWdbLmayMSbn1s2WXG
	MPV99nRA1pAkkBziFLzYeRtyQbgf/B2FCQO6s9AEuGglFHnpi6Gz0TbNjJvCbkK8/1D1uxKZGKJ
	SAdix67JmjM9vfYPDk/OWeGcL0lNUAsr6ijoSY4OWWrsOOJ7EhEtEIedeRsDMDrYn5/QvjAB2DI
	tvk8BE40mDNbxhL6HmQ6LMP/dfIKDRH8+ioO+xSNnWy4CtIS6IelSGPpTUJ6GjTYzrnW+5as+Aa
	GDwi2bn4sXt9+6SoMyw==
X-Received: by 2002:a17:90b:4983:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b41caeb091mr36508463a91.43.1796175627976;
        Tue, 01 Dec 2026 17:40:27 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm44652325a91.14.2026.12.01.17.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:40:27 -0800 (PST)
From: Joey Lu <a0987203069@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Joey Lu <yclu4@nuvoton.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Lu <a0987203069@gmail.com>
Subject: [PATCH v10 3/4] phy: nuvoton: phy-ma35d1-usb2: remove unused linux/io.h include
Date: Wed,  2 Dec 2026 09:40:00 +0800
Message-ID: <20261202014001.424366-4-a0987203069@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202014001.424366-1-a0987203069@gmail.com>
References: <20261202014001.424366-1-a0987203069@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_174034_691409_4A1ADA86 
X-CRM114-Status: UNSURE (   9.59  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This driver never performs direct MMIO access (no readl()/writel()/
ioremap()/__iomem); all register access goes through regmap via
syscon_regmap_lookup_by_phandle(). linux/io.h has therefore been
unused since the driver was first added.

Signed-off-by: Joey Lu <a0987203069@gmail.com>
---
 drivers/phy/nuvoton/phy-ma35d1-usb2.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/phy/nuvoton/phy-ma35d1-usb2.c b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
index 9a459b700ed48..0b9976fb15c17 100644
--- a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
+++ b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
@@ -5,7 +5,6 @@
 #include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
-#include <linux/io.h>
 #include <linux/kernel.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
