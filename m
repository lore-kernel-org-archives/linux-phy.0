Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21685606A320
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 11:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LGvgK8FR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyhHUgrt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GeKx5Vm9VDw8y0SJBpRf2Ll0sVsAbRcdh8ooZf4CnXc=; b=LGvgK8FRhsBmEmur1PBtp10Jbv
	3Zhl2KAVB63FzhNyfCLx9snnPcJUYlD5Gh8pddgdnratKeDJcVc+deJe/IYYzbOvAKKvzOj7V/f14
	DiOjJ/PnH0/fUj1a/+UYGCBmOUl2dZ2jCQjuVj7+aRSm9ZcueDlnY/wGgDlJkJvVlx3dP16xS7CAG
	46zOPqwt3ROFARqfjEeM5s9t5x6NNfAklqcq2H95t31l85OOeulB+Ja64JxfLUX24evkoSePUoFM1
	lTQRmm45Jv9oPh7V2uoFmO+LNFTkuAdp3VM8guZYYKWqlVEFPesTVW9Fj4yIyP7Dua4FKqTfQ13w1
	vwW6E/JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM0O-00000007ZTl-3YMw;
	Tue, 01 Dec 2026 11:26:40 +0000
Received: from mail-dl2-x09.google.com ([2607:f8b0:4864:38::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM0G-00000007ZLw-02JZ
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 11:26:38 +0000
Received: by mail-dl2-x09.google.com with SMTP id a92af1059eb24-19305bcb6d5so1668222c88.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124388; x=1796729188; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=jyhHUgrtXHzATI4kWL/jXvudIdiPFyjgC1fdIXNGClRZCpnPEKsWbElmiSKWPOA3fL
         ZTP0bhyPM2P1cJGbiLiYohHal1CwAImWofJ0jzjXv5UkrA2OVftHrhiwACKU4JQOCQKA
         2jFZxzGRzhKpWdKxg1C1AneAmTfQoMn2cd2lY6iBlrtf0d8A+/px2BehBhG6qbQXY4xS
         m+yTmS1rJpWiHD4IYpOZL3vyCcvyhIaIZvXJEQrdLBSFWmrEKt4MYCrh41zIiy7NkScr
         smpSXjHlflD1FsTYF5myWu28rHiN0ccY+33qoECfRjARUjTfKYqJpLl28m0FgZx3uSq1
         o0LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124388; x=1796729188;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=ANEAqwA9oUlMUi64WOS4YzOX9Ymz1ntLQconfGF13NhbdElA0jT3uBH0ga3Rq9STCj
         kDpC5WmYsiNUblsC2qTl4j/FVVdv9xehKcr60wIdco6gyLAoLIb3ynfjjoQujxB3aogB
         0hOVo/eP93IKTYyF2lwi45BF5OXsEdBAHTZ3wbQgBZqos1uQzy1EHf/GzYiqgbQFd6Nh
         1fiGTvYAMuoZvMGHGwkznrgblZpNIyn56TcTMgcERVmJ20K7U7i5q+6V0JMSPuxBEKjb
         uG44i9/DhsMq40977L0JvIkwLa+75+6CVznAwdMGE21WqoMzgngdpngnzAzdEV+/XJ82
         tmHg==
X-Forwarded-Encrypted: i=1; AL+hErFUUu1q1C/61FpY01x6+UmifZpPa2W0d+kjkUr6DdzrrqtOQvq9yo3+k+vkvaM2zkKJgtdP+5bzP/E=@lists.infradead.org
X-Gm-Message-State: APuU4Z+EeS2ZaGdudGpfs/I5aw43YQ9g+yX7ul2wwAoIXjtIDT2KwxeK
	TOnGJYGP6NJMjms0WGHbxD4Px+sWQcb8O5CWQuJvRYeqdYZb4fZiG+dY
X-Gm-Gg: AZFdTZcch7gfDpGcwFztw+RnhzmKjPzwGke6w+SK8OqmjDsXvkyB6DNRD/dwLmV7KLy
	CVODQIUBfg8a1Q+tcw2qIuiNBL9np/zAPybnrS0paIj+JmJgSc98er01iGN7ZUjt3NmRLYxj9k5
	7S85ur7/djCCgnLM5AeAb7Q3AE4Aot8h1oQ1bP8QdHsxz0Vd4IykHRKcvMzbzVrX3axUZ+G7g+g
	/FT7ltEcTPI/6LV519MC7Tpkt3a2oy28sPszES5ICzj0GbgUIKPqaXVJmc4fhq04gRf7idxJsFj
	p8AdjsVauRh0v+j9Glj7D6oIcZ/8eY03lrMmhdLr6P09vGnHJtklIFeWsDB69shXQ61aftK+HzA
	+MZaXpoHtJD2n3u/FSC7MjaKWVxYLntyOnWGJ/Y0vmIpvZrCgJpIaqCvvH+/GjBhwCGCveku20q
	oOuAFHwFK0Cylg51wnGpw9Hy59lvl18nHGBdcQf8ZtA/UlZyh+dFpl9vocu5qkN+dxDikeqynI6
	TqUI/RJEY9MhiHEJA/IzPTpJqSMp7dXJd9WvjZOuq4x9gXQpDJho1af1YUhVKg+WXfQ0vJiITV7
	c2Hax2tnGqiu9/ruji0CE6x8L9YZkgTvodZSqeHp
X-Received: by 2002:a05:7022:7e8c:b0:14d:c53a:f6a0 with SMTP id a92af1059eb24-1b55689eb35mr37611278c88.13.1796124387462;
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm131563263c88.14.2026.12.01.03.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Date: Tue, 01 Dec 2026 19:26:24 +0800
Message-ID: <34e2e32da21148891df762ab186d1042.codykang.hk@gmail.com>
From: Cody Kang <codykang.hk@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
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
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032636_981199_5E4A2F99 
X-CRM114-Status: GOOD (  11.26  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On Sun, 29 Nov 2026 20:32:12 +0800, Cody Kang via B4 Relay wrote:
[...]
> Their Tested-by tags were given on v3. Because v4 changes this much, I
> have not carried them over: no patch of v4 has a Tested-by. A retest of
> v4 would be very welcome.

For those who want to test, v4 is available as a git branch:

  https://github.com/OpenHOX/linux/tree/k3-display-v4-test

The branch is drm-misc-next (5ce32a0c94a8) plus:

- the 16 patches of this series, as posted
- the clock patch that Jerome Brunet applied to clk-spacemit (patch 6
  of v3), which the display needs at run time
- three commits that enable the eDP panel of the Pico-ITX, which is
  not inclded in this series.

The test cases I run on the Pico-ITX and the CoM260-IFX, with example
commands and what to expect from each, are here:

  https://gist.github.com/codykang-dev/8289822363ed977d18aa4e7cc1e6f5c3

Cody

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
