Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4089C606A327
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 12:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BTbTNLDG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVRRH803
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Me1b5s/gBMr8knrUY5Z72J0kIRlYF3EKNCFfBm4zjTg=; b=BTbTNLDGHRywQRtCs15HqlDWP3
	wpABGyhM8LhvQlGV8T2E0pfqHBKV/bcFiVWi3Hg2gF3U6TFJBDyg/aWOQgP3oIT1zJZtGtuBcHeS7
	kPf1hgZzWXQ+0YzdHSIkQRlVw9GE90GvhRAyt5r/c26nqrIds532A+OxJDZV1/3daprW5sxB1YZPX
	bybp4HxA0BRgBkOojmsht9TyJpv+NpdmoUW0nrefND4aF/tR+oO+lLU6wKxrSheZTZ0D8oyCfxK3m
	0mfHEFs6TKB6RYSBUo+XAl7H4SFoLdWFz9/qB7Mi+5Svpvdsqb4UaLgnsLIL76MEUKXKh6SjRUW7u
	D4w7Njcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ZS-00000007XYT-49Ky;
	Mon, 14 Dec 2026 12:54:26 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ZQ-00000007XWh-0nr7
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 12:54:25 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8e647b688a3so1482506b3a.0
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 04:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252863; x=1797857663; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
        b=SVRRH8038O2kn8X5lZMwWctFHA0LOEBfN/3bupZBH2GEvo96x4Icoq4r0zJd0h9snQ
         bF4+fX36rQhWqsdbCTRjtLl/Oo9Hllj2yZe3DQsswAjEGTtBM6KDqdn7Xoo4ycZuyfaz
         loSwxq3LqBIMC2HCB4c3iWeY2+xi6y+CPiZDO1epxvGxb4T+skKCDPd6jdIw1TnS2QJ2
         sinjPY1QAs5T7jZbgZFCXxXzSOFcD7oVAAnxrfNVyPqyH+i9BPEqvMMsd2REYajWPNLX
         F24W0vOepEeDRlY+lwz30M/IoAcnvObaAHIspmb3Q8lG8tEv7b/UbKEKgvQjQEH/S1B9
         uAKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252863; x=1797857663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
        b=BcP+CKevwqdXq00yYiQ1EfG8Yr5JgvSrPmKI+k1HWvTO37cy24P0D2i3VuVjggUbvs
         zgUhAJ7vt6Jiq1JT0ZEWoX9ZUCRzdl58isgs09zshONAcj0+1m4KEMKbb9AS29KUobpz
         bvFG9Wz20lWakVkwnJ1O5qlMRsDe8P3W7enzusKPC/9zmOFWlhJaOrDLybNVDgC0xy3B
         POhUzoCzRiQARIXmgCtFQtIHlGnW/Iyfh+Q7bh3+V0GcJMgABSQi3FYc1ViZ0lXbCQ5Y
         ZB3SoMou99Jh80LwPFNqTFuQRZJBwLLXd/xFq+aMn2e7EXd17yX7XPkDDHGkAP3qLf9f
         DCWg==
X-Forwarded-Encrypted: i=1; AL+hErEyH1OI99s3tTXgvWY/+8P0n1GOJuCk8FQC/wm9lU7CaqzljHwHyzPRC/3fuRwZIlxQeWZUzY/TMf0=@lists.infradead.org
X-Gm-Message-State: AB4q+uE3806sKbR8Zq9Q4cI3DyGUov/BhnBoUOmNEPL2jq1c6+j3gikw
	jJBJOmD+XWjKV0L/uL3MvPahLGJ3ULEnPpBA9jVMbE4ZO8uGn+wqNYfD
X-Gm-Gg: AZFdTZd4D3hKruw/37j6o4/f/pBkVcLw90KiHsqIN9sBsAMO/gNXQ11XF0hvHJv3ZII
	7aPFo3kXgHeO369UORUYAgVCWp8+lcowRhY8YnLwhdLjBWMSoaBYTRwa8RjcKb5SbUzZ6MCBsiE
	C0BLzZEyZp1mStqTNDSa0/pX95m1FWZH01tqjd9soVqBEcdhrcmgDFp93B2NCf0cwRsRIZs3h2Z
	N5TZgt58GMZV69hv/8y6mLGSe8eWIXoTBKAjN3tpFEmXuOz4D+R5p/7sl1ieS7VCkpGKMcTXOBa
	km+UndqKk5njU5hTzP1cpnPC3DDtOWi1BK0NSrEehoUrPe+75Y6+AalqtCr/gpslPrGJADGcf0E
	oPwBpdmq4EQXTxxLwkvWx1yAs+6nBtDXGh/RkFjhnw1su/2YzmCNyLVD9PocIIrakvSwFPvgC/h
	TjxhVBBGebCFpAum28Rz3KQhD7S+Ja7fHbT1b8DGPXiZ8dviqCvnIzOe2QnmzL8Vwg4i6mvZQGW
	nuLB+v1yoFpT8CFCK7MbGoLqzvX3S1V48Gjtw4ua7Y0OGIHTVBLd2wYayu9EB4Vrw39ceX784uk
	peh1Tv/9Vko+wvOsXeYHEgVp4cg=
X-Received: by 2002:a05:6a00:3319:b0:8e1:1eeb:fe94 with SMTP id d2e1a72fcca58-8e944d238cbmr4051885b3a.7.1797252863111;
        Mon, 14 Dec 2026 04:54:23 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:22 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:10 +0900
Subject: [PATCH 1/3] phy: samsung-ufs: Unwind failed PHY power-on
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-samsung-ufs-phy-v1-1-2a61ef0a9cf8@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_045424_249373_C319EF3E 
X-CRM114-Status: GOOD (  11.06  )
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

The driver deasserts isolation before enabling the PHY clocks. If clock
enable fails, the PHY stays out of isolation. If initial calibration
fails, the clocks also stay enabled. The PHY core takes a power
reference only on success, so no matching power-off will undo either
operation.

Restore isolation on both error paths and disable the clocks if
calibration fails after they have been enabled.

Fixes: 4e123efa4567 ("phy: samsung-ufs: ufs: change phy on/off control")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index ee665f26c236..98cc0b8a65ec 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -181,15 +181,22 @@ static int samsung_ufs_phy_power_on(struct phy *phy)
 	ret = clk_bulk_prepare_enable(ss_phy->drvdata->num_clks, ss_phy->clks);
 	if (ret) {
 		dev_err(ss_phy->dev, "failed to enable ufs phy clocks\n");
-		return ret;
+		goto isolate;
 	}
 
 	if (ss_phy->ufs_phy_state == CFG_PRE_INIT) {
 		ret = samsung_ufs_phy_calibrate(phy);
-		if (ret)
+		if (ret) {
 			dev_err(ss_phy->dev, "ufs phy calibration failed\n");
+			clk_bulk_disable_unprepare(ss_phy->drvdata->num_clks, ss_phy->clks);
+			goto isolate;
+		}
 	}
 
+	return 0;
+
+isolate:
+	samsung_ufs_phy_ctrl_isol(ss_phy, true);
 	return ret;
 }
 

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
