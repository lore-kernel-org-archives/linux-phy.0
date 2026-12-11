Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22A2606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 11:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y4ihwB6V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCiKKtN8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AtZAwkwmO5HaA0rDr/hOq2/PgD/L16MIZUQwvYqvev4=; b=y4ihwB6VTwMyx1DI7OygfqnZum
	Mn5oNsbUziTirYSEvtcoiT8n8vQkgqNvUBf+/RfYfRvNO/KH9a5x7cwKgITcvDyR1E+bqPyacRdOv
	jomeQEPUvUlYDjzAuaY+qobskbI6dCo7EqtuuFBE7Bkb7iSrnvvzfbFcsAmPeJXyeVijUiOEsVwp0
	zRV7Kjk6nmmkKAi5nvXBfA7v5YIS3Vlj10d/h6Zx8Iwc7DbOg7nupFkw/jNHVjVYb+CHfFV06ItHT
	eQJVWaQT2uj4q3zXcftKsqUJKMt5h1TkdusLnq7aAuJBT7UJPuwNpcAq0hcL6fbKNsiQ57k4rCT4C
	LfNuE/pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyV8-00000000Wr6-1sPg;
	Fri, 11 Dec 2026 11:09:22 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyV5-00000000WqA-2dxC
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 11:09:20 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38699cf08dfso978158eec.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 03:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987358; x=1797592158; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=TCiKKtN8plVMOGCq9Wuf3Q1RSI6Rdv8XIbN1Q2sTf7swOrPCpZvbXzY4UOkfPK4I2m
         QaLKql9+37T3iXhRUJn7zh3ByGP5D6tyEjebPGpzXaT9XmniCT0BBWCc/xzcrhVTPm+K
         uIEDprYF4TVes0NjmLvGns+cRNkYQe59Nh7sn5wpUICwhdvOzcphLj1tM0xUVpVJmjRh
         7EMWtkQ3W1LPLTS52nckhyhJp4uI8ssXk0TfdxHYkogP/vVDMHte09mpaeh3VmL0H3iA
         Dv8e5Gse6CybfcNBPiUfIRm6+Rh4K5L3NRmqQ4KtHGr8JS6kY56SZXDfoysO4EPduOTR
         8CwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987358; x=1797592158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=RyMPVUEnOXMCxP1+6nJfm0a+RhcTk2mP+mtRmG5L5Iz5odZHe17V/h0TuJVqmSe0p8
         dIQ6nhD7zffzNje9GVbJ+RujDLtXdSTo6CXk0L8qEOYivF2nnvSeCakmyj7OmDGd/RtN
         sf0Wb6BpLEalPh39ZeDnX0fgnAp3taZUfRICVWTM62Wc5eZvrWYQPIFKsBNO709CkIZO
         GM1tt/DQeCDK/0RxasxKmnFBiKU70i9OoNeWFc2cn0JXc3yOzjXZyrvU+wNxfhI4iYMI
         N31Kp5nNxHsMnZ7zhlT1+F2YBYN+9VuBaCDaZSy7qyMZdp1uuumk30OBQDK7uLCsSlg1
         TXXA==
X-Forwarded-Encrypted: i=1; AL+hErEZ6DvntdUhMt5xx8baFJ06sbMqpykYGMNZEoNNrX3ne4xYsgjD4krECGu45zigJ4RPVKUHRbbsUjY=@lists.infradead.org
X-Gm-Message-State: AB4q+uGkN2Bmj1nQKKUGz5PlM/GCbiq81GXoXIJxmbD5YE1qHbm6Y1/p
	WThCUnRfa5xhl5rrtP1BUFo+qmmRU38skxXruP/LEpeQBOvYUgXizsEOAFAigYrU
X-Gm-Gg: AZFdTZeSeBQDWAlsRFAKAFO7I2s23IG+VZQePGCzMo5UpythoyfqrnDUcBEszHDQkgB
	WXBvoX9IuklIoQl5C6VAjBmHwHc0YLK8UKkkvB1PwtzAi8y73ajrwQvDP8u7A7yotGvKtLm6FA1
	aTWtS2/RkVCzd6tov7ngBCTzxbj/QyCz+QxEZFjzcAwApuKnHz4hHI9kmZVuILNd3PA5fsdeTOb
	oan57iVVVRbC9r7GqwEd5M7Td/qfDH0Yzkl36lmb3ymqdnRjjKAQrVkQDOGVrPBmgTRVGvaORb7
	vopm/fmtyv5C1J0mGYMd0wJODmPt96xcle3tlCuU4J0WpIrcXeV8d8iYyZYjqoyg35gt++ognJh
	PlC7bO6c1hIQIo77dmdrqvm9TVmMR09DBSKJjWLB6nDdLN70V3pjkHl9EWax5Ct4blILug860jo
	BCLDR3bXoFsvudV6KjLk2gwirqi6kdfWWvktEY+Z3d0GbUPFfpJDLqxUhTBozHCzo0ZxqAlVayR
	N3h4QoY81IzZL+ybImgUth4QBSEYvZGFxR0jh3aIIOFjsbWtriUPFwutLi/kK6ms9LKMzR7gcnV
	F/qM0YTyqNhPozO9cLaMP7HczvJvt7T0R83o/1dd3Bf1wg0UvmyVEQ6EkWM5NFbtI0L7NSBJLaP
	+1J8ckn1oyEcjETr3d/aLK8j59nnsf9wjvf5kVI1nh06kvr/e
X-Received: by 2002:a05:7300:6ca8:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-389e36aeff1mr1924423eec.38.1796987358272;
        Fri, 11 Dec 2026 03:09:18 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:2ed2:6e68:e959:a3ff])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf8dsm4784494eec.4.2026.12.11.03.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:09:17 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Fri, 11 Dec 2026 08:09:02 -0300
Message-ID: <20261211110903.39412-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org> <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com> <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_030919_669195_092DB6B3 
X-CRM114-Status: UNSURE (   8.69  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Fri, Dec 11, 2026 at 09:17:38PM +1100, Alastair D'Silva wrote:
> Thanks, I have rebased v3 onto your v4 PHY series and kept the
> standalone "allwinner,sun60i-a733-usb-phy" compatible with the three
> clocks.

Thanks for the rebase, and sorry for the noise. I was testing
against Enzo's v3, which still used three interrupt cells.
Good to know v7 passes without warnings.

Thanks,
Vinicius

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
