Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C093606A681
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 22:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ur6Dsaqk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=uH7FoUuU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SWE/1rpObGJNvwvog7ecpAVs73udT6LBHwfN3aWfaYw=; b=Ur6Dsaqk+bru4YDHkNrUMXIfrk
	tt8o0wxXpk+Y9/AcBP5bRH6Jpe93pG6HLZnrJMs7JCv/Sh6SZzP0dsbkxZeT4HW3nNUWCmrJXe+aB
	qtVvPEOuOSUDMOqUw1GCcIr7f0DNbdBaldMLLm2Dfpos+I83sw1MRbC2blzqth03RUFgfmMDbJ2AM
	Bt/SVLBlswpFGPiU+xtEe5Lj82qmrvQtVbIkTiUWj8kEfDivGL7aG7lZlfnj+BYjMxYjpTo3wkArN
	sfS/sRIhlDUGTCnuFwSEh+x6FcYIvyKOiSypMuiwgDjV0NYkm7Ooj29N9YKYQCbF0uCz99xkdLE3O
	HZ5LrAxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefzo-00000003i2E-43S1;
	Fri, 18 Dec 2026 22:00:12 +0000
Received: from mout-p-101.mailbox.org ([80.241.56.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefzk-00000003i1j-2RjW
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 22:00:11 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jrhQm0GlBz8v1B;
	Fri, 18 Dec 2026 23:00:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797631200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zSyoUN3e9RFOC8TWjTbWVN6VqYIjKhsdrlp2GFG3aCs=;
	b=uH7FoUuUAV2iE28BgBc8xHJG2B9DCPxIK/8ux5874nWdC1otsO6/z4sz3p0EmbFW3vBv1s
	DuocXERbkqPXwGU1fbo15XpFKLCW9DZiVI2630yKfv+HuvsevtvmXPAP7FjDon4QpKJpxs
	IPGyrP8jKb+4ll9yLi6PxwXeNb4aU97hc3sSyn9lp+izkuTDClHWCOOaaMdSLA5w8qlKJx
	4bCmnURKZ/bTn39Zakgl0mTpFLMoF1Tl6zYoz9VtPAf93foRP5SEUefBOVHFMuEZ0SrHvb
	NYPA+e8GJTOfekKyFbET7Z7Fxx5XF1Ag4bhmlkX0GWrLUBqtjC6aXcXHEVimhA==
Message-ID: <a0a86cbb-dabf-4671-b80d-6f15ed46ed69@mailbox.org>
Date: Fri, 18 Dec 2026 22:59:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
 driver for R-Car X5H
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Thanh Quan <thanh.quan.xn@renesas.com>,
 Phong Hoang <phong.hoang.wz@renesas.com>, Hai Pham
 <hai.pham.ud@renesas.com>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 Arnd Bergmann <arnd@arndb.de>, Biju Das <biju.das.jz@bp.renesas.com>,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>,
 Tam Nguyen <tam.nguyen.xa@renesas.com>,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Vinh Nguyen <vinh.nguyen.xz@renesas.com>, Vinod Koul <vkoul@kernel.org>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-phy@lists.infradead.org
References: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
 <20261215184723.332083-3-marek.vasut+renesas@mailbox.org>
 <793a85ae-d177-45ab-b27a-c9ef174ad8e1@app.fastmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <793a85ae-d177-45ab-b27a-c9ef174ad8e1@app.fastmail.com>
X-MBO-RS-ID: 231608cd2fabe7f5aa1
X-MBO-RS-META: o5desi4xhbf548rnqh4x3o1thw9xp33b
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_140008_799777_474EDFAD 
X-CRM114-Status: UNSURE (   7.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 2:58 PM, Geert Uytterhoeven wrote:

Hello Geert,

>> +struct mp_phy_priv {
>> +	void __iomem *base;
>> +	struct device *dev;
>> +	struct dev_pm_domain_list *pd_list;
>> +	struct reset_control *reset_core;
>> +	struct reset_control_bulk_data reset_phy[MPPHY_NUM_CHANNELS];
>> +	struct clk_bulk_data *clks;
>> +	int num_clks;
>> +	const struct firmware *fw;
>> +	struct regmap *map;
>> +	struct mp_phy_chan_priv chan[MPPHY_NUM_CHANNELS];
>> +	u32 num_lanes[MPPHY_NUM_PCIE];
> 
> num_lanes is only compared to literal numbers 2, 4, or 8, or divided
> by two to get the number of pairs.
> Perhaps replace it by num_pairs or num_lanepairs?

It is called lanes with PCIe, so let's keep that.

As for the rest, whatever was still applicable is applied, thanks !

[...]

-- 
Best regards,
Marek Vasut

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
