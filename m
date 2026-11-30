Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3F9606A327
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R3kP69m7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHdxhMkD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MVdxpGYGyVbhlfR2GfMrJ5ij71td/0v1d7BDwO+UUJI=; b=R3kP69m7/VU2fLJgvXWWGRBpUe
	eKzjPi7e7ssg+7Z+c6djWb6pyW6LzQV0/0NDHXl6jsJtvYVkJ1qSTio8ETg5VMQM84JSsjy6YfFiL
	5w7wrLHF2no4jvxnCAAeCY60dOx2vZynyixbVMS6x9q2r2f4wMrAC2NxFy4dQqRQo/Z6hn0AuzIdI
	hvcul/rbmFmeQQ03IXKCGBZioHiepgLB+u+Ne7ZtTJYGak6IB80viTk3N3X3j/30/1TomnxAgNRzP
	vuX+xXIulJqqZlK+VYmtm0T0Y8jaf4RIN/ZR+RQNpeNYF76whpjsbHuYpvgDXVYddeJpPiVTyh4lP
	XoPyfSTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqs9-00000002vEU-0RiR;
	Mon, 30 Nov 2026 02:12:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrx-00000002vAa-12gf
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 02:11:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3F8E44964;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087FC1F0092F;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=0IOE/kzMN16ikQTITsKzUkAF5MCGLr8ScjPW7El3Wtk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RHdxhMkDOuQtDzZb7VhBnwKc/gPlfFIQ3/pw4mlDSkGkU+YLjx0nuzo6omXWHN67k
	 YIMnDLvNgPWHj7SymjIchJPIy8F1umEtFKDxRxeiXTPx0hroGMMXitoxjh+i9Xknrj
	 /dugyiD/NMnIihejx75VAEL2D6C6N876jZ2xLwMhRvF8P3HXeLq2XCI/9ef/Q9foAP
	 jM4bihRuecoLlHjvdZmNE80x0YhD1eNGF+IE4TpFCnsl0bc9ZSeM1yL/dkutLVO0TT
	 a7WE1jdniTf/9J2wnGEE2ctLcp8D33NorXNjcqZ3PBpITUUtOx64twfRLoJcxwcIh8
	 GH5Sh27cgNUlw==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	linux-phy@lists.infradead.org, Manivannan Sadhasivam <mani@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] phy: renesas: rcar-gen2: Propagate clock enable errors
Message-ID: <20261130-illegal-woodlouse-of-piety-ffc636@quoll>
References: <179598033817.2.15012984859573277634.pattern-ext-090.11@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179598033817.2.15012984859573277634.pattern-ext-090.11@gmail.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> On R8A7790 Lager, xHCI bring-up initializes the R-Car Gen2 USB PHY.
> If the USBHS clock has no existing enable reference, the CPG/MSSR
> provider can time out waiting for the gate to report enabled.
> 
> rcar_gen2_phy_init() ignores the clock error and accesses the PHY mux.
> If those accesses complete, the PHY core records a successful init and
> a later exit can disable and unprepare a reference it never acquired.
> 
> Check clk_prepare_enable() before accessing the mux. On failure, release
> the channel reservation with WRITE_ONCE() so init can be retried, and
> return the original error. The clock helper unwinds its own references.
> 
> Static call-path review, an ARM shmobile
> object build, git diff --check, and checkpatch passed. No runtime or
> hardware reproduction was performed.
> 
> Fixes: 1233f59f745b ("phy: Renesas R-Car Gen2 PHY driver")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/phy/renesas/phy-rcar-gen2.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
