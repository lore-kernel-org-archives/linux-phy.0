Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA67606A31D
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 12:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m2lxBbU3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NChmzAbK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PW9kmDziTU1mYJ0ys/DAOMZv80pW0jJaXi64EEqzglU=; b=m2lxBbU3EmfVk0RyEiLpVbKesg
	W+tSN4ZwQdWyRYniVREDnxeoR9bQdxEeIh7YpARPO43BXlbf0uF1AccyBr7RP501s2JiF3fwC8D+m
	DnFTxSvECyoiI5wn93YmFHFw30sqgUaxkEA6JK9pSaWihYekl27S2lbTMpv0+b50evT/cRVYsehdN
	YRIyT79/mDohWorJETyi1QyG1tAtb3kMjRGvcAca24TsDpjMimLrXsLSWrJU4us7mXAJ/QqCtJQQ5
	S9kuxQ8m8bBRKVKRGkEU/H9NAWBpOjOXYJ6URsBg8cY4A6juHdrCoAAsK1L6kCZxciFVXVhZzRKq+
	9cXS/qZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Za-00000007XbO-0bIV;
	Mon, 14 Dec 2026 12:54:34 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ZW-00000007XaJ-3w3u
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 12:54:32 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so1161911b3a.0
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 04:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252870; x=1797857670; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
        b=NChmzAbKrqejKmX5HDIhVBGSU1PpJ+UDcl9wJpJKGKm7gZkqlLEcaeeD2i5mE8koZd
         n6pbJr3ewylqOYdx/8G2sD42dwu8H8XdPLcKXZE7wUC5X59tVkVWzzRZ19CXtHaf/xoQ
         Zg7NQSUR5hVwNR+1uf0B8ylCemyD0nmQPmVQ4mGsWRvV0PEyMA2V9JqbBjj8R9AUfpuj
         E9wmFLDLsOF0R4eJQjUT4aFrR8NuWFrwDBfQbc+JjxfH1cVYsfwwpyatAJak0X0X2+I8
         IC336Q6JAyopWL7CtHvVICygKreA+5smkPqA93m0A1PZP1fLJuM2Z55sgnwHiJYQ7Av1
         vfKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252870; x=1797857670;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
        b=xkAxa3Ew/giKfwUnATKKCJQ6eSxeI9Y97u5cp4FarjOKHwfTe2tkYat/kp25CufykB
         Z+HFBRva7MhTxmHiRG5MI4lNsaeh7ZikNAzyi2pFCMmOUdONFBzMxhWwX+uD9x1XvGxa
         qd1OTIQKkhWGCTr48NDm4OEyP1saoBzbJkEY0qNqTlaSlx0IujW/SaZRXUGbnpCmV3Qr
         OYVX5OkPHQGwuU2RQt1tOpUt/3jHOmbG1BjCxuVUQJRQujad8wAi1asUqyW+PLcNNXdk
         pPdLzpQp/eAoJD2WNswKej8t7E9/zqKtF0YbUHueQrTjB7FUUW1gcql1+05dnUvYithQ
         1AgA==
X-Forwarded-Encrypted: i=1; AL+hErFadyuEE1yXaMs5Xw06VCDfzpbMYTnIBv6Uq2beCc0zb6XzqSdrl8oma0K0pe7LrK9sood85ZEp41k=@lists.infradead.org
X-Gm-Message-State: AB4q+uEkNA9e5/zRjDT3NayLjo6y6jTsGLi038x642NbTLaLJMiQe+4b
	gh9FzGVf+Wk/QNdqjWLCoKQM9sddrO5F2PHBC65BZvnKpjxY9ro+S1Nl
