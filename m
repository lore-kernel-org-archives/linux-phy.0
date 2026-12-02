Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747E4606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 11:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Cx+BTpK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LGj2YJqx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+DTvpu+imARDhTxMNKPWGjRz2ZsX0bDNaFdMygJv3a4=; b=1Cx+BTpKsWye+f0r6xnWVfPMRS
	RtCY214TBpNoW1kup5TA9wzIMMjESIbPN7M5n2ZUI3gEuZPCIfGw9CeubReddJ1IWPRZ+dAfeVIjI
	O//6Gs/pMjf67b523ymiiOaDyFzjH2Jiu4vsRaPHVVPoztsQT83WIQljwSd2XLVA8iUvtEjcvPDif
	vBzxUv1S3G6339Nr9Mz5TathrxdRCXojEHs6DEQLlGiLMPjOY2um4TqsZydrzafP2HJCehia6O3ny
	TNVNJZrCnC1xb6WL1iv5mly1Yd9v042STozRV/lqfr3pLGebLrPuQzcrCmrVAvMwnTxEVqlcPuiSr
	d0pwiNCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiZv-0000000BKCB-0q8F;
	Wed, 02 Dec 2026 11:32:51 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiZq-0000000BKAn-3ALD
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 11:32:49 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so9930664a12.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 03:32:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211165; cv=none;
        d=google.com; s=arc-20260327;
        b=iDmQRTmUGki+p+s/QHK2kavBotcRGDsMO5KztZfj7h9EN7dVOI5PqEeoL4wYU5xnv+
         +9tDlgIsLZGkBDKI2ghSG2O2MFb7nPYcqF+F3f1QkcXv2LoiMTq2GG8G2igLKARHOBNA
         +2k+ghWumDAnUCh5/qJRO7ft/E0GnqhyTaBH0E+qD5i9wQl9wjSUme/Gy/93AzHPp6LS
         fFWTcVCy0nBu/+3AZNJghNp56SO34diTR+ZTpVE9Hr4RV0ABt7fhBv0t8XN0cQtrVEbr
         LTf0/7lHniqcyzqfwxz/hVNL9i2iCgBy32PIH7z+Epnw3Ey9pPsD1pE1O1VtSOfl+p9d
         ndQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        fh=6SDIjXba7/BHvOyHWZYqDXU/mcx1ycor9oJIouoSR2k=;
        b=rnvIckpaU0poWBiHvmrJUKVoFENqBuPalXs7iTIqnLFUO7KrpRr3MUJejWvyQZ2PA6
         oARqPW4Irjp/V/3G2E/kWJYxORfMILSqerovSAskDau7wPlNQEf0eRYvSbFYwiTxftam
         f/CbNQ8whxrqca4B9Fs0it4dCCuVcejGKO2qir0r+ikGu7FZ68FxxpKPr7UKFdzl1rzj
         Pgv0HG9BscnUiJ+juBaeeYFq0vNAxSofFdU2LM+CYWMx0iO2I0dHSg2S3OwH0Oke6+ba
         0JqTsS9PHr5zikUe1qMdzNcEJNZUSushLAiJ7lNdoznz3GMkIfP/xelbv+dsLmu4iCjP
         afPw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796211165; x=1796815965; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        b=LGj2YJqxMnbD6eBsH7c4QY2Y/XbutkQ11SvW3gzX+OvocrAlFENyMnENfu+1BqiMlG
         ON6wRwZkd4+gnuOCrPPKEA8PUrntPEXNAyDle/nP9+pVx+V9145srVEuP2+fkSjGcADF
         bOcLczH20oVCUFj4RlGdWVdL9MKOiz9KugmeFrD4VatTkoows+oNnIG94p55KR0lvuct
         WrjjwbZ2gkBkZ2bcZUJ2fKUhUKZA5uhJ1mXbhLByWOjmj4zo9dkL0q92gvflKc+yQhAG
         KTs8G4azZ20k/qjcmqRFoTs8RQ1k7+ELpdDk3b2GPRHtX5pq3SLRkCn7P6GRTI1KDJiH
         OhIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211165; x=1796815965;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        b=pvRm10dvZidZCqKyOKWCXWslKqTgHzp3Hxrd3VeNQFF5XPSqI4pPp15YW7rNgWYJKz
         5NYXG80BbUkGuQwFjDxlGjQ4AUqgochYKyj9OJEuSsWt+hWhizWWVGknYsYniWAHZPiF
         cDGkh/YftxJ4HudYFVF/W/XN6cVJFcUq08zLZ3nquIblEaBexmEJdr/A3zTdaTE9Sv95
         wpMI9tliX8Mq85rp2dN+ik2hdJDPEtUXmnIr8esxo2AgAkSyd5RtcjQ7qPQ9Xrdyg/jO
         S6xiuoGgULTazl770JGviQP6hiSaGuDGRWoJw4kEcBqgXxYrzi2NalIzHnvEK+VNlxqO
         09IQ==
