Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237FC606A33A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 03:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rS6bslwO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyT09D/P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6vPeTekvEXBQf1Cu4g7FN8nDEasEkJ+sfSmrpMzT7G0=; b=rS6bslwOD5dUtePOCqOgQjugKK
	eBHBO8/qZaCWKgegtRKI92/Cyconl20uuC5FzPlEPGrWcP3D24yDUiU7gLt53ERA//YyaTdD4IV4U
	asUoSMZSh/r0QWRYQPt/PHBFJnct63xdwQSD7S5JfGYZJcThI/F8+eG+7rf/bTiyszpTe+dPKqrHi
	hniLeQvdWqJRQzNdq8ZjkofVhQnJbEgkQMB2+HUaDoSEZmhYoZ3NQGuOMM6DHpCnR1URV5TGixSmO
	FXw8uvqdFiXnObFP1UyyFxqBDNiT7iCWXNMw4XGP6BRpKu1IvZOrAKfEMHq3i6nAzTwSTnzHKB9Rk
	NEASxIpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZm0-0000000EONa-3hKf;
	Thu, 24 Dec 2026 03:45:48 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZlt-0000000EOLu-22vU
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 03:45:44 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b87040a20bso317943a12.2
        for <linux-phy@lists.infradead.org>; Wed, 23 Dec 2026 19:45:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083938; cv=none;
        d=google.com; s=arc-20260327;
        b=f2wrh2rXjmmp8sFDZh7vnq6UGQ9hkhXtYk+91ot1dvyIGMX51g7FhemvZEEzi5ZSBS
         fsJ/7kApSfj0SAL7i7/Ytqdol36sZyU5yJPElCcyonFSzxC4WJAR/9jujyx/rBFdsLuU
         cmjWFw0wTo9WSkyL2gD6KLlvF0yRJrTL2yWeE3obLKVbLdvUhWUleg8gC4i+R1Tqqk7z
         U9f2CdbxcVHqOGSAzuCGUYqcjouA5MFiEX/R07zjnA74SsLn25Swb26iU2+h1Gsb0jy7
         Gkmfy97F6J7KvAbzBbuoJlm9FnBW14oPQEWxrkbVqOIRHVJaZI2O4ZugtHYXrJIKq/w/
         28bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        fh=75e0GgTkOiBM9r8tDqdmoTVnle5JzHYvepNDhQw9p6o=;
        b=Di2UtTExSwKzhJ1K+0Q1lh+zxXKXnWiz0iBVe0mhkvvqKy+Wjf/qEERy9HAKGjgcsE
         mwJPr89aACfvxcUQq7l7MDxGcLIdp0qkCB62ilWLZXvFw3CJhhoPGQqsQ4ufzt0b1+w0
         EJdPJOGGy2rlHstqByiyA7o4QX+GyVcfrsb+KLl6FfWWjmRBc7awSLJLB1GxkFxuL1x6
         uWXmVuPLtUmV9fS56lP+2xR6RFen5tEDwRy6Whn5lWPFsr3p27sBOl0ncdlpaQEmaR7/
         AMdtSB9U9xkWdCR2G2+ztMXj41NPwV3LAUcL6qB7B7fErFol9LhGj/S58FtC6/URfxU4
         4XTg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798083938; x=1798688738; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        b=zyT09D/PM/xOQkSHHONaaP1bvGnuvc65PJxLEGCysPpg7dPoi5SOUC+RPm8SVd3tC/
         vC8C3g4+cNgIb+C0mNm3Voev1iNFypndzWsDSgwvwi/nEGGfORuSVe2/CCTZ2M+urTCi
         AQO3WTLqCG0d4I85SDcRF0FokxZAG4HxAfAd8LJasfR6XnUmd5EecO6cr62/LZ6llt0L
         SFWMN2gpLqFGjWyubXrjqpBybnoFXTXttetrX0GQ09CRS77Kd763N+ckgZdN/Juebjr5
         s+J0ZGQr+OaQS4ue4bGu39JY/D+as+FgQRDDUUOJGsfyo+kA5N35Ewpd/UpqUBC8fxHq
         aGqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083938; x=1798688738;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        b=HvxNGXWDDhLjmUJXARCrJbAx1IA+1B7O8JftvEjOE0x0WYuK/w3adKFOsfI7OI5Z3C
         /MbUwg2SKKV4b3IpSGAP9iJVTeiDu+fpGJDtonxtmzw6MfbVH7y75kYOZPwa4hSLNxYR
         CgtGLwbVkKX8eA9sIqtsGdML+uhfbG+aEwf5FrQRzQNRtO415/jLbGyUgnDBbSLio39G
         3m2U77H5VtgyYVRvofVzRJIs5zXnk20/zTg9zf3lKMuUURFSbMrEuJZSkqKQSsrKW0SD
         EupwAMJ6OwRQAip1JanWwmKRErJPA/KbR5d3Pz6bXE0aKcJpEKv9/DO0KC77l1WOj2Ai
         kfQg==
