Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7C5606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 22:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u9qxYC6l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utJNmJMZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+T55REbR56HNtjN5eI1LP1y1fjLTourfmO82JjyRAvA=; b=u9qxYC6lWhEbnesyoMl0etEvVH
	0XyIX/GaKGnfy7znUx3J4/8GNQEBudvsmUgBK1nqguyYK2sGf6Hd4MlYvQMGvsgNIjXQQdIprORDX
	QlqDla1Hrl9lgXJEnYN4jL9P/nIri7e8LzJPd43X7f+KuelZb9DWETSwnhvcGEv6btRdegmpST4vF
	EGT3jvOpZw6CKqpac94wZ/3J9IFdTMqX0Hu3IobehExEn54WCA2hbrjzLCXJHED4J31gjq1p6qkWY
	yOm9ZQ9HCrT+tCBJ7XMzF/sfrhMlynblNDvbeQ+z0OY6g8lsxJ0Zfo3a1skxedVnod3s6vIXmZ0i4
	rcrZhLiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtCp-0000000CxKZ-3cnN;
	Wed, 02 Dec 2026 22:53:43 +0000
Received: from mail-pj2-x02.google.com ([2607:f8b0:4864:39::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtCn-0000000CxJg-1SsK
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 22:53:43 +0000
Received: by mail-pj2-x02.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso509520a91.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 14:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252019; x=1796856819; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
        b=utJNmJMZT1jDqwarWhclF4KEm9WOyKiZcDH5WrHwplMQfIovteGg6Mb7oeFfQTPDre
         Eb9/rYDbHiDohkdhKBlibv/uEEzgTMjDAodtJEbNWBKRcgKwjxpBUD3/GZltGZcvIv7y
         4uuCcdpeDeIxvRUHXJIolsr7yeJucEY2I8fw9rkeb0l1e5rVKDr3aMzkiBYFKM8budHL
         gm3GAIfqY7HntPp6wtVkRKuc6vlVQGH8wSb4QhJ98dXerWLC+lAJWA2GojO918AbhOdP
         vUu+zVbLjRUBwcPzgePBQ0pc46A9tlHKIdWZ80gMmxBkaPDnzUMZXDddhDsf2MKmAHoL
         wfiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252019; x=1796856819;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
        b=Pzjaoy/Do0ib8ki1F8Y9ePMRq7jGdpGT8uEkEtYywlw3sEg3PoZJwET9K4ZueZA0yu
         1W/wcwLRQtxz9i+nB3Th3uHoXPzC9NkDmd+gTZw8SKHbinl73A9EUBgFx34h5xHlW3Ih
         YGuVu1bRwLawJYcLMt+I2Kcql50R9kU09018XjVX8dUcdatm7htbL20KVoBWqEROPEXS
         MxSZaL4wbWUJQ+0Pd449vZpZhYiT+sdmS+eoDxyhgGTw1tspG1HLOu35JrxiUs8HZ4Hy
         w5DTyhpU3CmXGenm1FLVbdkN3AvPzZpMOOo9a5G0xT9gM0S6Zl3M/QHI7YWrUbU8hjGV
         TOwg==
X-Forwarded-Encrypted: i=1; AL+hErG10dGZzREStTkEtsPTIaDdmFJrJYY/E7vxfURSG6x2z4rO33bTQUcSj/tk8tGoLxQruIH8mARWKIg=@lists.infradead.org
X-Gm-Message-State: APuU4Z/1tWJZ9qufZ1umiMGy7Mzs0A6DIHNZu0IQh9q2Ue5AHljOhwXR
	1DhyoPqdM7qqjt5xv1fFhhBpP51jLk76HMIZPeIqDqRTo0+6a9sXSpRs
X-Gm-Gg: AZFdTZfnc0V2kKlMIx6xzijJN6BYIyxeabW3CXFus/ZJLeXlfeSv3rtsiwndcOGf4Vx
	3QarTWohVRXvlEjB0YJr0TG0UlGEcU2/1s7iMfeyfi5ikUpxOSVj3ES/fPUoaMfnnhbpiM90v/D
	qZp0FV0YV97qUjDGHjoApCIp/3JoFMNAPDJwMOMU5I8srJDJbM320czK2B6ZNcruk/Q5e0Sy8Yh
	Suos+saNnXW1gvj9O65+fYhZbyyIIl+9riJ1EAi/GH3128A1RqknqtDYgfCYo0kDFmWYOdH2pi+
	zjQJ4rypi5sijusl64p6Q7+xLep8qvKjqjyppfVofG8xEfZkIR4ZwAXRqHwy0qIanCk8KhyWcEo
	fONYaQsTmyF0l1+ZWFuFW7mB6SmdQ02TMxSnE2m8nl7BJNM/jAYcBIjnaxrdIvRQpqF39bgTTwP
	mqzyPbgA2mC6y3Mcpp3wir+5HKkSTx4Gckih8jcQfqtPnp5mWEAvmh4NnEi144UwRND641WubuR
	TGkxVV8PDwqPlM22wd5/Jtc5sYcOfqZgOu3HFuLyKj6DbjQSOJBIdOzrFbHeSNgryQ3O6MujPIf
	y3c3I0ymAj+VZH46ZI1Wr8vi3hWe8hJdUeg=
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b5728d2f1amr12451554a91.31.1796252019076;
        Wed, 02 Dec 2026 14:53:39 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm1163158a91.14.2026.12.02.14.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:53:38 -0800 (PST)
Date: Thu, 03 Dec 2026 06:53:35 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 08/16] drm/spacemit: add Saturn DPU hardware backend
Message-ID: <71cab97c-36c9-436d-9de3-7d4c39b611e5@gmail.com>
In-Reply-To: <sashiko-outbox-239607@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-8-ce6cf7988202@gmail.com>
 <sashiko-outbox-239607@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_145341_390590_CA79A5FD 
X-CRM114-Status: GOOD (  12.64  )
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

On Sun, 29 Nov 2026 12:49:11 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	irq_bit = saturn_hee_get_irq_bit(INT_CFG_RDY);
> > +	if (irq_raw & irq_bit) {
> > +		saturn_hee_clr_int_sts(a_crtc, irq_bit);
> > +		timer_delete(&a_crtc->cfg_rdy_timer);
> > +		a_crtc->ur_reported = false;
> > +		saturn_hee_enable_irq(a_crtc, INT_CFG_RDY, false);
> > +		handled |= irq_bit;
> > +
> > +		/* The lists are taken: the next vblank completes the commit. */

Will fix this comment in v5. CFG_RDY and VSYNC normally come in the
same interrupt, so the event is sent in this pass, not at the next
vblank.

[...]
> [Severity: High]
> Can spacemit_dpu_online_isr() complete a_crtc->event one frame early and
> dispatch masked interrupts?

Not a bug: the status register shows only unmasked sources, and the
frame that starts at that vsync already shows the new buffer (both
checked on the board).

[...]
> [Severity: Medium]
> Can an in-flight spacemit_cfg_rdy_timer_handler() or a late INT_CFG_RDY
> from a timed-out commit race with spacemit_dpu_run()?

Will fix in v5.

[...]
> [Severity: Medium]
> Does saturn_hee_cfg_ready() immediately fire on a stale underrun bit and
> race on a_crtc->ur_mask_armed?

Will fix in v5.

Cody

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
