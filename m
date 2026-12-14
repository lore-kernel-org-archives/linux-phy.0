Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FB4606A32D
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 12:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w0zQ7JU9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ib2Q8YCF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=T/M+LNshnaVh3I8xAfVTKSw/SdXJXh83cR4VwYVZrpk=; b=w0zQ7JU9O+unfU1GbSQQrxgLnJ
	Umm62udpIe1WoNmJmuTKtveEpmYDZiwTZs5RroXfQNIgcgWxWS15hbgJDeDdCTyBYB5TeBqyS8Cni
	MCTGYCkCfBtpGrLGy8UgswA6fBzCfVm/lAviP/a8uWxJpomfdfR21gcwOqTlTm3r8o0APHKVfENjB
	gnCVSFypWH83UU0lW5lS7ivZhLmE1thS6hwCt2krqUz07294tS5uTTxkn7cjvYbV43jMkOQU347ny
	CA8g8AKZ8QFyUjy7Favf+GRVX0AuKiukZpMt9nUM+G694s5sMVjUAVTC2iVvzNmWu/j8mYienA0l+
	512Xf1Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ZP-00000007XWj-3UIy;
	Mon, 14 Dec 2026 12:54:23 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ZN-00000007XW2-0cpY
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 12:54:22 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8e07f81c279so2206201b3a.1
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 04:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252860; x=1797857660; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
        b=ib2Q8YCFvTXLAzWGS+CnARzf38CbpgDPon1ZuFATWgoHA0EsR8JUhz2O1J2hQqvb5X
         Xuiriu1B8kaVsd4scpqWjoXXpEkkwBsAI/kUo5wlZ8A7R1LKETCWnXzkzD43QIsHekuc
         uqK+sBQ7F9WJzKvrp7j0nBM+2IKJFiLs+CUc7dtkGu02GrsANQNSpwCbUUcxosmk/6Wh
         +lh3yOWnc5M80bHBkpNePFnxpFLdC5Wv46xc//AyRhQx/vYLtr2PfyDQcCj7JDSd7hBr
         t+IydWAkCbV//1dQiwxxRiLkBKCDZDN0KJFM5H6VKrwxINhIgYtoLUi/z/9dfr6pz80/
         z3xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252860; x=1797857660;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
        b=eTmbQKCTg8DY3krpV69mzdsWDp7YsOt1GOul4vtbmNNm32AY3dA4HRp6/dIMlkMhwu
         YZxgRzicJpwdMCtPGXpgB8gWRcBZnfSDAqjkk9J27aN9lSXKoFIaACVvfUqXCY7vOebU
         a2cU3itl8CDDiiDE+MgBCP15CGSDb/p/tDj3jQKoXIsTAGdhfZ5DIB4bvwK8tXhTrukU
         OcjUbNS5C5JPfaPWbgxAYVyiH2LBhn/MyTdsdh5/1Yln9hIQHElaVvlhiIbknW68uBe/
         O5Dz3Nu6oPYURv3WjueFdYHWgMaSMzhJFaS5UvUGfnDweu3YbInS5C7FG2IF5/P8nQ5I
         dpyA==
X-Forwarded-Encrypted: i=1; AL+hErGUwmYpmLzDLjoZDCNKXUkPqTblbS1ht93bfGHVrRstJIe7PnNuujrdUSXr7Scch21nrGuvrRgUT0M=@lists.infradead.org
X-Gm-Message-State: AB4q+uHJb3m4HAtx+RU+PS1QW9fh9y7jqzYOeR7pKb/BeeCvc/iPDPbl
	IFGIkka968PVSA6KOB+IzwmlNk3Ilv10J0sanQf20JCnKaxCl+cMpAuX
X-Gm-Gg: AZFdTZeApbymIXaP1F/Y5N4qpULZuLo0e7kpBHjtjSR9ehXdoSC8sixEJLMORjBJKl/
	aFtDdzGFwrJdNV+YKUIrY3oedj4v44wwQI/kjBcHz8vUTOjVAzlJ3PhGsYOJC6ORYmVv4MCR5GO
	fXii6Yd86ImXLUKHbXy7M3VGKJ9gTAPtt3USemC52Rk7YHDwgNb2cTVCM1YAiraXwrs1SiDU6j/
	rwAuutV5C3S5zFG7qCUETWYfVxXR6FuUxRReIMIKuSkPeqA7PnNsV08oObtS3oY8JBtis51V+eP
	MUmWWmjE9F9x/Dfmb7xAYd36WogsdNO+rmwzo6j3W/C4uvDLwTxuXOMcJIkGK3iGXrNiUT5iLn0
	taGz7aGI5LJwiqBcUXeFhZIlJ2nVyPOw2nRetJFzb0hUEdwGggqsmQVQby74mEK9Uzl0udtwpVj
	OsbYG7a4PgYVF50vTAqWqf7vViUwOaNc6Y35egIGGOJHHHAqeV1ynW9tcAlDxH/msW5maSDbXm1
	6cQWwRYllcJFAYow/BOHg+Xo8BDqi5iijZV4sIe8nHfilSPh0vnLQmhefFm6Uq6QAsLeNwndNJY
	FpQ76kxlOHGqWVv/PdlaNKL2QWo=
X-Received: by 2002:a05:6a00:148c:b0:8e1:e0f2:4f80 with SMTP id d2e1a72fcca58-8e9ea2d50a9mr4463871b3a.43.1797252859751;
        Mon, 14 Dec 2026 04:54:19 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:19 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Subject: [PATCH 0/3] phy: samsung-ufs: Restore PHY state after failed
 power-on
Date: Mon, 14 Dec 2026 21:54:09 +0900
Message-Id: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAPLmH2sC/yXMQQqDMBBA0avIrB1IoqTSq4iLGEedQqNkTKmId
 ze2y7f4/wChyCTwLA6I9GHhJWTosgA/uzAR8pANRhmrja5R3FtSmDCNguu8oxsa9Wgqr5y1kKs
 10sjf37Ht/pbUv8hv9wbO8wL+QqnOcwAAAA==
X-Change-ID: 20261214-samsung-ufs-phy-ad80783c0a66
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-phy@lists.infradead.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_045421_191650_62F949B2 
X-CRM114-Status: UNSURE (   5.69  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Samsung UFS PHY can leave isolation deasserted after a clock
enable failure and leave clocks enabled after failed calibration.
The PHY core takes no power reference in either case. A subsequent
power-on can also skip calibration if the first attempt timed out.

Unwind the failed power-on and keep the initial calibration state
until all lanes are ready. Preserve the transition back to initial
calibration after a post-HS CDR failure. The last patch simplifies
the state transitions.

---
Chanho Park (3):
      phy: samsung-ufs: Unwind failed PHY power-on
      phy: samsung-ufs: Keep the initial calibration state on failure
      phy: samsung-ufs: Simplify calibration state transitions

 drivers/phy/samsung/phy-samsung-ufs.c | 46 ++++++++++++-----------------------
 1 file changed, 15 insertions(+), 31 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261214-samsung-ufs-phy-ad80783c0a66

Best regards,
--  
Chanho Park <parkch98@gmail.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
