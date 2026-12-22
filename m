Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4EF606E179
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ubb1iX0s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+1r0eQ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	MIME-Version:References:In-Reply-To:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ze4VhpprUjrx1Z+d3vmhitBt44tBPpP5XKmThNIM3L8=; b=ubb1iX0sGIKWRsHp5KB2GNf6Pv
	ej6Kr+irXMh+13aNKCoIza4Fmawo/kii+uLsX+XD2xK58sPElAcjpASuK4HpDvXSM8IDV807r5XyD
	yPucevc5iEgwpJsc6aVHSQpb5UMqFCiegaFzun9LeGuIZCrxUuX03dOjAE6JK/aw0mON57XWr5bQB
	bYrXHjbUu360wrkS+QXHDxsy/M51CI87PGUwlSSZwFSje7UY5tEAIBijyaA03Q3LVpW6lpAZI46EY
	I49C+bOqGIF+IImwEqR5aAu9MuAWogRZ/mbVEntuIT+YCcQ2fSUr35VsfFcsa8xJzMyaz2ccT7S/b
	5rvteycw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2RF-0000000B0PY-3UKA;
	Tue, 22 Dec 2026 16:10:09 +0000
Received: from mail-oa2-x09.google.com ([2607:f8b0:4864:30::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2RB-0000000B0Mb-0xzQ
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 16:10:06 +0000
Received: by mail-oa2-x09.google.com with SMTP id 586e51a60fabf-517e8f05332so374325fac.0
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 08:10:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955804; cv=none;
        d=google.com; s=arc-20260327;
        b=N5LHdbTLS2JSSrhQVomK6f6FyiWO128zCMo0z+oqrJ5Uji/WOBXHgdrwmN7VZwoQlk
         wdNXysNFDwdiStCrYVli7pALyZnS12DFrAXFwM68AjRSBtsZLlHEpgTNzbzThxqyU74k
         UrSQ4YmpI6Xn2jKXBFMYuvaRLYfXbuifRB6Ijr2L/ongco1XMaW7O5com4ok0dlM4Rks
         k+VmFh+U/idYtKTeWWv9aRqqCxNwpyseQRhSsLm7Du2p8T3U6l5U+J25PpPCjE5OEoZQ
         em6k+wv1ww6heilpnYsiVSkzUblQ5wLo1mhb2pF3lASPrpW5j9Mm7gDxtYAE6ert3/dv
         v4Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        fh=C2KsHlcMUFt+9lPmbeTLfmal9xMmyo6U2HYNWqLXrjY=;
        b=IjTGvJuH/B4cNpVuwMKwLrqh2Xo6M4nLL6tClHZ48sabfV4T40TEgzEoAKQD07Hrpv
         thrjPAv2aOzR0oOydyAh10yrKJkZvd8nm/+GXfVjd3wuTWBj1uQ1507XSDFGoUeDG2Za
         DWpoHrXERnbmiElL3Oje1TVbLZwGfiKR8+CW9aMEWnstjW2fp7R6t/I9alIGAKXujG0U
         1e1kgX4574yCwsuv47gZQRVDP02NLhsJG8wAtuUz+XocXv6WAYVb/hSZa+KEwUaoZie5
         p1QCfqLaQZobXyr837vRveSKk4TUMtrAtKwDe8Xa1r9MpTzlgbgvVJgGUbTWwCwbuU4n
         f60g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955804; x=1798560604; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        b=D+1r0eQ4nWgOHig1yjxqwis5d6kXhnyXsiXs4Fz6aq8/8bibr2FqexvnPRvKfc7mf8
         Q3E7i6LeD5LFUxcycGtB6gBPF3aMCXONKkzQTt+1wiAsvVNthRDvoOB9T/9kTROcYeUg
         F8SVWDJ9WU5/LwYyQQOGicJGmPy0feTOvN5TGs+VkcLgkAMFcFRK/AoOGYJruHxC4Z7J
         uH6y4mVdLlaTD9arcXwW7nMCS+Gkzx45L7zf8jdOcY4aSY5a2VfdqDUJYe1SohSFBDT5
         iuHZErIO9NjmJ/F6aUwU/IorjzgnE54Zof7vBl1ljMKSLgufMQv5pkv9NsgrgPcNo2YC
         rRtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955804; x=1798560604;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        b=AlUqBHo/1G7eqffT29UCIaSGCZPJfnKg6VB9krhuQSnvQo5t8e0TB9HGKQkIOTdiSx
         z0X4mldc0b0apxz8TQTQ2mXFjsrHYaqZbXHcN+lHhUnimqHnVFAZ63HzYt0NF2OV8zx7
         nPbtt2r8mNs6R6/EMAxuwueZzOFCUwuG7jfImUWv1q23BQt1j/nnses9zG3rJIWymirI
         NiakoQlnwAMxdOd61qkCfN/S6Wph8HjJBn2wQhXjZEAl7PaRQ63xDvGXMCpSKkqXLwzY
         89d/hS4QbNFMB7eiVgzTDsHBi3FGJ4zgfdYu+p77zaDRrt3Hw5y1skyTYvS8H7P2J2Hp
         RK4g==
X-Forwarded-Encrypted: i=1; AL+hErGfntAkDw/IUu6NwaFOQMTzkE7sgBV4HJTJQYH0Op0/R+Uo+2ub6VuX7AEjnJyTMNacQpNY1aWgRjc=@lists.infradead.org
X-Gm-Message-State: AB4q+uF6bYD4IVPTzzIhM8/yhbHj0n3wgMsaYdRZMLkR35k75dPFsSuf
	sOFNVAVCXidMUgP2eoU9UHhuv6DmMurZEuiAQQXIEOJCioekiEFwR0ArVoixkXZZub8KhCR31WM
	YLIxvWUMEuB8kfmCgU458IFgLVDA+pLjsSplKn9J7o1ED
X-Gm-Gg: AZFdTZfZ8BTaAHjnIgDsAS7BGDiLdA20QkpRLpqPNciBvqnKzekYwBDa1rRN75yQePf
	9VNMLMdHDZE9y/DwARqQ9q4Cs3pXXCw0GWW0aHkNwoL3sUJ/GUVKFMArcQqaHmaz4VvaXUJ+0nz
	ZSwl8JlsL/eDiiqFKSSM/LPi5s0vbErliLnHrbeGf5n9D+WhnBfWQQ0f8i9asIOhPQtQ3z2uvq+
	heF2o1r2tE7JcPTukm0+9jrP2Y9meJXmF7dUdWcvBvMX4l9ytDS8kkEqv2v1+VqOFBNkv0e2Rdx
	fOJeE9pKhh4HubPGoy3x+JwYaG9tRIiP5npORSr/TPpQ2Eh8XC+x7mSfOOo23a9sx/5gKYUO765
	ic6/WpnZ+wUCzwK1laRc5SYW4NV4LOXluOCUc8eU1ODQu8SUtPqgQQ5t/xQ==
X-Received: by 2002:a05:6870:ed8e:b0:42c:49c7:a499 with SMTP id
 586e51a60fabf-51a72b898fbmr2060063fac.3.1797955804059; Tue, 22 Dec 2026
 08:10:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:03 -0800
In-Reply-To: <20261221-didactic-naughty-bettong-89c3b4@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com> <20261221-didactic-naughty-bettong-89c3b4@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:03 -0800
X-Gm-Features: Aa3M54omrsXS-3p1Zst219C81yjVQ192cOrsEVyKCWq8UJ1yNsYshIS6m1NuJwA
Message-ID: <CANiBRxdfM7xzq60Z4=WG46vSdSp-_qtGHmRwgoWp0TxasKRbfA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] phy: samsung-usb2: Add Exynos7420 HSIC support
To: krzk@kernel.org
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, 
	devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
	m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081005_278802_3F318D0B 
X-CRM114-Status: UNSURE (   4.35  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

> You are doing here way more than new hardware support.

I bundled three changes to the common driver with the SoC code.
The new power sequence sleeps while signals settle, the additional
clock paths need their own unwind handling, and the internal HSIC
link has no VBUS supply.

I split those changes into separate patches in v4. The locking
change affects the existing PHYs too, so I'm checking their power
paths separately. My held local draft also fixes HOSTOVRCURCTL
ordering relative to PHYSWRSTALL and clock-rate rollback/restore,
but remains on hold because the split doesn't resolve your question
about which clocks belong to the PHY.

Best regards,
Jiang Tianyou

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
