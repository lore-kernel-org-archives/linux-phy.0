Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD96F606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 23:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=As/7VhSw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIc6ipB6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gWPgRzz4T8n7yshDl2SUabI6wNk4dFJoA251pfk+hRM=; b=As/7VhSwSM6VhaJl9HySzgvQi1
	sw9hzYCsxjyeFbSEXWcS/HWoMBLb9jZDaWxrRB4F21T9OdnUu5Re7OdlDkSX2Ey6/PQoq0n3rdC9R
	0YP0jqLc4SUS+9Gv7oAoq7GkY6ONd0DRXZMW1c+VqrgWwj4sLL3/POgsK6DuH5Qi7SUKxBE0uAFQ2
	YDa8NbMeJgLXFoyJYdHG1O2xEePs56qWAjAaJVgclSeG4WcCLava2Qsr7GivOWdtHaCgMAi0CaEjo
	LaN+1PlnM2P2FaKwZODeJ9y+Pobv63gjVB+1v31nK3HqFZ2aW0BcSc9pLhMnuKQRPkP3K4S91PFJH
	kYValAoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtKV-0000000CyVu-2T9o;
	Wed, 02 Dec 2026 23:01:39 +0000
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtKP-0000000CyVZ-2rTy
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 23:01:38 +0000
Received: by mail-pj2-x06.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so1546332a91.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 15:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252492; x=1796857292; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUO6OhCunXc7Ptnx5tqN8AOtl0361xB+DwM4LOfrQDI=;
        b=FIc6ipB6vadObA9m4amdjtHNAdFWHWSRQ6CP44R+DW9Wx3msIGzfIc65QRF+MsvWYl
         T45vuKMO8ZSQqoPss4yAdbF0HWuJmqBZ+sP7TpeJ2utxK9/QlJaNXvXlYa7ikng3Q3cD
         BTx4B8TZZ4bEkg1UDZUBv6oa4m+QLx7HgOAn3cg/LiQChSIQLWGNqjwB6wFSE9fL0WrD
         MvHhOU4VwdjcerPRQ7Pw6oOY1/19253BzP5z62895nlX50HUF7tr7ml+lejd+44ab0rZ
         F6uq40+AMJ1LFWJHeHjQ338a3YK5lRY5mx+rNTA7sv1kzDdCcOvFrhMaS4oXAzpORsPZ
         rnGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252492; x=1796857292;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUO6OhCunXc7Ptnx5tqN8AOtl0361xB+DwM4LOfrQDI=;
        b=ohDOA6mzHeaUzzKmKvDu0Ug5Z1HAcUULE3vf2SkeeFK5FuWC9+2V5uTkZgvLHWiPgm
         gyfMbZbY6TEGft75vLMcR9CveBM1VswFcBWh/lNisKLDQd624nDp+trsaExPfDkiYRUy
         Ov4OeceZdkS+HFnE0HdAOpF9RpcGg/ZKMSKw4A6y76G0l1Ui+/xAKHXy+FlF51Pw2eFg
         SdSyaz/FuLMj3kPanPTrNnLtj29MM+7Inx63AKz9Xn46M7DhA8N2LaBEh0BQOaeUWtQq
         BAtyBa+w9QPj8I30QicL4MY5BxIFQJUqeiYhib1M/cWvRCj4PeGC/Hh7zAlm5lmJDXt3
         DuYw==
X-Forwarded-Encrypted: i=1; AL+hErHPTzVGFmZRfh1lDckBGSOvEezIvrbWXfEKmRicm5lNjXMp3tV5URY7i+u/k6bjm3uW2iy1zy6paPM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8mfBt9i1gtK46ZcNniVnO7wG7ov16qxlwftKKESJa+hZa48h8i
	m2DZUWlMDv4kM+fw6VXBJGgZtHmaTvkr/2cSkxNImOHUc+d4oh1bmPkF
X-Gm-Gg: AZFdTZfdtrTY1my585RXiFOtueaDOEJZeXf05gO9zshZp8YYncGB6SJxzvKUgbpWaTU
	jqQcChdECT8Y8kH4YIPtQNYR+ncKt49L36ASQ0dq3JudRQ8YUm9mGexQ3SnmHSqndcz07M95nfk
	xWMiEZ52uVeGXJ2CIFVO+JMT8oZCrPi98ZvFelNyDgNoDo0WzRPLoDW1hu6jNlXYHjg2dSAIhu+
	aNcX1D2c5Jvm3UACjpATftApma6TZ2HFm6JlBlBGwxuE+67NlK6JPs9KA6q+Ez9Zdu5mji8iYJ6
	ZUIxfM/qxKu56uPss8Y7RIsHVcrXuSNBW0uHwdy53DBYqLPKPHXbmPwRXJf26vlpA31rrkRtLOh
	dRglPKHXMY1WTZ/B44xmPtqNN5ITvQlEAZ0J0va1+pkuApY9hU4vhcUvy8zm3PGIgS+AxAXal1E
	ObsXTSRQ9Q4KsKkF/DQGtRReIfcJpuCLyQ30/A8015zDMKyS10yJ2YuztuP8NoRDXlF2ptlfbus
	Hd0VkaJzVEqPITIrgPP77zQwtxxMyHtum6QRT+oP4P6h2wgVbJLlGsf8o86qB+ndV//KIfY/bMC
	qpeyZoFdJmOlqxUlvZy2Nhl2LanEm6JzRqo=
X-Received: by 2002:a17:90b:5109:b0:3ac:97bc:4c98 with SMTP id 98e67ed59e1d1-3b41c9bc501mr40098841a91.64.1796252492440;
        Wed, 02 Dec 2026 15:01:32 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c79a37b1sm1192782a91.16.2026.12.02.15.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:01:31 -0800 (PST)
