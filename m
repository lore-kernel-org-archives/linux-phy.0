Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AAD606A337
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 23:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kFOHTEsr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdBSZpA5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B9oeIMyLuLf1bXmyzlNgSRsT4hfPmybbd64eydgQOTI=; b=kFOHTEsruKohzDdJsqmg3z0SIS
	1xdjqIv5P1XqMcMGyYmg53WPWYpaymzQDPPTKvCHJNtyqYNU+5+G1IBHOIYYZOiGZ9Yu8VSmXwGwB
	PfPDAj/A1+JRKgWJKNTJ84bGDLZsj1eqYZdMrxF2b7XC8+MTPNXH06I190dUET/mlg7gzUu6WCyHX
	D5gMIddDb8Vic/fDHOpAFIsKnk4JGVVwzy9ci66ZR1yUL9uPr523ONn0tP/fUAcV4LG1xNd/jEEMj
	ZP/yEU8YCqd5AE+IxfCkAbhOJqGmYq2hkrRWuDf5dnl7qVyDUWZeFW3J/vz+nEuwIE29Tgll+ejpg
	PerxzzAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnEw-00000009MaB-00Sn;
	Mon, 21 Dec 2026 23:56:26 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnEt-00000009MZR-2Hdb
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 23:56:25 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-6df5e315bd1so304158eaf.2
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 15:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897382; x=1798502182; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RGUhl/oHBjExcYGgdb65uGHiptjj9soTe3rMOrSTp+g=;
        b=KdBSZpA5PBZI108nN0ttATpXQlU7uo2hpkbGyZf2lZeeq11AE8Cs3kGW9EHl5Rj4S9
         /GfT5oaCiDhUOYtjg7k+57E5bqCJ6Ro2ySg1miUzysr1bSDQ4ndUaVU5dcj4ZND3XYEM
         iw64uUTgtKcYJKvdTECBF66e6MwS5G1CbUn5q0mNQ7HktQOHH1K5ac3tIixwTQPAlZQ1
         vKI2FeD+R4RyhgOpat7Suy+hIiI92oxgyWtd8iBp+8Tm5ksDLn4ePKYdQ7GKJDEcA3RB
         s1fSOTJWho0MxMO5aHevwzSbUNaahJM8drVSArAo1zhhcsbc7XdYgQBiii+iTjofbMUC
         JbZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897382; x=1798502182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGUhl/oHBjExcYGgdb65uGHiptjj9soTe3rMOrSTp+g=;
        b=Avhde70JSGf/+SM5ZEvf4Q7Kd2P4gYybYo2kHMjNREbGkvx85yQhE48/5/DKzDVhyN
         kTjvc8y2lqt3SujC/VWmnwB2xCpejFK1Y29LOXvMVQXLoOEUpkPWltwIW/Jajz72enq6
         HRIGuw+FdgZIRDHq+0zIJBA3/QuIO5hTwV62NRyO/7dntDDBmyQAYxo7lTHh5mWc0OWx
         sIUGn259qraWeXZuN8tuiUTF6H2tZJdC4tPryC9YEgMHbqoG5AaiPRWTLaMbhtho4fUg
         FsRr8HZ1LP2ZEQsBrN8ZqMo9ZI/jdNUGppkGinizZDZvoBiM7IzGPzs6L3xiv0ksm40e
         96AQ==
X-Forwarded-Encrypted: i=1; AL+hErH8g25aPsrPQNywZckSLMts9AjTTtYRQ8fW7BnvnhJokmWvuSElHSAOSTK74a8/k5aJ8viZXSTr7XA=@lists.infradead.org
X-Gm-Message-State: AB4q+uEgz132S5rQwNsp5YRHXXdr5FBTD98KFXkT7r3+G2TCfLESBs+2
	cWXPM8v4WahMtXPGg9Yte2Sa7VW/pG4BkLlX8R/BbmeoviSFcNbojR6heGaE+HwG
X-Gm-Gg: AZFdTZdF0Xl3BpTZdnL14y7IgwpSZ/aqtYeNhw2M2FQYlVt4SE19TYdV9M86fRJ2IT9
	lIdmDYPcvNcexhYgoP9zbwJf3K4dq+xzUPaJqQT40H17KUKTWAeXHD/CjIycOZIwraA+qGU0xRl
	0+A6/LzReJvIDAFpPHmsonEKx7wIZeqj2H4KxPX7Vxa1U8iAsxZjKsGQwxU3drrqoOcM0w6ww6r
	eVWbbWHhqtIUdQDeoeznwAGIr7+vm+X7fXZMIdRE+r3ZcNTD9Eq9imf3z+aZkBx46ebmv9FLAcd
	5B4BYf5H/uMcNa1tYmJXKxC8t5Zpcm2SHZ3GmKw1bx5sL6v9/02wm1rMsqEPDxupIl2EF/MH61S
	LRLmaAXDlTlGdc2EN/MqhRHqyZdgDjU7EvVU4I1Rj/xgDB1bz4TWvNx/g/TeY6UyTPwv97OLpEh
	aXpyE9pEgo9ghT8IlWCx7M85HLjHfF+7aLFxpmeNRMPWNLntzpFmP9Vk2Hw1lEvaXIBTNGAsrTK
	0jV+zeIP96rhfZTZkYEQnQifAHbidAfmmHmCnaTsI/PpaejssC8UA2nnA0ZmIO/paPjC8ocUWos
	xayAsjPv8PlKkzOjD7Ogz2uuwVcM+GqeSLN9CbTsa1tbpOYONJIDNzRVE3jY45oLCfIo7piRlPm
	UPaazwsho0vu8T+pKlVLIeiXmpKfyLJq0xU3UBVc=
