Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194A1606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 25 Dec 2026 14:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aIt2DFOH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=asImXXJW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PLD+YbC6ktZxXVGTzyysRDz9808NWOWRSofwH7UHCTc=; b=aIt2DFOHXSigev/jAiABlnF9CV
	3nLWop6aIp8D7+yU1kp4BeE3//VtbqQ3tDpjZz/dJ77nb6twoWmzJFEcHal0/PfzsKt0H0/V0G+r3
	tUqXbsjSNYxwuez7J4wEZ57ooNst9AXuZmkZfCfScE864guWWD1t9PvEd9BX/A9ZnPmQoOsvlTMXL
	WHp6fYTdzv2+Lqsh5JAIUaj0B9GAMgjcZoz1PGZ1ddPdGK4SOngXR5LaT3S1WpNRNNS1nSV86zwz6
	2DXYyGjokLfHtUqxevo9HSfoY0y21s35OyHh4oHVrkggi/DMQCKJcN6AthNJQVMQ/EpaxVdXkukGk
	alY9R/1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh64p-0000000GROa-3UBQ;
	Fri, 25 Dec 2026 14:15:23 +0000
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh64m-0000000GRO4-2sPL
	for linux-phy@lists.infradead.org;
	Fri, 25 Dec 2026 14:15:21 +0000
Received: by mail-qk1-x734.google.com with SMTP id af79cd13be357-94c71ef500aso281679485a.2
        for <linux-phy@lists.infradead.org>; Fri, 25 Dec 2026 06:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798208119; x=1798812919; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DRq8R9dAjcPo91tznbPTyt84IlkVIpuQYbY+bpr+r+E=;
        b=asImXXJWnf/MilBCg4ftx9KuveB4aKaeAvIiPHd+lVL+KTAIzVzL8KaB3U3WSVh4X1
         61XPUrlIoHP/Fn90aYxtKSZJO1NaNGSs9op8VTYtu0SJ8uDw4Wi0fQSzxVI5BzO95+N0
         H1Q5sbgg44u5Zrw54Tkf3ya1k6r7lu7LX1y9vRahLrheHaSHsSBsAOohEi7DIiyoQ7ag
         tvWyYg7c6cpiD8JPEs6KkOBTe2xZEwtHgXJMBMDOf24hF7TER6RFVYYeAGsqXQ3UBRlH
         S67v2p2Z9dAUSo4IGpNncCqnI4KLQjzXhGn3p+13bqqwfI2hPjTGZnrltNrV0wlDB/ep
         NBqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208119; x=1798812919;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DRq8R9dAjcPo91tznbPTyt84IlkVIpuQYbY+bpr+r+E=;
        b=fzR1+NqwCq2Si/Cv6BdSyXSFVI0aU07ZSebZGz8sSUa4cbMz7q2/X0FZBvtolsKoab
         hGkUiR9am7P3C9LduBWkuGXMee9DB/01vjs3LgLx1oyHAl33Mdq5Z8EFXN9d/SzmZZvY
         GEgGDahM29737vnp1N0CuXlJaJFGeI3kBZTXADfxEwhSUJxuURZ5dMFHLRGTq14hlaAC
         4h3+I1o+7MuWv7Hm8ybWUvSYMWKin1QvWwaAk3evYn3Oht5JaeseJzTzD7ncUjcUB2py
         bCwnrTIZKsNcrR+HswxxSIvzcw1JWaervdAm2YEySeXMjfCuPdgqYz5xzLO7BJ4vwg5+
         ywTQ==
X-Forwarded-Encrypted: i=1; AL+hErGYCwggOojrMKHsY7Djw8mJYRGX8e0Fo2vpYyJz5oZOFE15uJ8vv7uM7KepwvwQG5Xbe2uArohjonA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGgCOWFCdAIUxGC8U+qhCLSvOkAX3qxVDJ7wt0WELF4eUiu+vDw
	hg4qLw19eRo68C0hNnWoKJ7C7KRGVUdFWKmxKyrQq71k9lPShorgNLXQ+FCnOUuTAFlkEztjw8K
	EU4jJOjlCDXZ5
