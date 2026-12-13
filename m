Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B06606A31D
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 09:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3xdeQJJu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vroDD5Dk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:From:To:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tLeIijEyWdLjVSjFXB8Mqy4GZBw1EelzAP3Dz3YhWXs=; b=3xdeQJJuTtnY49bZjEb3udsUUu
	VLrP9XZiuVLjDd+ER5IBRnYBdY9oMNkQFM0jRqlZTuEYo6Tdibm3cs9+rBaCvXzKlnSMWi7T4XqpK
	pD8qBhKW0rQhWq8sMIlGrtYkuIlo352e8bP3RRuj18raoDvgSJarHKHLyJpZQAKgHYi/LyYuU3KR+
	sAsFhQWAEZlSxX3GJT5vLRh/eEzUDQOn5KvUYNXClcdPJzsMfQefgNQ5j60aseDK/1jry0bHlvCwd
	7lwrxI327Ro92z8w4A55+1Md2wNQvdNdi3h1BZmgmmKlGTJt410EBdCeparb3sAo7Zq1vzsR1X3nt
	DeJqvN5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgAJ-00000004Thw-0o1r;
	Sun, 13 Dec 2026 09:46:47 +0000
Received: from mail-244116.protonmail.ch ([109.224.244.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgAE-00000004TgI-1oRG;
	Sun, 13 Dec 2026 09:46:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797155199; x=1797414399;
	bh=tm9sfNNpu0xEKPanyatIp5YHzUBzwxpL3y7NWUJz7m4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vroDD5DkTOqa9x7wj60mW99BmfjEKDHXfRVb+Px/EMxHfj/R1Kpu7ts2KX6tjgKfW
	 HoGy4sS+lSZ7AnQeFW815k7+FCJU5qJDrXFAOgB4tiKOde03Hfxcqu0nhz0VMUjrLF
	 0NaxVU02ja43Mfcjf2elLqEzxXA1DKvWqKeIhT9AuLdhazTaqwJ3f4lyPQj+jMvNhp
	 fUb94sET3yJxh+Cmbv78iNgG4rOtNKfTijn4E6ho3Q/1IzU35+925+cXrF1XrpW/MJ
	 gADnBfvInL8uuIAm+lNZvBRpCMUIuRF0Uh1kc2fZCedMPJMg3jfRGcwwCXZUo1ZcMt
	 r5Hcp4BuDCmpg==
Date: Sun, 13 Dec 2026 09:46:37 +0000
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
Message-ID: <RDnDzSZWplWoK-RyYBxJEM9XYj-i3yAu0ZioNHkhs9HLIjRsM7hKfwvSdxr_NkfTWh_1LsREY2VwbUcNbbDSYZNpKWZ4wyFkd-cxgdnOCj0=@protonmail.com>
In-Reply-To: <20261213093327.1123580-1-venkat.yadlapati@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com> <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com> <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com> <20261213093327.1123580-1-venkat.yadlapati@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ab4122db166aa537fd51aa4025d5cdce43484faf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_014642_617702_E9ED0989 
X-CRM114-Status: GOOD (  18.01  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, December 13th, 2026 at 11:33 AM, Venkat Yadlapati <venkat.yadlapati@yahoo.com> wrote:

> Hi Roman,
> 
> On Sun, Dec 13, 2026 at 09:17 UTC, Roman Vivchar wrote:
> > This is the wrong layer to handle this. Nearly every mediatek mobile SoC
> > since early mt67xx (and even some mt65xx!) has this exact issue, including
> > many MUSB-based SoCs. Adding workaround in MTU3 doesn't fix the problem
> > properly.
> >
> > This should be handled at the PHY level instead. Take a look at the T-PHY
> > draft [1] and check if XSPHY has similar way to force role.
> 
> Thanks, that makes sense. I followed the MediaTek downstream driver,
> which forces VBUS in the MTU3 device MAC (U3D_MISC_CTRL) for this, but
> I agree a fix in the PHY would cover the MUSB SoCs as well.
> 
> The XS-PHY has the same U2PHYDTM1 register as the T-PHY (the driver
> already uses its FORCE_IDDIG and RG_VBUSVALID/AVALID bits), so I'll try
> your approach there: force VBUSVALID/AVALID/BVALID and clear SESSEND
> when the role switch sets the PHY to device or host mode, and let the
> OTG mode drop the forced values when the Type-C controller reports no
> attachment. If the device MAC then sees the session end by itself, most
> of the MTU3 changes in this patch should go away.
> 
> Is your T-PHY patch going to be posted soon?

We're mostly busy with mt6797 right now, where I can't test role
switching due to lack of an OTG cable. I'd rather not send more
mt6768 changes until at least initial DT support is merged.

> I'd like the XS-PHY change
> to follow the same scheme (a per-SoC flag in the platform data rather
> than a DT property), and to point at it in v2.

I'm still not sure if it should be per-SoC or DT properly. On mt6595
VBUS/ID pins are physically present, but as far as I remember, from
mt67xx onwards they were completely removed. Your pinctrl driver
should tell if you have physical pins.

Best regards,
Roman

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
