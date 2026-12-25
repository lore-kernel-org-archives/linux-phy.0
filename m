Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D09606A68E
	for <linux-phy@archiver.kernel.org>; Fri, 25 Dec 2026 14:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bouTIGhI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=admTrArG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BwLaYEhCqqMB1J9XWnZbeP+QE1DZYbWPSJ4Z5B8zMdg=; b=bouTIGhIpm4KnhkoNi1KRCxlEy
	eKQo3Vees/L6TvjfybG3IctNNvs+lqSr3ZSnpEJ1yiOJpJuDfgLTGTF1oVvyJ/qQ4hxmQhuldOlTl
	qHUat7NaYhjrscxFH7z07fTqCOJsRK1sPUz1EOypbobd0z6uftKQuSAbWbNlqdrkBzXSEKgyJgvX3
	fHBQJQHdt5Kgf6aRQeAYccxDQQAasuxvCowqx/KaTYcVv52/+EzLMTNz9/8bu6gvZwsSFFhtk32dt
	b0l36xzU5mUvp1At1xf7z2RiTHn/U6rIKBM/7iURjvb5B9RDrbtIQJ2wEXOWUUSs1Az/kdlhkSD1w
	f8abqy4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh64s-0000000GRPp-3gYj;
	Fri, 25 Dec 2026 14:15:26 +0000
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh64q-0000000GROZ-1Vc3
	for linux-phy@lists.infradead.org;
	Fri, 25 Dec 2026 14:15:25 +0000
Received: by mail-qv1-xf2f.google.com with SMTP id 6a1803df08f44-9264e17585dso27847856d6.2
        for <linux-phy@lists.infradead.org>; Fri, 25 Dec 2026 06:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798208123; x=1798812923; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EbDRjqAdop+XgPVreWo69r8an6OuKfDP2YyFgJlHWNA=;
        b=admTrArGlVdw/4qmMoRQBwcuetjjY2pKt/LO3Pc+ayf0hGauhi/AMYLajqJNUtOVUX
         ez2ZxopevPq+hUgW5Z2TQahX6vapV4hxvgezqw7eGHIZ3eQvYCgvXDW2csal9SklLdLq
         SoRV2iIOFflO8uNrxGosvewPqPfs8twBDs5O+SdKoRdnVvd1NCbWSqMxto1EahIpYJl6
         TZrsueNX0J9bY70vdJglSCv1OC/TNGAKAlrdO+Y3m8ONm/qfo7RFGey4yGsVmy+7xjJa
         /1BhjMKUEGMowY54N/DZ5a/lpwAQqi0xGuvwumFVyVEn5QrCkVLjvjxsWc54xTEft1Rm
         3ROg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208123; x=1798812923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EbDRjqAdop+XgPVreWo69r8an6OuKfDP2YyFgJlHWNA=;
        b=wILQtLJYX86JHUbc9C4dJU5+z7f1NLTjoPfw8retJ6J9LnNR91WdhI9MFMEbMUpNVG
         ZlRSwaFKWiMecqmGB+9ro+XUioq5qHJwNR4ifOu8r4pfNfC6C8sUCMpQxNys3MHvavPr
         N80U8CCIgrvMU4H/BwuUXCV04es+b8gW67eSgJHRwxYsl6wfbqzjwct0iQ6Iej9D6X9O
         X0AfCTxq99gR5E4JcQjJKyagL9ezpyOOaykegsAa05pLImNKz5J/R/sSsGzoWjvGEfVC
         JbhvGp6o5UyLVRxg0O2c0Crok34BiylLT8D6CDZj7vfU9l7VoXZPWGfzKCgQbDWHhDa1
         Eu+Q==
X-Forwarded-Encrypted: i=1; AL+hErG8vKBbB6IFyAH+Us0wEKyJnm8D2VCwHzkg2n71dcnuMorV7KqGepHx11KC803QMMqFCk5ACDS4Fkc=@lists.infradead.org
X-Gm-Message-State: AB4q+uEyrDz8qhe3vzw5NH+19s9Srr8gxHAucLJo878RXszZQaDtOCYj
	ISKXHGVVJsW9JCrYCOZl7KLJ351DwBlRLcv0GvP3I0uoENIZHIN1qvtqDSpg6iCqXV0=
