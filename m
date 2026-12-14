Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568A3606A33C
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 12:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pgRn3fz4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aX+iPWFl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q810TejCGPGsxTc2RqS41eG9mVDPjrVF4/BTQTVTVWI=; b=pgRn3fz4gqIEyJ3ub76m2TqzX1
	jJEFyhNEjh28oz+cg65xmZUo4aiSREzPleaj9zu2xtHrlQeve/amRdeqQtyAhOkpDuxDR+7u831yb
	KEaiTFy3kLMpSlqdpFUhB2EwzP9tK9fgzqpqyyN4qhUWzDp1nKgveYkqHA6VZW/ziyRNqNEDwwdWU
	UIfm90i8m9LFYg4x136sWrDA4JnXp4c47RDsFpBlx7Ja/T+MgqGtXjyM6innf7aNOxG3Qxqbux5vQ
	2+l9Yuzr/P5E2WHBzHKEwqoV9WhAFpm9oNaaaE6OhWLnYldSGABGfB3+LoRCbcyij2JFKfL0toDrk
	WYy50Tyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ZW-00000007XZn-0Kxi;
	Mon, 14 Dec 2026 12:54:30 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ZT-00000007XYm-2usn
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 12:54:28 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1835069b3a.1
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 04:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252867; x=1797857667; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
        b=aX+iPWFl/Pn0BupPacrkSwQeboFofRgopJuvH1rDqiBFx4DPRDGjElMVwAZhl7wyDP
         MPIUGQQ90VFzxG0LmZmPudP66xTHWfUOmVcKalY2cumuir0lWWdJwZYryxYbKMkpW0EU
         R19cK5Ajl5mkqMEzb8ZSe+owmwtI98Fi2SjuhE+NLysyesGm9EN/K0Rq+7nhLDDYXRXA
         5UmyhxrYLQX5eCeP/w8V5Ql7csIGfPWzU2rt+7Ec2XQArqkn/6q9sVuXwYMawE30t7K4
         Ztp2AB9Vkvmz8c9EoGKApohWp9qV/DmHE+6MX1lE5Gtn8vKocj+hFtXP40rZPJQMlj8R
         AG2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252867; x=1797857667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
        b=rphjfCRd69uHCUjKiJDo1KvFAf3nyrG+H+kwjuVPfVbsveEFsLfMjt6HEHhn0Mgqg+
         MAolqaK7ixsUpxD6m6FYWZp1fFeEs/fbRuzQrRt9m8vaGWdETI0MmGxB6gpvdyfFa8gu
         Evjspk3nt49tMIsVh/hheCqoyGJ5yiAD8Gr/04Yv7Wv1gcezac9Ucv6oPqCRcnPET1i6
         VjhAlsViijvFoeGkK6O7mbwZHTt/sBkoP22uBiMhTJ33QgHICWA81W152RHRlzeroq9d
         rwkMfioJvAqRfk2yjpYkD73Mr4EY1RoCPhBZAwh3uemLaAesi2xmEmjiOZemIl1mDgMw
         l8tQ==
X-Forwarded-Encrypted: i=1; AL+hErFuWB1fh5pwd8GYQ/iSkQm6r5NM60hinW/s7KG8nRRVdvO0CmyXtBqR81p4UsvXsr5bzcp0Iwwtal0=@lists.infradead.org
X-Gm-Message-State: AB4q+uEBxQp9FYFVdQKQgf17qWmkLshYG9sdtv32KBwTGyUKJewCkZoW
	tvMzmUrj1LasNabydsgQoGih6eSnnwk3H1yPjZ3K9pC6pDXLYQaB8VbH
X-Gm-Gg: AZFdTZddvqMNZoVp/BztCid0k6a3+ZbYyBZ28U0jWyQnc/WrwRkNrVZ20V4uCqvLGmr
	7s+dGk6XzRGAPVo3khoQlp16eNgTLqOqUa8D0CdBHxbnczpAjgkzM6k6KZh1G2+bbkQS9DykA9n
	9XuyemuGlfmiS5YQX3IQnqVr6Ltwnqu08HH0gfg1mK2sx0xd0zHMXrAyx61rSONSpv88BJ//ZpS
	1diOdp3ToKVHl0lSKWL0aUzOrnUAMpmo9tS2R1mugId1qiWf/f2+YZPatv5JNx8MMbMmTHLKhRU
	LDNB+JOmuUgJ1c+KE9GVGKYvYN9cfcH6QJ2hFSdSVsDMKj2tIR9ktCYzN7apCp0lrt9wNx8fW0e
	kBQTV3rrMIWMB+UdAXEl/kdn7nWW3/hMlQoYHwn4xKVupKKnJSIBqGB6wEfy82UV1ravDNAvlYP
	cN1p2MgpecWrNBvJNbPJwRd59VdzPEyOU3vZ2EU7pG0RW8Y/XEdUT9PT1S9X9ycv+1FHAXjIPrN
	No+MWJtrT54t8jEkfhdRslwV9oOldFA/3JTDGTsMbD/1ZhwC/E6PTZtPTC/0RlWFg/gs+cIfo2Y
	Ud44XiIea6i1RCVPwK7Ct1qT4vg=
X-Received: by 2002:a05:6a00:440a:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8e984bd9cc7mr4728789b3a.47.1797252866558;
        Mon, 14 Dec 2026 04:54:26 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:26 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:11 +0900
Subject: [PATCH 2/3] phy: samsung-ufs: Keep the initial calibration state
 on failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-samsung-ufs-phy-v1-2-2a61ef0a9cf8@gmail.com>
References: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
In-Reply-To: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-phy@lists.infradead.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_045427_746359_12349C5C 
X-CRM114-Status: GOOD (  11.55  )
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

If a lane times out during initial calibration, the PHY advances to
CFG_POST_INIT even though power-on fails. A subsequent power-on
without an intervening phy_init() skips calibration because it only
runs in CFG_PRE_INIT.

Return the error from wait_for_cal() before advancing the state so
the next power-on retries initial calibration on all lanes.

Keep the existing state transition on CDR lock failure. The host
does not retry post-HS calibration, so the next power-on must still
start in CFG_PRE_INIT.

Fixes: a4de58a9096b ("phy: samsung-ufs: ufs: Add SoC callbacks for calibration and clk data recovery")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index 98cc0b8a65ec..d67a114f36b9 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -102,7 +102,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 		    ufs_phy->drvdata->wait_for_cal) {
 			err = ufs_phy->drvdata->wait_for_cal(phy, i);
 			if (err)
-				goto out;
+				return err;
 		}
 
 		if (ufs_phy->ufs_phy_state == CFG_POST_PWR_HS &&

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