X-Gm-Gg: AZFdTZdge1OvLhRC/ZkKGhnuKFa5x1X+9fb3/BHlyeQVn5AVuwfFIJrkR743vMxkMDx
	xDud+9wGrAloUZs0kojjDjnGY2w8golEDh7KbH88Y1gi0hM2tMOLKe9B1LryelXU1MDAvE7704K
	JeeyFvEZLf/zh3EKKmWK7fngzPSl/SAlOSY6GT3KHrIupkHEfGjMYv+tr+EhOEBsUd8cEl8KYqG
	AAoly1hCUW9lY7J8M1Rvwks+hHdBQUvURpogYe2Q++8e7zoGYS2Phz8rz7cZplben5KfH8McwBH
	S5gjDwRZH7p68tMuSA0QcR40toP9iHFaFh0MYGe/k9LjLscuDjEz6H5PuPx19VVyZHb6ZbqjlkY
	9Iirp/nW+iDHUH994tRS6qA7vZAfjLEEWdQQyBIZlk3dbbZlybaklJHrHaehsbxo3gxdQaqGcLV
	2TaRwUJ2tTE/9RQ/quGTpIQoVoiJ44wClRt6sXdDcBMYIep7vtxMF44IXnCXPUDupCUWrvC5AZf
	jQ6Wpt24Xr+fxxyOpi87JXPxLG1EBt45YfHSQeZnTAEIFwdMJNWNY7b3nAmXYLsyzgXWY6Vacdj
	TQXO9qEjUkfDr5m8FLIcsGvblp3f4XQtcJdGXWW5xX8w/HIr
X-Received: by 2002:a05:6214:c27:b0:924:3044:757e with SMTP id 6a1803df08f44-9249fc330fdmr203302266d6.5.1798208119041;
        Fri, 25 Dec 2026 06:15:19 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm27158566d6.11.2026.12.25.06.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:15:18 -0800 (PST)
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
Subject: [PATCH 0/2] phy: qcom: qmp-combo: fix DP-only orientation flip timeout and pipe_clk warning
Date: Fri, 25 Dec 2026 09:15:05 -0500
Message-ID: <20261225141507.27527-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_061520_773741_07FA9C48 
X-CRM114-Status: UNSURE (   5.36  )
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Flipping a Type-C cable 180 degrees after a 4-lane DisplayPort session
on Snapdragon X1E80100 (Dell XPS 13 9345) reproducibly triggers a PHY
initialization timeout followed by clk_core_disable() and
clk_core_unprepare() warnings on gcc_usb3_sec_phy_pipe_clk:

1. qmp_combo_typec_switch_set() runs before qmp_combo_typec_mux_set()
   while qmp->qmpphy_mode is still QMPPHY_MODE_DP_ONLY, and
   unconditionally calls qmp_combo_usb_power_on(), which always times
   out polling PHYSTATUS on a DP-only PHY.
2. On timeout, qmp_combo_usb_power_on()'s stale err_disable_pipe_clk
   path disables and unprepares qmp->pipe_clk (which now belongs to
   qmp_combo_com_init() since f546912bcac6), causing the subsequent
   qmp_combo_com_exit() to double-disable it.

Patch 1 removes the stale pipe_clk disable in qmp_combo_usb_power_on().
Patch 2 reuses qmp_combo_reconfigure_phy() in
qmp_combo_typec_switch_set() so orientation flips honor
QMPPHY_MODE_DP_ONLY.

Tested on v7.4-rc5 on Dell XPS 13 9345 (X1E80100) across live
180-degree Type-C cable flips in both directions (reverse -> normal
and normal -> reverse) with a Dell U2720QM 4K60 DisplayPort monitor:
zero PHY initialization timeouts and zero gcc_usb3_sec_phy_pipe_clk
warnings. Build-tested at W=1 on linux-next.

Best,
Liviu

Liviu Nicoara (2):
  phy: qcom: qmp-combo: drop stale pipe_clk disable in
    qmp_combo_usb_power_on()
  phy: qcom: qmp-combo: reuse qmp_combo_reconfigure_phy() in
    typec_switch_set()

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
