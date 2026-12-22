Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454F4606A337
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 20:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=401km6x0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AYyxcx+K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J8dYQsjdR20Q/WQjxQpjf2/iuNydx/wYqVeqdeclSFk=; b=401km6x0hzuhkqQwuiFchBhpsr
	72EUvlXK01IQ4yQ9DDB9CQ6v3/C9CrJpHZTL2T02eVg7OvzgXWomKnLatJ45Yn6o4iX/df4IMvfOL
	KkccWy4BDpTj1tjISFQ3jajQF0ZSsNeiN4VnSPqsQlHbbkNbVJgLuyfa+30jPVHpRivhVQevTL4Vt
	DZ2sGYH4gSOOmuiTNQQGa4IkUl0ggYUoPHU2KP0YK/bw6yJXAAtbfPLFtggG/YUQmrbEpuTb1+XjA
	pxmf8BJi/lf1YwmxMhSqJSDKm9BqKXhyDqFjp8QhF4FJBRYa0jtZuO50Dx0j2f+exeZcLHKVt4Wdl
	Oo+FA1lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6nm-0000000BXTG-07wi;
	Tue, 22 Dec 2026 20:49:42 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6nk-0000000BXSk-07Sr
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 20:49:41 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so11670325e9.2
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 12:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797972578; x=1798577378; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cR3Mk7nrKJUl7N36XHbGndhpH5lluCKn0cKvHNcQ8Go=;
        b=AYyxcx+K1O4SlDUq6ekwgGsBj7Wmq1AblttXCWXHtiE1bnt/wMJqJX0SOHLDg2ez6I
         AkdbwkEu3ZLLuFU3YWpuPHuaq60eX/R2nqYWdZ+sMqNNrb/8wX9TlAeGXnrjBWGcPbVl
         xhLCmstiQvMEZ19Ndv8AYU7EFqaTtAy8fjNQot86Udp0nEjUWunU1Nt3buiLWbw4uJ/S
         uLnQ2QdHGH5guiGgGMyx0KUe/2D5OIFWrOxp8DXEKfO2x5rrNkhYijNjnk1FAkGwGOGY
         q37EJnDVs8KBwqJtQ3Te6W0jTMn95lL+8K7n0GBeFegCcjpJBcXOy0MkF7Cxax9s3CHN
         quRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972578; x=1798577378;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cR3Mk7nrKJUl7N36XHbGndhpH5lluCKn0cKvHNcQ8Go=;
        b=sM2NS1qKLXEMF17RM35S3NMdX4yPSQEdNk6bw+JLwqbjSZVwoC8ltuskNEWdCRx04p
         az+3MQgb4ajDwR2OLMSqm5/DmCeXlS2tlyw/zv2c9M2Zfzmaj/Mz21DW0rsc41mnvGts
         YCQTyvJHoHlJYwxFuqOWf43kuVarLfobKNgbBGMlvmHjk/E472hm1lOORU8++fTOFmVN
         BJuLabNd9DUIG42sA1N95QwsKrgOov7zzenr/Y6VA3itpKfwirfQ7BvBJWuFZk8laGSy
         aFELWFTEehQVys2JRucBnPcdManBRXr9pn6Dv3Cf4g+ADJeysZRlMWMCEKGeu0+MZkWJ
         xIHw==
X-Forwarded-Encrypted: i=1; AL+hErFalO4EGeGki2iqG4EQKk3+FDtS3jyOglOwQbwiZwqxFJhLlrM3VlcbFOAzIFJj80XLCCWbwESCDT4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEWQ0oLg+tbpbRwmycMTMgtYsrrTqnP7TBwynwJDxcitAQKBv0n
	5NPIch5B6f2DJXluEWH+qp7rd5Ok05qyOu4DSxgwzqA/NOKwv/1foeiVKp5ImlUNo48=
X-Gm-Gg: AZFdTZd9hY0geRscX9lRcdWva0vnidS5Jwa4C88ug8GwFcGAJHhSRJrHquB2hC9H7n4
	vRbScke5ifB0xVIwv1J3eeHC2bzQBIuBuBztinWsgGd+YAzCVjI4AghvA81UU9PmJaivlhWfpq2
	3miMXt3AKbQaaE2pyZUVELNAkGkqVoTqHfpM/40PAQB2IDn8AZqRhJVMDGFe1ZsH3pTQzYhdXxI
	ydbeYmR1PPtJX14kNtzo7ZQZHkpBUguNn8ghtx/MkiwQ+Ov4bZ8ZV9+I/zMa4Lpcp+3VAw+LJiw
	xsB/JaxoLnH25WHegRArQM/FjmpoBe/XthdjfNDbFKKFQQjimBz6skQ+ue+93ba+rBc2Yzp1aHc
	gBS7RszSZNCmzd0RJOYNfoqaRba9esHd/fKRpNZA06Y+BeM0yntybJzsR/dJxOn9rPSDiogot9r
	0OXxFJBd8/E+5IqrzwWgoQCC7LxIcwkGw5hmtzOptURiNewn2ViC7Ys9M/xiii4K3BeSskDsVtL
	jeDaurAKYbyMdeKf/DxvuRnNawOlP5AeKnqf5jriO6A3cYFw13tVOBxJLedy1LoiLViYHdeBY/e
	DeOyf4CjH9yHjcj2gHzfutEjyJw4G26wm5f4Ctq0yonJ0NS/PhzO3Oo=
X-Received: by 2002:a05:600c:4746:b0:4bd:cc5a:d91 with SMTP id 5b1f17b1804b1-4bdcf8ce812mr63716245e9.24.1797972578303;
        Tue, 22 Dec 2026 12:49:38 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18903674f8f.27.2026.12.22.12.49.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:49:37 -0800 (PST)
Message-ID: <3c44c05076b69e6622b2d001ca1c6db96c038abf.camel@linaro.org>
Subject: Re: [PATCH 3/4] phy: phy-google-usb: fix runtime PM enable order
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: google-soc@lists.linux.dev, linux-phy@lists.infradead.org,
 vkoul@kernel.org, 	neil.armstrong@linaro.org, olteanv@gmail.com
Date: Tue, 22 Dec 2026 20:50:24 +0000
In-Reply-To: <sashiko-outbox-284920@kernel.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
	 <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
	 <sashiko-outbox-284920@kernel.org>
User-Agent: Evolution 3.62.1-4 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_124940_076249_7696F11E 
X-CRM114-Status: UNSURE (   5.43  )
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

Hi,

On Tue, 2026-12-22 at 20:20 +0000, sashiko-bot@kernel.org wrote:
> 
> [Severity: Medium]
> Can activating runtime PM here open a use-after-free on gphy and an unmapped
> MMIO access if google_usb_phy_probe() fails after typec_switch_register()?
> 

Thanks for the review.

As noted on patch 2/4, this stems from the same trade-off of registering
both typec_switch and of_phy_provider without framework-level consumer
draining on unregister. Once runtime PM is moved ahead of PHY creation
here, the only remaining steps after typec_switch_register() that can
fail are small GFP_KERNEL allocations in devm_add_action_or_reset() and
devm_of_phy_provider_register().

Cheers,
Andre'

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
