Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36696606A336
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 20:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1qc3xFaQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=efKg2hnx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IsQlEukW+BbfEk0VEO+hA1fG0bl2abbFMD/QBRH/MVA=; b=1qc3xFaQ94bpHvCV565jJh08mO
	cyW6n7tYDN14vu4A0tFZ7hrt6lhE+HT3cb5/v4YDPJGW8Sm2tR9HWD5HRCpxAsSd1hvo93rQAqzq4
	llJKZWKHYnlElgxUE+9BbglkApgo13TS2PXEtnSDSS8yMIoLZ8V1OLpUou/J7tLCPutzTTB5leaju
	pC+w5cSEsQqewsfhu2M//hTkJWJ9Ly/SPIhojZrPsoWdKpmASJcQZfrTx9Mnd1YtFb8FgR/tVplWq
	3YUwpW1RI7ZtA/rEa6ew0DCocyopVB5N3ry2BW8gjlCnulnbDZeYHCt4R4zlulSNuaWNG8WIxGSYP
	QGT6cNkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6mo-0000000BXJu-3ukk;
	Tue, 22 Dec 2026 20:48:42 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6mm-0000000BXJ1-3E7i
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 20:48:41 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1096232f8f.1
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 12:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797972519; x=1798577319; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BDmSoRuhoJ61wtf9/0z70R2J3wEY4KO/NEQ5nt+9ong=;
        b=efKg2hnxSr3bbtA/OdGpEhOHToaVSsVOjUTIIQ/MCsahfzLpwiXEK7N1F/zq5H02t8
         igTxMkrx4GdKjIIuMEwds/Xsna517Qwf3TOWUerrfD/tPFLP4lGFjjhx8vjdoEgWIrn1
         xv4AYv6DFJb3DMiyMXxiVHb0XmkWKQT6Kiuv6RKJb2aZwp8f715u26T9cCpiiJ6Tcbbt
         TH6fu7FKHuhesyauQrJBTMBRtofJNOT5zRmZlpq0dyjFLrZDZWRHj4Nz0YyKZr9xlMNG
         feJucBRNlni5x/GXpSw4108tN3ZKFvrY4+Av1t+7iDTPqJXhULK4fhzK65YmtN6L6q4k
         weWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972519; x=1798577319;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDmSoRuhoJ61wtf9/0z70R2J3wEY4KO/NEQ5nt+9ong=;
        b=tCALt+HYlFE0P3j+U5GYCyG3Ms573rk6u3TFU94z5CmyXiaUAAdc9Y0qbZLyj/gD3v
         bjwHsFnaQ75yDlXvBT6fPxQ4xGuNOuQOvu4tLiGsjUrR7Ds3LDZ73H2igacH1yrYX/U9
         yS0gixW1pBffyLqdIz2afvkxPGqcyHzA+6c1Mle70fQL+9fekY2Xz8cLUX508dMpwjAF
         zoGwlYKkQceUEPuHXnyk1rPRkZzs0hMy1VrVOkVl6BqJgmOsMcO0Tws7fvNWXsuFqEdJ
         qcfxBIYK0soi1ZcyncFxvVIW/Beaz1UXR7me2dMjKT9lIEk6mWWiMWmI9ATuzOZIIFds
         QaNA==
X-Forwarded-Encrypted: i=1; AL+hErFyVr8xht9Zxy5z1kL0Al+1KO3lBtY+bW9qRpgl8YeNRqE4F5Uwq5Y9lXdohgxffLQXBn6mssEuPyU=@lists.infradead.org
X-Gm-Message-State: AB4q+uEL7tsl62ETjc81UwIR27G7/9rrrjogP3e4hbF+hr46DJEIcskF
	UplwFPKeIz8aJMovY0hMeqYzbYX6TYsLW1JCTQHMSp65yyCx3RJKeEo6cnEk0qOoHZv+Pt1zQTH
	KqEtea+Y=
X-Gm-Gg: AZFdTZdI2GsnvH0ouuC5OtrPHNERXro41LCWr5FIHRkrtqdTIb+fdiQKtdlfj4ql6E6
	rf75XktOhTmXwc7piD79eEVc0DTSsYAN+Kz8ukUVVfLcNxOaukzvpjqKJjZgsKbf4gjGfp9bHIB
	3Tlca3cTDOUYCg26mKM79z3LlPWPH86CllIWXdeOuy/4R/pQzZPSmr3p+L43sInlCcxdVRQ67SL
	9O28Ln3o/BzRjrv4AdwMNrhn4t/xaU18mRI7gk0mP0jOMPXW+jFw68USoyjDoYc/nF3tq1w5TuT
	JS8Q34BnEORAprAJHXKMfcymcQYYyKEZ5iYx4VmPUxj3FL7yMR+cwsnpGdc+pl0AsDNKS9WTzRJ
	QFYLLzKGECr1ruuIM5NYAy8ed7oi0/GJGnXUD+00Pz1MU3ieKktzmPnt7jJ2af2E/9fb59Qbz+3
	08re40fXeLnW8v557yy34la0M9Lbz8OEf17V90yv96/gEsXIH0ItMlqdZU6JbZSeVykQuIxTPjM
	Kn2M0pTxW5NaW4UgPISJ3iu0ZvG39lzUOtiuQMjif5QQCAA2bZ9wMctoFTT2Ue+kdBNOOnnCFgp
	ya+01KbRLTcH64XfkWSXVKV/97DiwWp4XxNakhgGsPHY5nxxG+0YGF8=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr6788204f8f.15.1797972518949;
        Tue, 22 Dec 2026 12:48:38 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm1011714f8f.0.2026.12.22.12.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:48:38 -0800 (PST)
Message-ID: <5287bc44fd3ae51458197a85ebcd58985b55e743.camel@linaro.org>
Subject: Re: [PATCH 2/4] phy: phy-google-usb: fix UAF on probe failure
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: google-soc@lists.linux.dev, linux-phy@lists.infradead.org,
 vkoul@kernel.org, 	neil.armstrong@linaro.org, olteanv@gmail.com
Date: Tue, 22 Dec 2026 20:49:25 +0000
In-Reply-To: <sashiko-outbox-284917@kernel.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
	 <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
	 <sashiko-outbox-284917@kernel.org>
User-Agent: Evolution 3.62.1-4 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_124840_834163_12EDB981 
X-CRM114-Status: UNSURE (   6.27  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-22 at 20:17 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does moving typec_switch_register() ahead of devm_of_phy_provider_register()
> introduce the same probe-failure use-after-free on gphy for Type-C switch
> consumers?

Hi,

Thanks for the review.

This is a known trade-off of registering two independent providers
(typec_switch and of_phy_provider) when neither phy-core nor typec/mux
drains existing consumers on unregister: whichever is registered first
remains exposed if a subsequent step fails.

With this ordering (matching other drivers such as phy-qcom-qmp-usbc.c
and phy-rockchip-usbdp.c), the remaining post-publish failure paths
(after patch 3 also moves runtime PM setup ahead of PHY creation) are
narrowed to small GFP_KERNEL allocations in devm_add_action_or_reset()
and devm_of_phy_provider_register(), whereas typec_switch_register()
can also fail in device_add() and previously left the PHY provider
exposed.

Eliminating both windows completely would require either
consumer draining/revocation in the frameworks or custom deferral logic
in the driver.

Cheers,
Andre'

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
