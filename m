Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E4A606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 13:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fZjEU6uT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0diL1SKn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pwOtbHmsY4XBmaVq5klpw1501JKLrDYl78sevdT4420=; b=fZjEU6uTe+kIkwYCHMFqylqS10
	rUe+sGEjzLJe5fKIM4hSEmpG8qc7inLtX9BhCYi+0sc0XuYfjTwSHxaOTpKB7JUUKqjym6tVSOPW+
	ACCjRpxD8uku0gk+VvzWrWr5KNOMv5zUQz1qzVzjEBDz/aRcOqzKYHG2rYxu39zumD3yDIIobj8tZ
	JjMq5jWzlG9UFn/GrxgVcj6Bxet8zA6Rx5jPzmQTomURKTNzCQm8TIHGblJmv9Qitkmnfajnuiqm0
	yVRO/8NE9igoY+nHWPLch8yCZYZS3dKBNNu0ct0FC9saKYw+f8/+Ll/4KL1F4kjkP7ZxlzQK16+nh
	9sxdbD6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk4W-0000000BYgJ-0oWy;
	Wed, 02 Dec 2026 13:08:32 +0000
Received: from mail-pj2-x01.google.com ([2607:f8b0:4864:39::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk4T-0000000BYfd-4C4k
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 13:08:31 +0000
Received: by mail-pj2-x01.google.com with SMTP id d9443c01a7336-2f0918f9e8eso37502705ad.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 05:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216909; x=1796821709; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
        b=0diL1SKng2REDB5/Uf1rF2qIfiCWOdSuyD3AMWXhFbFZHyZZnTJqREMDPkLgoExwFM
         MWRgC4/WVhh6MRotEHgwX52b+LmaO0THAGHZ1qz4CEiss3ouJuvb3C73ehiEEGXlhEuB
         gD/RD3SfAJgBAnQDySFlSPwO8o1DRp2zyFKtOXmATx1XrZiIYvoNL7OYK49Zjl+6/5ei
         RcNMeeDCE3Uspe57wpajK8g+LlkAhfuiUk1CKLVyPXdFS89A8g6XBHbVfi5L79DAkFvW
         AljIbq6ewvfoxupQhzUSBFis1EfuLu9f2kmObZy5orzESHG+g+pfCUZtiuzH26UNQw+c
         8Pkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216909; x=1796821709;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
        b=gcXpmt6Irxgf4Ub+Jai/w5hWnzl+ih1HPm7OOYT02i6QixaYAvjX0EMbaOnmKvWpcB
         B0iTnWh2nTfxFbH3MlwiQpCNMLzewpPVm+OLvEitLez6fYM2R38be1a7mtDdNOyQOypi
         7pQLYa1eKrkwmQ4DFjsZ3wAwFvxibgWF8+h4iKLxUTQNFEgG8j5LXflZYbm++Qel7pPT
         EMizalCxMmwCPPXdMnY+WJFGS1UB3vzvQZ2uwfeBaavoDYGskMSqsWqe7vIUFBQLWTe2
         nXa+OIevBr5rxrR+l/oyFt5ed9wVCLE5HGxRgvSZQQdTy7LxwDsPfGAtF8h8p1+WPtiz
         KHng==
X-Forwarded-Encrypted: i=1; AL+hErHMPd9mkfzK6lwUpVE2ohF2SixAcvGuYtpAdivA64yYU/SF2r5KUGh+/90vsgfrVOFZy+eQzDlM8BU=@lists.infradead.org
X-Gm-Message-State: APuU4Z8ADVZqPi5vg9T5XLfdXa/NEQ2CbQY51e0gnCgIJFnzmF5FfsoZ
	6vfLiOXHQcPXjEqJhs9Qmu032Zb172obak60LsNNaLSuEN5cd4kb3H1E
X-Gm-Gg: AZFdTZfnsTS9KnpmbXJUHgKDF1DewTP8koYIjMDY0tij3UdW8RcEP28wopNC10ncH0K
	sJvkJieUX9POaNLpwCbmqWGTHXfDVuEy9hCx9P3WTMkcfeM8N/WiK2JKlnw61Tc6w8nziyTy4v1
	7Amp+XubldyTvdT5NwWnPs81Bp8G93V3Hf7lZ9gMosObIMs8kV05E/B/nGBZEQheMJ8gRSDK34Z
	x7RuevyPrusGeyV9WF52g/vUPIqYzDwryXDkHS8o/YQMlyCjV4BlKXKXInmnxlRaIvPPQqRudb2
	c/gaF1dzyW86oJY8oQqX10lA6oazhkE/1e29oGeEmRug9RUbKKxR8cKTJSu9Mu8jMyV9AxsuYE8
	Amba+F3DSJjPZeh2io+X3nReO6k/R5pf6gWwYCi5prR6CyVaGBm26BIOGi+RvCjXa8/du6qS3EO
	EQ1vlRY4MjiljXlYKAyGlfPdPO34HP0C0y0Pam9CF6vdjYfjyiFcf1Mxyy14M1C58ltYdq2nUqA
	/Tk1rbhj6Ux4svkljA5bpIzoK8MaFyE890Dhy4g25vCzh4EIlzFUWLmYlsoCB5p4zrfdLKdQTXz
	ITZ6AolM0TMHr8tbrKqDT6N0QkYFufcutDA=
X-Received: by 2002:a17:903:38c8:b0:2ef:f555:6312 with SMTP id d9443c01a7336-2f03f20362bmr481784695ad.58.1796216908958;
        Wed, 02 Dec 2026 05:08:28 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0742996aesm169976705ad.11.2026.12.02.05.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:08:28 -0800 (PST)
Date: Wed, 02 Dec 2026 21:08:21 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 13/16] riscv: dts: spacemit: k3: add display nodes
Message-ID: <a6ed335e-dc19-4503-916b-e0e02b5120c4@gmail.com>
In-Reply-To: <sashiko-outbox-239604@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
 <sashiko-outbox-239604@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050830_057477_2B818335 
X-CRM114-Status: UNSURE (   7.81  )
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 12:48:08 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: High]
> Do the clock-names "edp0_pll_pxclk" and "edp1_pll_pxclk" match what the K3
> APMU clock driver looks up for the eDP pixel clock mux parents?

[...]
> Because syscon_apmu does not have a clock named "external_clk", the clock
> core cannot resolve the PHY PLL parent for edp0_pxclk or edp1_pxclk, and
> spacemit_dp_probe() -> clk_set_parent(dp->pxclk, dp->pll_clk) will fail
> with -EINVAL when edp0 or dp1 is enabled.

Not a bug: the names match the clock patch that Jerome Brunet applied
to clk-spacemit (see the cover letter). drm-misc-next does not have it
yet.

Cody

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
