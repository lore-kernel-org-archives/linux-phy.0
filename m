Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFAE606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 12:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SakSJHE/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AX10TzNF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=raNf0EhZaF1jootTov7NLWrotYKJL3g9bbNyAeLHEKA=; b=SakSJHE/J5fEZadyt7aNIMUpAD
	VwBJOWQwRRwg4e5ZwnVXtwy0haWa5bdg7Dk6wxG0Dx77x5bBcPyETMvWfSvv5+kyFWMYfr8JnC1Ln
	frrWEvJLsrP1syUPQQQL2lFBl+NdNx91IGjcBdbXVQHKfTdlTEV31UGLmIt6uBbVIEMx4Un0lUSzp
	/qCwHx9Tr96V3WjqVhUkhblQ3HgQcOjoJukfOKpUN4j3zKeajHX251vfaT/6bRgBem87MFiUcExQa
	9BezMqql0rFRWFoiTTGXvxx0/Vi5J26SeVzcelYXNLXglFdO82AJQYTUkHZHbF3JJNPqIv/hL/ERG
	e3dl2z7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjcy-0000000BVUu-22zL;
	Wed, 02 Dec 2026 12:40:04 +0000
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjcw-0000000BVUW-0LFr
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 12:40:03 +0000
Received: by mail-pj2-x06.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso4862891a91.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 04:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796215201; x=1796820001; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
        b=AX10TzNFyqaMXmN+ZGiCWu201gTDOevwzTbZSA6Nypp0cpt5Ox80Qzk6cHRjqZdvv/
         OzeXuYt5I27ySYnDLv/2xFYQfToRT14i58L0JOCwraBKMGQ1KZBHd7thE4MMBnL4XYh2
         qZunwlv3x34GLK+X57GFzPe+ATtQzjIrlwU6iBpl0ibtUVos2AwVyqCdbS7cbADEGdlt
         gX2NDbyQDKNFOdycoSKac9ialPNdk8FZk4VpZl7ogzpnd4/MpnyThKahda01dRo4Vixr
         tKDaAJm0iE2Ssgsfi9DSO6o2Pi5SuvVXbpg3Jeg4CiFmgefhkxp8QLKLVPyycSKCe09Q
         DOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215201; x=1796820001;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
        b=ZOmnWT6nV9tdtNFViCjog+eFhuDsu2B+8kXFQgOtl8LB5NKV6/9B8H0dqeEy91YsAo
         AiiUQ+9BBpsnVkIM/8qkx+nsX/aWM6gJU4E0e575whOEkbnJNtc/2VlckLQSDzQLqdwr
         ljdQrK9jCGjCR1L7Qi1+7o1ZBvV7QBS0i423W0f4Dtx/9hK6jWRLIsSTIBg41WNPC8jD
         TpnHWewWbowXB2CkDchXLa1S7iJ7fume7wkC9pEQXfCS9ckXTyRtltBwKCZoxC8hKAZw
         g9JR8Yx/UpB0QrYsDqTqLNsl5JKOWHeK3mj3/6ZwyghOUfaD2NkoGxU0mkEi8MlNw3ce
         hXbQ==
X-Forwarded-Encrypted: i=1; AL+hErHzXL9HuC6G4MQLqWE/C/ezvntbWhW0dxO+K1b9YSts4xd41reV3ax7kR/wSmjkRKd8XzqLZKWpo5o=@lists.infradead.org
X-Gm-Message-State: APuU4Z8bKFpqPM6yO5ociQlcIK2HAqn3jaaW/7Sh8HXZ4bpExHaD4dWx
	LuS48SLAgvkYnVBrJeE3aTyxUYj1nwG9ZMq7fJ/22KMg3s7Em3WqEMB5
X-Gm-Gg: AZFdTZersf+sUi7PZEXUbp5SJPD9Rcu0JrHM7E96ePXOkIZq6yeLnLv7aiNEFA6Z9ec
	IBVqLfmm0OTMbH9dlhdyQLv/+NBM9RGNjTl92Z+bB5jUTpxaHcVX2q6xDDGdz7QnU0kpxQQc4Lx
	4NVv9Q2jRgF8iIbGjUPbWlGpOTctC/JXnBxY8Djd8WA7rkv9Tz7ZGe6GQujE98JeQXMH15uyFSS
	CQOgsao44bXs9ePU23fpC2knMVYUVHaV1neEZEDCTjZ43oLqf8ZDg93K7piz/z9fXC/TsyohAAY
	Ys8sXa1l/4aciPXnakrNKpI1/9XlrPxntOL5bD+lGFf2z/qhOGQ8YMPckxf001DVOTLw8eGdeSt
	XFV6mLaHY56P144srsQQQvHNkweg8ZJTMtpwqocYMrWJK351oOdVKlHXGNnCF2jDMoT9V/GnTFn
	FV3gh1THE8uiT+dnz3HCsuopTNKkGDRC3+dtY0vSKhhhMiBjQ1EpGi43kDpnkhOeCrAiJA5Ymvj
	vxTqBawmAxPeOTfco7Ba0pDzf1UeTJCckSSQdR+LlYPIBFL+tIHI93KVhwxHfNsoyqT4panM0NE
	uKBHM9JqdhENeSj+FCX5xSBtvRKqqdzfJsA=
X-Received: by 2002:a17:90b:4c0b:b0:3b0:a38a:6715 with SMTP id 98e67ed59e1d1-3b41c95dd5emr43192692a91.59.1796215201165;
        Wed, 02 Dec 2026 04:40:01 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm65548156a91.15.2026.12.02.04.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:40:00 -0800 (PST)
Date: Wed, 02 Dec 2026 20:39:56 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, sashiko-reviews@lists.linux.dev,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 09/16] drm/spacemit: add Saturn DPU KMS pipeline
Message-ID: <e2c0b2c3-ee2a-44d6-ae2d-7e41beaee6d4@gmail.com>
In-Reply-To: <sashiko-outbox-239612@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-9-ce6cf7988202@gmail.com>
 <sashiko-outbox-239612@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_044002_142764_8BD839E0 
X-CRM114-Status: GOOD (  10.38  )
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

Hi Thomas,

On Sun, 29 Nov 2026 12:54:45 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	ret = drm_mode_config_create_initial_state(drm);
[...]
> > +	ret = drm_vblank_init(drm, drm->mode_config.num_crtc);

[...]
> [Severity: High]
> Does calling drm_mode_config_create_initial_state() before
> drm_vblank_init() leave vblank enabled on the initially disabled CRTC and
> allow spacemit_crtc_enable_vblank() to race with runtime PM?

[...]

In v2 you suggested calling drm_vblank_init() after the mode config
reset [1], and v4 still has that order.

Although the race Sashiko describes won't happen, I checked the code
and this order does skip drm_crtc_vblank_reset(): the reset runs only
if drm_dev_has_vblank(), which is false until drm_vblank_init() is
called.

So before the first modeset, a vblank wait reaches the driver's
enable_vblank(), and only a check in the driver rejects it. With
drm_vblank_init() first, the core rejects it.

I tend to agree with Sashiko and swap the two calls in v5. What do you
think?

[1] https://lore.kernel.org/dri-devel/f0b2beb9-d0ad-4870-812a-fef530a964c3@suse.de/

Cody

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