X-Gm-Gg: AZFdTZclttbqsGaHF/NS77EBEC6tEfm9N5/sJ7A2XGJgtKXXgdvmGqpA0AizmyHALSa
	iMdWCVK7dehBO9yE4Shi1U+OX8Jf6IjYvLlicwPB87MhnLXJ3yas0wfyZG46f+vZxI+yp3yXegU
	0KnBkZ8VIG4TegDbdubHCFWgkyvnoR6tTkpEien89vS68gANWKlNmoZdv7WhkblbjI3eoUT6zVM
	zz1iLsF8tNJgqo39bhMrGQYeknpIRlS/UYJW9u+qbi9IFX1M4MV25IZYLXfhcRKX4eqOVrWNOs7
	idjZ55SLWi3qjpr0KWP+loKJkBWcQZZTkWVPTdIrXP3yT5bfAHFdEf2j+X33jDpAxeX5sCt6XkV
	Faa6MCoxQK6YhidJ1BzmQWkW3ffmW9GqJRWM4F/IMIS+pvc7Q+yjnlTAQXOUCnF98NlIZ4MdTa9
	gEm6/PeGVHGcywQimi4xFmDZkP08qJ8032v4j7JZ2LzozuDuVrcMSSar2u95/Ddo9xrLEIq2jlZ
	KNCD7BEuEyDLCRvTjaXGW5wmGRvSctBsM+jQyCSF3Dtz6ZI2/Yt+vYQGdnjs+tMtdBs0LnLDOfJ
	uialNJ146KNsd+3GAJ3bbIwNWzMNLQg7wwKznmSalVfOabfz
X-Received: by 2002:a05:6a00:2e25:b0:8e2:3d05:bc21 with SMTP id d2e1a72fcca58-8e984bdcfb1mr4962198b3a.10.1797252869921;
        Mon, 14 Dec 2026 04:54:29 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:29 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:12 +0900
Subject: [PATCH 3/3] phy: samsung-ufs: Simplify calibration state
 transitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-samsung-ufs-phy-v1-3-2a61ef0a9cf8@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_045430_987420_6122E0D0 
X-CRM114-Status: GOOD (  13.43  )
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

The PHY validates the calibration state on entry and the enum lists
the stages in the order in which they run. Advance to the next enum
value and wrap to CFG_PRE_INIT after the last stage.

Keep the early return on initial calibration failure. A stage without
configuration still advances, as does the final stage on a CDR lock
failure. In the latter case, return the error after wrapping the state.

Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 33 +++++----------------------------
 1 file changed, 5 insertions(+), 28 deletions(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index d67a114f36b9..e50d685bdf68 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -89,7 +89,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 
 	cfg = cfgs[ufs_phy->ufs_phy_state];
 	if (!cfg)
-		goto out;
+		goto next_state;
 
 	for_each_phy_cfg(cfg) {
 		for_each_phy_lane(ufs_phy, i) {
@@ -109,37 +109,14 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 		    ufs_phy->drvdata->wait_for_cdr) {
 			err = ufs_phy->drvdata->wait_for_cdr(phy, i);
 			if (err)
-				goto out;
+				goto next_state;
 		}
 	}
 
-	/**
-	 * In Samsung ufshci, PHY need to be calibrated at different
-	 * stages / state mainly before Linkstartup, after Linkstartup,
-	 * before power mode change and after power mode change.
-	 * Below state machine to make sure to calibrate PHY in each
-	 * state. Here after configuring PHY in a given state, will
-	 * change the state to next state so that next state phy
-	 * calibration value can be programed
-	 */
-out:
-	switch (ufs_phy->ufs_phy_state) {
-	case CFG_PRE_INIT:
-		ufs_phy->ufs_phy_state = CFG_POST_INIT;
-		break;
-	case CFG_POST_INIT:
-		ufs_phy->ufs_phy_state = CFG_PRE_PWR_HS;
-		break;
-	case CFG_PRE_PWR_HS:
-		ufs_phy->ufs_phy_state = CFG_POST_PWR_HS;
-		break;
-	case CFG_POST_PWR_HS:
-		/* Change back to INIT state */
+next_state:
+	ufs_phy->ufs_phy_state++;
+	if (ufs_phy->ufs_phy_state == CFG_TAG_MAX)
 		ufs_phy->ufs_phy_state = CFG_PRE_INIT;
-		break;
-	default:
-		dev_err(ufs_phy->dev, "wrong state for phy calibration\n");
-	}
 
 	return err;
 }

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