X-Forwarded-Encrypted: i=1; AL+hErGZytw4WsXqYjfMdeYWNd0GqKsrTNjNSBlD21BYeEllCyoEbz4bpPFZ1VSQOOZW0A4wZD8AqaflxAQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z80O+G1GWylkvf0qwYP7n5WkAWqA3aIzSijGIG8vwG4t0gtVIra
	hiWj28RpHohIjL8R+uW7406jemfltMtyfjtJ8QP2cCQV2+C7dSrYIV7yBtF8Cssz/pWAbaTV02B
	r4g0UZdx1yh7cZ6l0UYnmegFZ60tzDeNUaMhdMNGDlA==
X-Gm-Gg: AZFdTZfBqYvf4LJYvq1+SDFwwy1SrYsobLe5eY9lj/YaCQsBN/1Bh4C67TSXYtnCT2H
	PmIL864wC2enX3XMCgXY4KbQ/mOcBcLli4OdxVtYizYmACThJEhkDqDhoViUfQgqBapyoF8dpCs
	nJl9R1EqEvtvSdy/MKpA1hTJ/k+9s6ducRaItDIIrIJXb4To1vE/MPve10XpSKcMs4FulHGZ75p
	9xpJ3+nB9MIe/YESJ2IV0nqTXquXD2xevvBj5D+3XqraFbr/AaEw1QWZ6YWL9mGqHz5aXy8zRMk
	hhHDDkxmQmly7v8hR1YA9P+C7MTAfc9nZcNPum5rr+zJ6bJAcai1l5xp1z0+ySADrHsJnOkT42w
	xdvGieJ5SCjULj+sAWZ4OcI3MxSytdq77RB1jzRZG/fqGkVZcKhbWTbtNyvY2H1OyLZ7DWAA=
X-Received: by 2002:a05:6402:2422:b0:6bc:6c6b:350e with SMTP id
 4fb4d7f45d1cf-6bc6c6b3638mr1007642a12.19.1796211164704; Wed, 02 Dec 2026
 03:32:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com> <20261130225428.99361-6-irogers@google.com>
In-Reply-To: <20261130225428.99361-6-irogers@google.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 2 Dec 2026 11:32:33 +0000
X-Gm-Features: Aa3M54pSm28VwOm1mK0wBRDpbKsj1PSTRmhIP6OIaNEZZdTxpiW2WmIpnOz-m3A
Message-ID: <CADrjBPrJu-yUZgV9M0Cv6Ppbedd=Wcb50Za11TJgxZFPCz8pTg@mail.gmail.com>
Subject: Re: [PATCH 05/10] phy: google: usb: Set .owner = THIS_MODULE
To: Ian Rogers <irogers@google.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Roy Luo <royluo@google.com>, 
	Joy Chakraborty <joychakr@google.com>, Naveen Kumar <mnkumar@google.com>, 
	RD Babiera <rdbabiera@google.com>, Neill Kapron <nkapron@google.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_033246_834138_E29D23A1 
X-CRM114-Status: GOOD (  15.03  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 22:54, Ian Rogers <irogers@google.com> wrote:
>
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>
> Set .owner = THIS_MODULE in google_usb2_phy_ops and google_usb3_phy_ops,
> found with Clang's require_explicit_initialization attribute.
>
> Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/phy-google-usb.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
> index 2acdb2b0e534..b820b1e34ad9 100644
> --- a/drivers/phy/phy-google-usb.c
> +++ b/drivers/phy/phy-google-usb.c
> @@ -348,6 +348,7 @@ static int google_usb2_phy_exit(struct phy *_phy)
>  static const struct phy_ops google_usb2_phy_ops = {
>         .init           = google_usb2_phy_init,
>         .exit           = google_usb2_phy_exit,
> +       .owner          = THIS_MODULE,
>  };
>
>  static int google_usb3_phy_init(struct phy *_phy)
> @@ -470,6 +471,7 @@ static const struct phy_ops google_usb3_phy_ops = {
>         .init           = google_usb3_phy_init,
>         .exit           = google_usb3_phy_exit,
>         .power_on       = google_usb3_phy_power_on,
> +       .owner          = THIS_MODULE,
>  };
>
>  static struct phy *google_usb_phy_xlate(struct device *dev,
> --
> 2.56.1.839.g22a8290db9-goog
>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
