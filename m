Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5B4606A31F
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 08:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vi3Mcb3q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hI9uF5ng
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A+R2vgSFocaj1astYAkK29MlQAr+e9F47b9VSMjRfFU=; b=Vi3Mcb3qJ2pm/kMgHAWjBzlPR0
	DyIR3BJPXvED5EkwyctIfI9RLgXo+kyKDoTt5uvU0EWI6fYV9pcN64dWFaLc6msl7n6KFUVbrfRHq
	Z7KdTiabc6Zs99Sbn4SW84LGQ3dulX7w9Vz3vAKaKGigA9HlXVsPuwGz7xBTd4ddPKBNCbr1zuGl+
	SV33p5PH/DspTKrWCdmiXbFudink6SKgLsRinw0JzHHcLW0QHYM3XvRk2jJ8d6Py/qPVXrpn36x+p
	TElpWiFwecUXzc3+f9fHTxZLYy66EtQxESIPnvV0cMsVf/zDYHAbaSbrTc/No1WvT+nux3SySnMVr
	9jmFlthA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdma-0000000EeQa-34CZ;
	Thu, 24 Dec 2026 08:02:40 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdmX-0000000EePj-3Xdn
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 08:02:39 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b87040a20bso340895a12.2
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 00:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798099356; cv=none;
        d=google.com; s=arc-20260327;
        b=nCTVd5Z1TepAzp1dOfAXSViiop+lPMRmua5Dv4YsUJUG2rbMLM/xaQG2RkyMYcdeNl
         XBqpyCSv/HtUxPI1avT4npOaauFcc7/ArtMpwieaCi9EtqE8gwdFWKbLYtWVJKTwRgOu
         NWF/vIFwcwPPika/nq+ky7DKtI/1BuLKuPob0cH64o5lyVOZ8qEdbvRa9aLYa+DcO8SA
         NbF2rX/evS12QT9qjoi3wU8jKyfCxzhe5wmjwVO5ow20xH3Kktyw0XQofEroJq0jSnKx
         X+BVGXEVFG5xeAlSWHKzez53VB9oc7LFW4hquccxi/HcsR9JaSF1Tziwgp/5/tColA6K
         c3Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        fh=4cGTbXMxX5Ip4zEjP/Sbc/ve7WFhGNZ3eblMNzBOJYk=;
        b=hTQ9rmNYx4TrBnDjGKmEeGZQrudmRxzAooHlULajMWZCreQANhCpZHuKbyc2LEi0Kt
         inUdRQdiVTft38cA+HfkceSekZww2H5zhSsblLXIVqNPoVY1uIh0GHv8xImiGqhDXBcJ
         7ufziuilxsjJ4SkHp22sEWZpmGakQJzgmNultxVRb0U7FHCAb+n8lqpV2d5Yrxf36QfE
         z5dAsI82tYsdYtBwv6BhqNlq9JZ9vwmNuVJ8lX3/TmbdbvnyhS3RYF7ZmFhikuc9RooO
         VAyVmw1S2OfNxKFaR9ZN9PNls691zMIMeb9zfVuOfLVO3jObRqY77/c6s4ARb/ad1d7Z
         jL8A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099356; x=1798704156; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        b=hI9uF5ng4MNLrUKIGZ1Vg+KzAokDwnP/sF20m+3BjA91yENx8MGFBnmtRrIAcycMDe
         glTVqeCQdrx+VkscjFaU3/txxvheFXPX94hBbWudF/9uKrDV0eNjr3V/a10HQdPKaxDS
         /sbVdtOS1rzfZabu+BTOWQM4lRHraIMIooQRM5RlF6gNUhahH6FuCL3WcV5EgfDlpPHj
         7Q4kktPzHx/JExouM2bpvzzHystL85VyLs8qsyscPdmYmIbMQefWJWefhqu+cv47awEK
         6ZCQp8QRCpfiy815ACM7VXpWpJhBj+cLXs3BWcEfPXc5rycLPC/l4nihv4BSX0lrQvcA
         XrmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099356; x=1798704156;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        b=lvkTZuy9Jv43kAaOcygE7wnF5D7C5Qh0eirQe24hVkC8iuae+Kkd9ubmqg2LYGRvDY
         gLHWubl5iGunDLV4xBg7Zszn4MVJSqVLgPFJ3CDg5jZx1z3g51AeFrUQIXQQAjSUTMDR
         rOypXXM8tQUb4GPfaR9f2pumERMseTdPwU3mjzw/Z1zgNkUbDMtxNubSO/pDInOBaFeY
         PIYedOPxRhH5szTY+F05hUtrH38PRNOBC8wmKFNSg/cK7cTrS7CdNaY3I30Pv3jcT0K6
         fULvoirF+og1R6ScUqt7tcSQhw/2g0+Z5GqUPcaLe6KUMFrMw0TEdd1Jm36Fnigsn3Jp
         LSoQ==
