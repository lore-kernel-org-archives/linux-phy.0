Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC771606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 14:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DPXNTsBM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nc7CDwXm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SyDGUQTdKjy1Zv2IM8S/9LbQlvveN42qqRrzB98pFPg=; b=DPXNTsBMebyzRBcCfpGaW2uZ4Y
	QjV5wgeF4A7YL2o7CQ65KMn9YgHty++JNgaC8u/2Mkn2nsrmrQfVBCxJJEnZaklUZG38ePZ+C0QnE
	dt+hH0DaBfsypXAzFMZMZUX/iP07DKCyZRSpkIjIWaTZEA27CmCR2bSyi5TrjiGjkaRkDiUlToqHA
	bcwkSc8LGqOQ9b2aNUltohNEksRVqamu+xv+xdh9p2aekSQ0vfxhvGKprPsPe5Mw2izd0pelcLnwb
	1ow54+vStn1mYgVoh7+g0QeLTk/0AZz2BDjveJBJq3sbtopNVxqEmbjuGcSMHaUv51BFef3j2ZvhV
	Ry5l35AQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlXO-0000000Bmhu-2QbO;
	Wed, 02 Dec 2026 14:42:26 +0000
Received: from mail-pi2-x0a.google.com ([2607:f8b0:4864:3a::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlXM-0000000BmhT-2h9Y
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 14:42:25 +0000
Received: by mail-pi2-x0a.google.com with SMTP id 41be03b00d2f7-cd697a57d7eso3807453a12.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 06:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222544; x=1796827344; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
        b=Nc7CDwXmyH3S2dMrnwI9KKt0DTFw3GhnLY8Py82rnUPS2U4FFyYAOpymjV8VtE9Phk
         HsRoFuSApUnfz1PfiW3P8JkxI5aaobBJr8li8CKXz3iTxX0xs4J00aCpvIPAqRMHK6E0
         8SsyDq4pJ7hAzH4R5Vsx6CEYH9axsxKdvt5u50+HMqL7Y3EZyMOCyvtdM2YwE6h8z6O+
         LypGqDiaKK1zqYXi6Kj4x35jhdI5zL2EDlchW4/JGO72q8IiYg2LgTc8+++kcJV+3arb
         6F4TH3dpxEB3ni66VSAVdgBZPHk7O559SqzuC/7+zR/NZe0pf/n18mHM6nZ41IA95awc
         G0sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222544; x=1796827344;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
        b=S2T6vxy7w0Y7EReBaP5puwuzVdd9O9E9YJKItEotiTf9p+Ojd2DwOouXK597s+AfJR
         L4YUtla9U63A3Dyyp1Oi3tcp3RIYVKUhUv8JQvAFPPI2XguL/01PKDtn2lU1jUpiVjQ8
         6GDt2n0F2X3V8dY45YkV5uJ/hTJ6IDXdHpH0VicLcDPpurRKbqZRmNuNq4/Aab4tMGXP
         f/gOlrNnSz7k53j/CvtPmRhDzn3pgas7w2UWXOdOwu+eSKksCHm+nW5oUonbFl1mWwJs
         Ez1NfX0OY6rmiDteOCRPIzbIwQOMlsCrBh7u5haom+Q5Ihj+HKDr8rDDNdlGkGuHewLG
         r1sA==
X-Forwarded-Encrypted: i=1; AL+hErEvViBAaJEevDVFYtB8lqp8nq6o/fj6ecYatptR68gqELhga0bTX44WMSVYiR4R/7py3zWOC7Ze3G8=@lists.infradead.org
X-Gm-Message-State: APuU4Z/TocMYgYp2+Ws5bvWI/vFmoO5IbdF6MkGtcbd6yeS9CeWgZ/lA
	mNpeeBvXGRXOMdTtzWbUpV0Ti5NDZxCiRGEogQCA/E8lKgBF05l8SUTO
X-Gm-Gg: AZFdTZekAOqctCWpYqPz+QBMlrO7SqQcfA2dCsyddyZnDMATMgI2YHUJBCiCtpDzgRr
	zg9JGNC4ToohGsoiT9E9yBMySFUWrXrSkKxHBj3ZQ2uhnmnVm3hAVVB3+Nw13EFLTR2c6LdUkzV
	7xtWmCos6h2evWJaqTM3QCk21Fr+pG3zVzQ5tdqwiCSawk0JBiXcUiLPlPmMYFA4BFbxNy3fTQR
	aY7uIoIJmxkVTOt4tcoGvZV2iqKSqLw2cFNHc3v7j7eXCLLQ2X0OaWtRZzDWJw2W34i4ehbmNzs
	U795U5751FuHC3BxHstrsaMnjLrrcrRhcDHNvnle7XmZdr4H7jNAd9Bd58aZVxAQR3XYqJf3aOo
	YgmObVawhFGrg+Wam08+7fwmMHEP4shQLxzwtZURqp0HywXDC7s0OY5F1pgnrdGd1aWbAy0B12j
	q+/XKJw4DY6FcqWy88tq/CPstVA7ppBy6/uvxP2sRdrquBqk5N7q8e9BhJRrr4K3Ftd0IT7rXws
	2aWUNTaidPJSMWtRXMu1xjed+2quM1eSLiUjwKIckAPYXl05rDy6AqltWKw+hfSNOTeQMrsDFem
	fYfA+vQn0X5zG9lL51XvjsuL1a94tX6a/kRLf38Mmy3vwVsZeB1eu90p
X-Received: by 2002:a05:6a00:288c:b0:874:705d:f64e with SMTP id d2e1a72fcca58-8c87c6712dcmr38317569b3a.28.1796222543628;
        Wed, 02 Dec 2026 06:42:23 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm22699638b3a.4.2026.12.02.06.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:23 -0800 (PST)
Date: Wed, 02 Dec 2026 22:42:18 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
Message-ID: <954d28a9-094c-48a0-b97e-fff1777b6600@gmail.com>
In-Reply-To: <sashiko-outbox-239606@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
 <sashiko-outbox-239606@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_064224_712798_03D27277 
X-CRM114-Status: UNSURE (   6.65  )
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

On Sun, 29 Nov 2026 12:48:20 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	regmap_write_bits(rm, DPTX_ANA_TX_CTRL7, DPTX_ANA_BG_EN_RCAL,
> > +			  FIELD_PREP(DPTX_ANA_BG_EN_RCAL, 0));

[...]
> [Severity: Medium]
> Should k3_inno_dp_phy_init() (or k3_inno_dp_phy_calibrate()) re-enable
> DPTX_ANA_BG_EN_RCAL in DPTX_ANA_TX_CTRL7?  k3_inno_dp_phy_exit() clears
> it, and neither k3_inno_dp_phy_init() nor k3_inno_dp_phy_calibrate() sets
> it back, leaving the resistor-calibration reference disabled if the PHY is
> re-initialized after phy_exit().

So double checked the code, the write in k3_inno_dp_phy_exit() is not
needed, will drop it in v5.

Cody

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
