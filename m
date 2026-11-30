Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A8D606A33A
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 05:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2v6K+UCn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW8dPjdd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=K9f1WDz2W3+st49TEzuxW53yVDCYMvIFvKP21QOuCy4=; b=2v6K+UCn/LxDxDe79vOKf6crYc
	cOM5xJkYSJXyPwOIQ9z9JCZ+lHthlgz6IO6gssSjYx2QUO4Zz5Vgj7GjsKy6oASQeSmY63X3v4yNk
	C1KceRN7S7QWZtHW5PJuWCHzylom4Z6TFFaTdMVA9x3FyDfb1NADE7atmuWlkip6fgEWTrClgM1Ud
	XZLps7EguxpU1b/ck1AmUyd3iTbViXBC+jogcRXlkS/QY+bU4ifuc9cxFqWYcvEBgALYoD3tHQ2/W
	cPy2iCfn7DEvY59sKha7jwgLdsnpslu0JRcla0TgWo+TXStX13B7aD9WaLuPZ5NX0LEpOrn6dobOQ
	lKK9rLXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtdJ-00000003Fgn-1ouz;
	Mon, 30 Nov 2026 05:08:57 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtdH-00000003FgS-01aY
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 05:08:56 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38644aedba1so16924700eec.0
        for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 21:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015334; x=1796620134; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mbs3AQLYjhnCA30hqPUoANggSZGBWZ2CnZ7Lv8v8Y9w=;
        b=aW8dPjddVdzGvpBag8xd68VJxQusXzHIL4frnkJ0yfxOE0nE5iXxZqNDxD6XYJomjs
         MxO5TuQa0lj7e3LfLIom3hrmi7k2K4qlmg/sBpJC8aQo0maeC7fWJF6tuOQ9hJezxBcM
         uPtaBexYzQRGDi9kSsSqHqqWmBtUdMgsJdeITg6fmp0Lj0HoAgLXG+5VvvNjy9Wy5EX3
         60bu0MTMs3IoIhbUTOGyuXKKUOkrf2ySB1TJW0WZ2oHgLHJscWRykn3X1vSshtLbXfQz
         RwA+ZGdOGJ1xbC5kq1IOjQeB9zeevlmacfhXb0zekzxrUt43IpVp27iGxCmAIabhnrDj
         GeZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015334; x=1796620134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mbs3AQLYjhnCA30hqPUoANggSZGBWZ2CnZ7Lv8v8Y9w=;
        b=p913O0Rzc9SFKTNuIh4T6QKZvSm2oJVVPHJ7fM3ZOn9jePOGZBiCarpbaxsqV2DcJm
         NkXfSWtz5os/TrzY5w9My5eC7xNUiMWripgple167RzPF0/ZdqBlRwuJeqtl7iYTmfhg
         gTPUMUD1cOwmBPSDbpXI1F5mb+meqphlSOvgEX6zdwRk4M1rtGGawSsv6PaL9fAtY9qu
         g6m9Jh/oJwsyQX9P+Tv47z/zq+GtejLYDP2LRM+QBkROqECFdbll3FY1qGZgkKoz/G+D
         jYm01ZiXvsUvSiqIJS65FC5P9PTRvMxwRMP1RQkOCqPohzNXNo65lI+9DyD5d68jKR+d
         wQ+w==
X-Forwarded-Encrypted: i=1; AL+hErFXXNRnqq2Mgp93CKvXWG7sx4RjYuRMmxF2CU2sPCTvhMaOX5JaRyRWzN8lgY0dSIeQN2+Qkv73S2w=@lists.infradead.org
X-Gm-Message-State: APuU4Z/mB/1AIIVYaKcisM9kDrLg8vsA8uqCmgfMRlws56sWpkyTxg66
	EadGCv7ARHVK0kEv70OsFWK3aSRb9d5jLEuCuYzGTvPBKA4daWTlF1lIjRoqzQ==
X-Gm-Gg: AZFdTZeaWPlfsmbBCCX5T9SUB75U1v/uwlw5Dxh2QG+izYpHEr6na44+/r++xctw1+p
	xClO2tCDPGiuqwJ8Z9FZ6OpTRzq1OI6wQ+9aaOskms+l6u/BF5qomlp49r768kPYtJ8/S66jL+e
	YtjZMEea9l0h/U1UCda7ezE6vnHCfV204q1XV1vyysYwRz2y8GQpuwLg6/iPVEOBMQaPfjVEkOy
	kpUbjobjx8tU9J4/EC+nurzXIxo8mxewkgHn4f2Nkv0c/PGxpSMWxbywIVvW3ygHsEqsv4/maJk
	cZpXbnbFJh+rCCS/Cgoho4WQ2R4GsOOZulH9m3f2oHj1hDlhxiPg5FxQplIULHIfD6gNgZPIYio
	E2Lg7/Ra04b49gswK/YIoGDwaXQcr/+ao1Nj3scYbFElwYvRNbtneKYgpck2eRa8rbnUQ2WLss/
	SsUFgpeKfBfO3vegDeSvAac/ybPspo4rSwni6yyfvajg7sFIOfb/e7fM2Dw3Y99VnBFpe2e0FJz
	TdZAmI791gv7ISpxS1ATpnhgE2voi1ihifoWZbvek1d6f9mPfDmli3coeSqdvHv5tC4oud4ftB9
	7aGHjHnao8cC3tKH/hy5/KdxsKElVKcUaOjhypaRk0+Efo0=
X-Received: by 2002:a05:7301:488d:b0:366:83dd:46f7 with SMTP id 5a478bee46e88-3856f85220amr34227271eec.17.1796015333946;
        Sun, 29 Nov 2026 21:08:53 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm90637897eec.16.2026.11.29.21.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:08:53 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: mapphone-mdm6600: cancel delayed work on probe error
Date: Mon, 30 Nov 2026 12:08:48 +0700
Message-Id: <20261130050848.688913-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_210855_046649_63A3A0BE 
X-CRM114-Status: UNSURE (   8.63  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

phy_mdm6600_probe() queues bootup_work before it can fail, and the
status IRQ and runtime resume queue status_work and modem_wake_work.
If a later step fails, the probe error path does not cancel them, and
they can run after the devres-managed ddata is freed.

Cancel the three works in the error path, as phy_mdm6600_remove() does.

Fixes: 2ad2af081622 ("phy: mapphone-mdm6600: Improve phy related runtime PM calls")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/phy/motorola/phy-mapphone-mdm6600.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/motorola/phy-mapphone-mdm6600.c b/drivers/phy/motorola/phy-mapphone-mdm6600.c
index ff364a990187..9f3a81992c0e 100644
--- a/drivers/phy/motorola/phy-mapphone-mdm6600.c
+++ b/drivers/phy/motorola/phy-mapphone-mdm6600.c
@@ -624,6 +624,9 @@ static int phy_mdm6600_probe(struct platform_device *pdev)
 		phy_mdm6600_device_power_off(ddata);
 		pm_runtime_disable(ddata->dev);
 		pm_runtime_dont_use_autosuspend(ddata->dev);
+		cancel_delayed_work_sync(&ddata->modem_wake_work);
+		cancel_delayed_work_sync(&ddata->bootup_work);
+		cancel_delayed_work_sync(&ddata->status_work);
 	}
 
 	return error;
-- 
2.25.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
