Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CB2606A68D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 21:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vRMoU6k/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3MylhmO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Ul1YHEm7BYMrsEcqob94akXWje7bDVOmDAskyzGanU=; b=vRMoU6k/kEr5xe5HpeRGc4l+i3
	fJWCttIk/mQnZ+xE8q+vluSh+VK8c0pOPNH46Zc/PO+ddnHUOPKR1KSEfa7UjTVY2dSAgfxLP3C+K
	eEDdmz6QaOk9mho94+ZBvqxk43XHCDrFYo9Mx1R4IsfYh6b+nn/799Cjw3amH1M1exnC4OG3KGcA8
	mtEhOXXmXwh5qx2S+3dkGkOmlQp1y8YHWGQKnRAU/kgwpMwqhB9Ybz3iuJkr8HVxjaBImYxbGtnB8
	SIw/PJ2KBIjxXQQbNXfL+xHW5bdhVxSXsyYgV/mktu6ckFKGeklOFkGwDYjcZe/hanJFXZHrIuDWe
	CVlpaZ/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagRL-00000007UsE-35Tu;
	Mon, 07 Dec 2026 21:40:07 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagRI-00000007Upb-2yY1
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 21:40:06 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-386bd881d39so6939934eec.1
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 13:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679603; x=1797284403; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=E3MylhmOQWT45dWulPFSg3Jzjx01VWDPZ4qFxBZgud7+Fiwm4vtDFmvo7ObN4Gi0x2
         C/5RMRGPqmwddnYQJe5BWARx04aJqC9KWqSsVz/WCQydpCix+5+94i1nJjZqyOblJwrs
         dQg9L0NJPkRdI4Bz7ejLhVXSa8rLdN7P+3B0Q8vfUPriMsJ5oYdQ+5eqesStMc0JsMvD
         icnNEWBT0MYuG3wEH4RqHzM3Oe0wYtr3UsN2etN9B7RWYap/cRAcJM0HVE/oc8HRhe/f
         wbvRFsje/o4yLMNSh5hTJxzi7Alg0gxnGUsj89CTwg4nSrzUuakJXBwQWEPXSGo61tfT
         Z8ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679603; x=1797284403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=ra3p01EsIqP35SdWWg5STvz9FEcSfUvlseWWU3KJNSm4nBCnxWE3An4/ayogRe1ghQ
         HhC6Glej20mY4zsM1XsosXHPwkqjT8YSu6C1yczGPQw53F0XBAxVmyxIsSGROZOF+qIj
         xz8e4XQ1l/XG/rKzL3PprhNLHJMjeFyopCa6+mSm84+jiPi3egNt9U7AO6Np6ELIiBUb
         /FwiNr3jrPharxI4u4EA+RdAnumm31MSQj7+YMfp4WAUPY834y5Zr+FakHU/tBORO8Uy
         bnmEcf5ftNa3CDJ8Y3m94hAXtWSjoP90ZZ28EU0qbNBwXSsldw+VT1sSI7fsjBH6u2v/
         EsNg==
X-Forwarded-Encrypted: i=1; AL+hErEkCCEUWHLmEeRJNZ7uskJ1uwf4QZuO+1++FJu3P7fhqB9Sog2UyHYRTnW17WDsw12V+pwvbVq9udE=@lists.infradead.org
X-Gm-Message-State: AB4q+uHxbpNDcWvmZlNOYR5PBeIUV52scqsAl60iJiLZ5KGteqbC5VZM
	FDaSjKiuA0XSDcWKz6M3ULiNYddCeCy7AzwMmeP9ae7ZtNIccuNa5TvD
X-Gm-Gg: AZFdTZcWqcFJEgsxqo3nmfSBdjv0BB9NwRVnaD5CcvhwE6Mf/x4WhXpZ1cHI4DDXwBl
	Xdbj4yDXm9uj2KL5q3kQegp8oKxPueVzjxOISzsrm8sJ+FsNqJrooHz/6516/y/ZhG+5pVn7pdu
	5w2Ibhq60UOVeVHv/9EFlUDiWTmGAzAmnExghwHUir6TmzQ/ZulqUh6fCbnn9yrmnmrV2ud7ldM
	jEv4Ra4EkFuVlykPtsHtSgn6Yln5+W4g8Y43dHWU/KqTSE0XAjHV796uUSNn8UgDlVxZIVTdRQL
	R2YG+a7fVgEid9kq9G/VG9lU/l5k9GWly9FW02TL6xsdUI1r/qbU3qERynLDZ+PWpg178ldvTie
	p+XodhnbEQTYMRDc9MvY4q9n3r/cZWbmwppERlnP6fLbpotvUK1QZYLpiOhu/ik6DDZQOXY4La4
	5SE4sdcq4wLRsufeQHyzxml8Cb31b6nG2xdyAZhuIfv167g69qPtbsKSM+O1IqE7bPkMHFoE3Xk
	Fo4XdOnP7UX2rA/qNPiY6oX0L74xhksEuayv4pVIGOCBdCEQve18AvgmxO8TQcfrQipHiKzqT7s
	JW47CYv9FCOsOGz2RMVTSXzS8qykZWBZ/Cnp2uBVhwA3z2harH6j+CaUclAiH7GMXTvOkXkHiVo
	LV2fYnCUrFXNBE2PxbrTUdlygWoHwwsszo+xYQpwJI+HO7TRm
X-Received: by 2002:a05:7301:907:b0:369:f291:49da with SMTP id 5a478bee46e88-3875219bfc0mr12341689eec.40.1796679603141;
        Mon, 07 Dec 2026 13:40:03 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:5d80:1c2b:a0eb:d0c1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm52743596eec.21.2026.12.07.13.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:40:02 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon,  7 Dec 2026 18:39:32 -0300
Message-ID: <20261207213934.315664-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207203810.GA3287559-robh@kernel.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org> <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com> <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org> <20261207203810.GA3287559-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134004_762789_6F8B611F 
X-CRM114-Status: GOOD (  11.59  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob,

On Mon, Dec 7, 2026 at 02:38:10PM -0600, Rob Herring wrote:
> No, Vinicius' series should be fixed. We don't want incomplete bindings
> nor patches that don't apply because of dependencies.

Agreed. I have a revised binding that keeps the D1 fallback and
requires CLK_BUS_OTG ("bus") for the A733. It applies on linux-phy
next without the DTSI patches.

> Or maybe this is another case of needing a bus/interconnect driver to
> manage bus clocks?

USB1 doesn't access the PHY0 control registers behind that gate, and
works with the gate disabled on Alastair's OrangePi 4 Pro. PHY0 does
need it for ISCR and PHYCTL, as Alastair measured. On D1 and A523 MUSB
holds the OTG bus clock, while my revised A733 driver enables it for
PHY0 from phy_init to phy_exit. I haven't found a need for a separate
bus driver here.

The binding checks and the driver build pass. I haven't tested the
revised driver on hardware yet.

I'll coordinate the DTSI change with Alastair before reposting.

Thanks,
Vinicius

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