X-Forwarded-Encrypted: i=1; AL+hErEiJ1bgUuHCWX3bcXIFfgYsmAqrkExWdTwyrDquRQMjHaN3j89kDKiabeSAH7lqJS386JqXfVyAxUw=@lists.infradead.org
X-Gm-Message-State: AB4q+uFkSL+C7TNtKBWw0tKaqg+nOwte5xVdXxrx2Mf2ZZ1EKLMWHt7Z
	fTEVpi5za5pkg8UMauclF6ieMRLx0aVrXnrpSUc4Ygs4LKAPhfRfBbNL1LQxyM98C4zDcOFRHT/
	92snHyWILH4JYim/9uLK5PXmsRBAwyZc=
X-Gm-Gg: AZFdTZd7GmCHYi8uaZuH4NqRf/hLmaiVzTT4f1mpsJM+IIKxyKJY02GCmrNonRmlyrn
	ot/l+RuAUsV4BygNhTsVSUQGRMsAaepxHWNkIPpuv/HU3acTBJ2rZ7hCZOgolkgqNzGtXXY/cFR
	rZxwsVzM6iJAjTZK2gtwp03M+zv/byOPWouNFTB+O4bdT7gx0ShW2jv6GE+B4xZP4H5R/utst7R
	3QeuVPYD0QTTj63FmO6YT8hy7yr0t1eFPCnWoKaewCW4pSHNSQpdJmE2UTOIi2rmyAkiiaEq522
	CcUZ2bfK4tA9oOL5xfHA9kZKCS/b9ILfFnarrqWnvizDg4nn2+EBsjFx4C8RHwfSLwX1K7dxkc+
	9pTQYmldT1P6IFKiSeJsiQjkmamek6fNkCQQ2luyeu5eXv8kmsjctPyBW+aL3K6LEpsWwPzxMC1
	3hNfwmgBwu7O/odi1k1g==
X-Received: by 2002:a05:6402:c4c1:20b0:6b7:c8fb:53cc with SMTP id
 4fb4d7f45d1cf-6d2fcc6013bmr4811301a12.1.1798083937951; Wed, 23 Dec 2026
 19:45:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com> <ayv7V6zJ4fMbToWq@debian>
In-Reply-To: <ayv7V6zJ4fMbToWq@debian>
From: =?UTF-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 11:45:25 +0800
X-Gm-Features: Aa3M54rurr894B-XTDe9dPlPauAj21FPcUa5FlveJyt_JWgwAXdMZgw5oZNwJr4
Message-ID: <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Quentin Schulz <quentin.schulz@cherry.de>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_194541_545633_FC826A84 
X-CRM114-Status: UNSURE (   9.14  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mani,

On Wed, Dec 23, 2026 at 10:18:52PM +0530, Manivannan Sadhasivam wrote:
> > + bool legacy_mismatch;
>
> How about 'type_mismatch' or something more descriptive?

The design comes from the v5 discussion [1]: phy-type defaults to D-PHY
so that the existing DTS do not need any change.

This is also what leads to the mismatch case: a new DTS that uses the
PHY_TYPE_CPHY cell without setting phy-type.

I would prefer to keep "legacy" in the name, so that anyone reading
only the driver can tell the mismatch comes from mixing the old and
new forms, and switch to the new form by setting phy-type and the
direction.

How about legacy_type_mismatch? It keeps both meanings: the mismatch
comes from the old cell, and it is a type mismatch.

[1] https://lore.kernel.org/r/94d47cab-10c6-4ec3-84a0-3bddc9d67f5f@collabora.com

Thanks,
Jason

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