X-Gm-Gg: AZFdTZf4nzupwxk8YfbnEkICfmQhNUUsmQjcgfrwlT6yj+Gf7Xo9HT08uUWG97p9gEd
	8va3GwTRnSUDeznLCrkl6vB2lhstMxRa2PJoB8hll9pcx7YkOynoiOl8U5pVqX+teqhFXKVdVTz
	PLFTNygeBaN9BlScmONPgJB17Yq0Z9iEHFaRBDTLOnI8xjGVwsVm22kefZpQ3LQMQH2rqTmJuGd
	/YXp5DAPs0x03tDc5vTtz3RFyggiJrupENFbiqTJh75JC4BcpIxXDXdflv/we89NDnTCfuVEkXs
	Tgsv9Z8nMe6779elHKUe/7Su9mLv8L7ZnHeLlXKfga1EYPQYy4WHBOlSnEpFnH4Cp40tn8CqwEK
	p5YIXD8qYSkQLXBb8r1vs87JLF5VPbOJqrbxzCGyahKJLgW4uBKCZj54ly9vJfiRU8+2+V0nAN5
	hI9ueQPurdhXesO2paBmlrJv8Q9GejiI+NOFd+kwdMjUM4DHWsKkaQDWedxuBv9YYa5vQL78nJz
	BOii+1zhjDDaC8JML88eWsktfoJQ61GtB7C5yyFkP1hisyhWo+WOkDBrDmCfRzO47f5VJuwiVRS
	49jUmxx+0qZyqZTl9M9Oy5dD5du/VGiiN1Bed87rxtawW0v8
X-Received: by 2002:a05:6214:c88:b0:924:81f0:39c3 with SMTP id 6a1803df08f44-9249fe7b624mr234067026d6.47.1798208123045;
        Fri, 25 Dec 2026 06:15:23 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm27158566d6.11.2026.12.25.06.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:15:22 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Val Packett <val@packett.cool>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] phy: qcom: qmp-combo: drop stale pipe_clk disable in qmp_combo_usb_power_on()
Date: Fri, 25 Dec 2026 09:15:06 -0500
Message-ID: <20261225141507.27527-2-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225141507.27527-1-lnicoara@thinkoid.org>
References: <20261225141507.27527-1-lnicoara@thinkoid.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_061524_403491_D67D9166 
X-CRM114-Status: UNSURE (   8.12  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit f546912bcac6 ("phy: qcom: qmp-combo: Move pipe_clk on/off to
common") moved clk_prepare_enable(qmp->pipe_clk) out of
qmp_combo_usb_power_on() into qmp_combo_com_init() and its matching
clk_disable_unprepare() into qmp_combo_com_exit(), but left behind
the err_disable_pipe_clk error path in qmp_combo_usb_power_on().

If qmp_combo_usb_power_on() times out waiting for PHYSTATUS, it
disables and unprepares qmp->pipe_clk that belongs to
qmp_combo_com_init(), causing the subsequent qmp_combo_com_exit() to
trigger clk_core_disable() and clk_core_unprepare() warnings for
gcc_usb3_*_phy_pipe_clk.

Remove the stale err_disable_pipe_clk label and return ret directly.

Fixes: f546912bcac6 ("phy: qcom: qmp-combo: Move pipe_clk on/off to common")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..d859557faca4 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4410,15 +4410,10 @@ static int qmp_combo_usb_power_on(struct phy *phy)
 			PHY_INIT_COMPLETE_TIMEOUT);
 	if (ret) {
 		dev_err(qmp->dev, "phy initialization timed-out\n");
-		goto err_disable_pipe_clk;
+		return ret;
 	}
 
 	return 0;
-
-err_disable_pipe_clk:
-	clk_disable_unprepare(qmp->pipe_clk);
-
-	return ret;
 }
 
 static int qmp_combo_usb_power_off(struct phy *phy)
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