X-Forwarded-Encrypted: i=1; AL+hErES0xwobhe37FEteOEvkTQunMqUPE772LdIDTYb6xHJqFxqOv86t126X1I4tHZfobEWuOp/qswH3mI=@lists.infradead.org
X-Gm-Message-State: AB4q+uG7zWOTmofq7Ma5MgmHHD1FT7zD0b/f1uLgi0Pi8BjZyrEilWQa
	IOQxSIig09i425s3jDIG4HCK97732hxDYZe2f04g7P0E/k9nxNErYk9eMvwR3zWrd24e8gEGeOG
	5WLR7Z5tvOjdY2DyRlikTplZ8qjT5BcI=
X-Gm-Gg: AZFdTZeg7qBVRcdDN/qhMxo8rsHVeGQoXz5SBXcUWtEfl4YD+zPzazu/Y/YBAnWa42s
	l1gH/jcFyb2iNFOWCN+XCdGViTwNV00+uTKpIAXoqspQCXmWxT0bt3AzRJrf/M4n1+oMAX3FvaY
	eMt70Pwj8SAcof1DamgWzV9A5wgiC4s3GKjvBD76iGBZ7j4Q2VI1kfD+9P3ay80oq8NKj3g/LRY
	6mZSE2FXwkHqaBWhhmbv76Lfn7XQXaow+0hW0qHJ23lMSVWfy834/iBLDsm1sdO+jxPHdJg8Nyr
	X5VJ8zYmSxZ38FOGUnWrJI7pG4IeUgiYtLbl5xq6+aINjr7LyqtdmfLNtZK4qCgRQ5KlJ9u3REq
	LNl8Dqt1Vn2WJaWpHUQhgSQHa00hEcNc4qDRUTdN4wxvabqxABhml6LDOWIQcG7yDybn2QkJvf+
	F35XIs2Pi7a82WaPp0
X-Received: by 2002:a05:6402:c4c1:20b0:6b7:c8fb:53cc with SMTP id
 4fb4d7f45d1cf-6d2fcc6013bmr5091221a12.1.1798099355142; Thu, 24 Dec 2026
 00:02:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com> <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com> <ayzJz1ROTuDeNhDG@debian>
In-Reply-To: <ayzJz1ROTuDeNhDG@debian>
From: =?UTF-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 16:02:23 +0800
X-Gm-Features: Aa3M54qf-7lb1QlVXuVi7hrnysQ4vXGM0NMh9vdmAvZ3plYk-4YBXp0x4ag33Do
Message-ID: <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261224_000237_929898_82470E7C 
X-CRM114-Status: UNSURE (   6.54  )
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

On Thu, Dec 24, 2026 at 01:00:44PM +0530, Manivannan Sadhasivam wrote:
> 'legacy' doesn't give context about 'legacy DT'. So use 'legacy_dt_phy_type'
> maybe?

But the flag is only set when the legacy cell does not match phy-type.
The existing DTs with the legacy cell PHY_TYPE_DPHY do not set it, so
"mismatch" seems worth keeping?

Thanks,
Jason

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