X-Received: by 2002:a05:6820:55da:20b0:6f3:61a3:9b46 with SMTP id 006d021491bc7-73ac8266bd7mr205229eaf.75.1797897381738;
        Mon, 21 Dec 2026 15:56:21 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73788b39dd2sm2227304eaf.11.2026.12.21.15.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:21 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Colin Foster <colin.foster@in-advantage.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: ocelot-serdes: Fail probe when the parent has no hsio regmap
Date: Mon, 21 Dec 2026 23:56:18 +0000
Message-ID: <20261221235618.1020782-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_155623_593569_07EE9E3C 
X-CRM114-Status: GOOD (  20.14  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the SerDes block is not behind a syscon (VSC7512 controlled over
SPI), serdes_probe() falls back to dev_get_regmap() on the parent
device. dev_get_regmap() returns NULL, not an ERR_PTR, when the parent
has no regmap of that name, but the result is only checked with
IS_ERR(). The probe then succeeds with ctrl->regs == NULL and registers
the PHY provider, and the first phy_set_mode() that selects a mux
setting on one of the SerDes PHYs dereferences the NULL regmap in
regmap_update_bits().

The parent MFD driver creates the "hsio" regmap in
ocelot_core_try_add_regmap() and does not check the result, so a
failure there leaves the parent without it.

Fail the probe with -ENODEV and a message when the fallback finds no
regmap.

This was found with an experimental script that looks for IS_ERR()
checks on the result of functions that return NULL on failure. We wrote
it for a research project that turns review feedback on earlier kernel
patches into search rules. The hit was then checked by an AI code review
agent, and I confirmed it by reading the code.

I have no VSC7512. I tested in a QEMU guest on v7.4-rc7-58-gdb76e4b3b62c
with a test module that adds two "mscc,ocelot-serdes" platform devices
(matched by name) with the "hsio" register resource, one under a parent
that has a regmap named "hsio" with registers in memory and one under a
parent that has none. It then does what a port does with its SerDes: it
takes the PHY for <0 SERDES1G(0)> from the driver's xlate function,
called directly because the guest has no device tree, and calls
phy_set_mode_ext(PHY_MODE_ETHERNET, PHY_INTERFACE_MODE_SGMII). Without
this patch both devices probe, and the call on the second one oopses:

  BUG: kernel NULL pointer dereference, address: 0000000000000090
  RIP: 0010:regmap_update_bits_base+0x20/0xa0
   serdes_set_mode+0x86/0x590 [phy_ocelot_serdes]
   phy_set_mode_ext+0x4b/0x80

With this patch the second probe fails with "error -ENODEV: no hsio
regmap on the parent", and the first device probes and takes the mode
call as before. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 672faa7bbf60 ("phy: phy-ocelot-serdes: add ability to be used in a non-syscon configuration")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/phy/mscc/phy-ocelot-serdes.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

drivers/mfd/ocelot-core.c is not changed by this patch: it still goes
on when the regmap cannot be created, and the SerDes driver now refuses
to probe in that case.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/phy/mscc/phy-ocelot-serdes.c b/drivers/phy/mscc/phy-ocelot-serdes.c
index 36bb5468158a..41a8bd04a9f4 100644
--- a/drivers/phy/mscc/phy-ocelot-serdes.c
+++ b/drivers/phy/mscc/phy-ocelot-serdes.c
@@ -507,9 +507,14 @@ static int serdes_probe(struct platform_device *pdev)
 	if (IS_ERR(ctrl->regs)) {
 		/* Fall back to using IORESOURCE_REG, if possible */
 		res = platform_get_resource(pdev, IORESOURCE_REG, 0);
-		if (res)
+		if (res) {
 			ctrl->regs = dev_get_regmap(ctrl->dev->parent,
 						    res->name);
+			if (!ctrl->regs)
+				return dev_err_probe(&pdev->dev, -ENODEV,
+						     "no %s regmap on the parent\n",
+						     res->name);
+		}
 	}
 
 	if (IS_ERR(ctrl->regs))

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
