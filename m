Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6847606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 11:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ku5FcfVh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sjt8MSSV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nHEH4PepRk763sNkgMgUvE2Hl9NqOElXbj0H3XZRV9w=; b=ku5FcfVhfm2n1faCkYJPK5eaZT
	0gxslEiToWvl73CCMM8VUfEcsplpvtQc4NTV/6s185Aq125E6EnZ1tfPz8jzrN9C2x8Ge2YgWCWKN
	CruljOqh/jQR9If4fEjiPnpsoifTQ/HiO0+AggK6VJnnWxze1Ho31qyYYB7fn1x+F6CICiCFioyke
	z5o4vC+NLJupeuIkJCJOCKuMOAw6RiwV1ecL2uhv60UxKfmBySerov/ws8L+aBAsiUOHWWI0p7tfX
	pHx0lS3wKKCp1ypcFnMLu+1j/BNLJDwd306MJABzfWqpy0swSFdcRVOxlJWgMoWrGJeeL7rexTQGy
	BUA7+Wyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM78-00000007bzU-2WJD;
	Tue, 01 Dec 2026 11:33:38 +0000
Received: from mail-dl2-x01.google.com ([2607:f8b0:4864:38::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM75-00000007byL-2ahs
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 11:33:37 +0000
Received: by mail-dl2-x01.google.com with SMTP id a92af1059eb24-1b56273f6d0so663291c88.1
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 03:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124815; x=1796729615; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=Sjt8MSSVHSd2mM/FX6dE3f6ifpTsV+7rMWZ+X+5CrojgDPP6VH9KYq150CQjD4XJ6o
         gkXpeOU0/NYeZXkjJHtH+6y7IhxZGAVxbzGl7W4krutcaxnpZnTDsiYBmsE7XFFdSs/o
         OumiisfGFsoHUHrCCfhxostbSy+xhYXwzSdbGhN/QtiT4/GuqQdTy6GrAkSxibPwaXQm
         /XDzYrzPuuhacQ429/cvwAWmoy1Xa3vAk5QwAen/dxKMx1nmYY9fPnhDseJe1IjXscgy
         gZCGRsNTHoPmS3vCXvsGgQVz2NZ3vcupo4uyJpwl46dCVl1Bid8gD6td1wi+5imlcjNA
         vyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124815; x=1796729615;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=G9jTBWAl9ZkOh/vnr6zEcu43PDXflZZFzRGyKH+lyzSwmWc4orNfjQyhFYie4PchzB
         NJnjq26nyVNuG28G20fu/1ncnJ52j7QfGXI0yhWGB1kiE0n+vZlOh2tVVdo3aoupiJ6D
         vM9rS3T2rhBrplGpPPp/XNwlqspABencyfKysPkeFZk5E7tqrpkC5jMRbKcO3ZofMwd1
         fbYUsJWEDRSuoIWvV+VqF39zaw5NvTDwSi6mdwvIei2j+LCKZcGa8FoBTthdljlYXk+0
         bhWgybLy4L7xpUZ1x3GTvkLSBsru0SUV2bcnsMgrabW0qzFXji4RYmZEgZmJOTaDjW+7
         ROSQ==
X-Forwarded-Encrypted: i=1; AL+hErFE/KJBqzlLK2DdXphxWYa8VuX0uKZMUMFS0BVM7jtihtgvAv0GOlQ09zN/8lTqsz8CcfADXN1Wrm8=@lists.infradead.org
X-Gm-Message-State: APuU4Z/iduaE9KMM67udmi6/15e2cPwKXIYeiDxD+/ceYcFFD6NCzgr6
	F3EwrykS5oOqe0hCx0soxlLcI7qCjN+kwxqhvYz0wEd2mWIM6XHATlzs
X-Gm-Gg: AZFdTZeEM2W85dU2lOaM20cVErQQMMlxFLhF9TgJu95yz/+ecylfFHEa/B9ghVvpqwm
	46J3QtvlgRkfrYgSnMfOD24CMH5k6o8LtGF193ntx/gci9q7UGbz/nOJx5wLm3OZeYc6mHYOz0u
	4CAKIKfTLIOoKnYBcmGp45KCyn/Lf8CnuY/fx/AlIqLmaLdj3qXaw2kHxXJ1M1OYHTJ0GU8vxcY
	BGOI8xvD/p7ovn+4gJR2sZeZy9C46kV0GECP1R1nrAW10d+Gby36jpqKmwmVRwMG2+Q1bQDh3PF
	XwNi7Uahi9mTDS1sVYNMEpHJwSfK79O/Ja6/rA3r6ch7bUe28epYJ9PIaHL+Nt+Uga98wtpmy2j
	IKAH/3awMmGMpKXeOJouYXX0/ETxMVEv/4+MSz/CX//uwzoJPSWaOhnVeCqiXFgCoCKJdUZ/LMi
	5Reok3smn6tDRS/dnEBE2h9Yxyb2MgZOFzAVSHoYk3++EyngQMp/XY2HlWq1KGMVlcb0odSYDoS
	FEg2FdT2yTtfVLlaodLOHJC4ZrU/RWNk59cH8huYm2Tes9HBSXenBFMt5tvfANzW4U+dWnnUjqP
	SF1/xdDor6R32U2bkvgajpaqkaT/CtMElMm/oHj5
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr35176350c88.40.1796124814599;
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm94590564c88.13.2026.12.01.03.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Date: Tue, 01 Dec 2026 19:33:30 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Encrow Thorne <encrow.thorne@linux.spacemit.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
Message-ID: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
In-Reply-To: <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_033335_656304_59AFA853 
X-CRM114-Status: GOOD (  12.66  )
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

Hi Encrow,

On Tue, 01 Dec 2026 09:36:25 +0800, Encrow Thorne wrote:
[...]
> Thanks for v4. I tested the series based on v7.4-rc1 on a K3 CoM260 IFX
> with external DisplayPort monitors.
>
> Normal modesetting and page flipping with modetest work at both
> 1920x1080@60Hz and 3840x2160@60Hz.

Thanks for testing v4. v7.4-rc1 works as a base, although the series
is made on drm-misc-next and applies there directly.

> However, I found a recovery issue with the ViewSonic VX2762-4K-MHDU.
> After disabling the output and allowing the monitor to enter standby,
> the first modetest invocation fails to restore the picture. Terminating
> it and running the same command again succeeds.
[...]
> Could you take a look at handling this transient HPD loss in the
> standby recovery path?

I tried your reproducer on the two monitors I have and cannot
reproduce it. I would be happy to talk with you off the list, to get
your logs and to send you a fix to test.

Cody

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