Date: Thu, 03 Dec 2026 07:01:27 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 11/16] drm/spacemit: add Innosilicon DP/eDP controller
 bridge driver
Message-ID: <57710dec-1ecf-4bb0-a2c0-b7a5488738bd@gmail.com>
In-Reply-To: <sashiko-outbox-239616@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-11-ce6cf7988202@gmail.com>
 <sashiko-outbox-239616@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_150135_949384_A09B38C0 
X-CRM114-Status: GOOD (  22.33  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 13:01:44 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Medium]
> Should spacemit_dp_link_priority_table[] also include
> {SPACEMIT_DP_LINK_RATE_5_40, SPACEMIT_DP_LANE_1}?

Will fix in v5: mode_valid() will take its limit from the table. I'd
rather not add a 1-lane HBR2 entry without a sink to test it.

[...]
> In addition, when dp->link.use_rate_select is true on eDP 1.4, neither
> spacemit_dp_bridge_atomic_check() nor the loop filter in
> spacemit_dp_bridge_atomic_enable() verifies that cfg->rate is listed in
> dp->link.sink_rates[].  If a panel lists 2.70 Gbps in
> DP_SUPPORTED_LINK_RATES without 1.62 Gbps, atomic_check() picks 1.62 Gbps
> and atomic_enable() power-cycles the link, programs the PLLs, powers on
> the PHY, and writes DP_EDP_CONFIGURATION_SET before
> spacemit_dp_link_train() rejects the rate with -EINVAL.

Won't fix for now: it costs one failed bring-up, only on a panel whose
rate table lacks 1.62 or 2.7 Gbit/s, and I have no such panel.

[...]
> [Severity: Medium]
> Does a single timed-out DPCD access stall for 6.5 seconds, and does
> spacemit_dp_link_train() double that stall by ignoring -ETIMEDOUT from
> drm_dp_link_power_up()?

Will fix the second part in v5: the training stops when the D0 request
times out. The AUX timeout itself stays.

[...]
> [Severity: Medium]
> Does !drm_dp_read_sink_count(&dp->aux) treat negative error returns as a
> connected sink?

Will fix in v5.

[...]
> Also, if spacemit_dp_hw_read_sink_caps() fails (or if
> spacemit_dp_bridge_atomic_enable() clears dp->link.max_rate and
> dp->link.max_num_lanes after sink_lost), dp->dpcd is zeroed while
> dp->connector_status is still latched to connector_status_connected.
> Later detect polls while HPD stays high see dp->connector_status ==
> connector_status_connected and never retry spacemit_dp_hw_read_sink_caps()
> even though dp->link.max_rate is 0.

Won't fix: the capabilities are read again at the next enable, where
they are needed.

[...]
> [Severity: Medium]
> Does returning MODE_OK when !max_link_rate || !max_lanes bypass the
> clk_round_rate(dp->pll_clk, ...) check, and does the else branch fall back
> to un-narrowed dp->dpcd values?

Will fix in v5.

[...]
> Also, when spacemit_dp_bridge_atomic_enable() zeroes dp->link.max_rate and
> dp->link.max_num_lanes after link narrowing is exhausted or the sink is
> lost, dp->dpcd is not cleared, so the else branch here reverts to the
> full un-narrowed capabilities from dp->dpcd.

Won't fix: it shows only after every training failed or the sink went
away, and the next enable reads the capabilities and narrows again.

[...]
> [Severity: Medium]
> Can spacemit_dp_bridge_atomic_check() and spacemit_dp_bridge_mode_valid()
> race with concurrent updates to dp->link and dp->dpcd because neither
> acquires dp->mode_lock?

Not a bug: the DRM core holds the encoder's bridge_chain_mutex across
these callbacks, and detect runs under connection_mutex. v5 takes
mode_lock in the two callbacks anyway.

[...]
> [Severity: High]
> Does pulsing DP_PHY_RESET in spacemit_dp_dev_init() wipe the PHY PREPLL
> registers while the clock framework still caches 148500000 Hz?

Not a bug: DP_PHY_RESET does not touch the pixel PLL registers. They
read the same before, during and after the pulse on the board.

[...]
> [Severity: Medium]
> Does registering dp->aux before spacemit_dp_dev_init() expose the AUX
> device and I2C adapter while the controller and MPLL are uninitialized or
> being reset without dp->aux.hw_mutex?

Will fix in v5.

[...]
> [Severity: Medium]
> Should spacemit_dp_bind() skip spacemit_dp_hw_detect_hpd() and the second
> spacemit_dp_dev_init() on eDP?

Won't fix: the second init is what brings the controller up again when
the DPU binds again without a new probe. It costs about 150 ms per
bind.

[...]
> [Severity: Medium]
> During driver unbind on eDP, does spacemit_dp_remove() ->
> spacemit_dp_unregister() tear down the component and PHY before devres
> depopulates the DP AUX bus?

Will fix in v5.

[...]
> Even without a racing deferred panel probe, spacemit_dp_hw_disable() exits
> the PHY and stops the MPLL AUX clock while the AUX child panel device is
> still bound.

Not a bug: the master unbind has disabled the panel by then.

[...]
> [Severity: High]
> Does clk_set_parent(dp->pxclk, dp->pll_clk) always fail with -EINVAL on
> K3?

Not a bug: the names match the clock patch that Jerome Brunet applied
to clk-spacemit (see the cover letter). drm-misc-next does not have it
yet.

[...]
> [Severity: Medium]
> Can calling spacemit_dp_hw_disable() in spacemit_dp_shutdown() run
> phy_exit() before the DPU master device shuts down its KMS pipeline?

Will fix in v5.

Cody

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
