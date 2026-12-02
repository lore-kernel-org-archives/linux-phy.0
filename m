Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE05606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 03:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4U/hvEGq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jjyWM58c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IVmXAlu9+LxELxknoxpv+lmRcmHHXZukeKrrNzDy/FQ=; b=4U/hvEGqTLfbdxHBJK09L6JUfV
	t374YK59gOIdD16+hnoitPcFu4YHbp5VEJMbfYvUUl4rNR4nhXBTeHbb20bCpVL8kf/Xp1JJaWAAb
	RQkZ7/PFO7rXL6/iqWpWYCbcdlUXWh3dJ8iirJCUV1IoqRewA9GMIzFFd43mIRU23PgpxE/Kyttcu
	sfJc3DSNIL13VcRrVF3ppcPWHQQLIx3d8Lfpt+XcMN1jx3rDyz/DG2abo1rZv9ZPKKRdrWZ7dh731
	v1aYolc6CrfsTvUi1aIelQnt7MMN9+TPaLmhCRu6X6n+y9po0zGrY3DY+fhJPCRGGg9tak5ztoVz9
	/JUqt+WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbKq-0000000A8JS-2dcf;
	Wed, 02 Dec 2026 03:48:48 +0000
Received: from mout-p-201.mailbox.org ([80.241.56.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbKm-0000000A8J4-3UGo
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 03:48:47 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jfNyv0l9kzMlW1;
	Wed, 02 Dec 2026 04:48:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796183319;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0PbsFT5impULNo37M+V0w+nJt/j3r0OHLTm7plsBudk=;
	b=jjyWM58c87haM1klLSyqrDEFaF509Psk3Uu86YVEAb1G4KlUgVgvMkM49j7ynOdj6nQn5L
	iYOzFA3Y5Kp4meLEZCj20D3pAUXfbgDm3z3pC5Sl5cgP/Ka0r/DTN0WGVJh3YmD58d8PJ7
	rrOnQWYSScMs0fpuoHb2IGxuIMTFJwzfUKFwhNgGKldW5dkCCyOR2y06Ws04mpnZd3RaLK
	oDQz+kc6NQ1V5J1pzZH4vCQVMHsVLnVliEGZo5QIODXYeh2Xub7znSlYmQ5nl9mRh60GB4
	F+V2UV0dI8ywWpWSW3nYsS6LrhQyjdwCA2tFYmDa6bUtHbEeEg3bP4sI66J3nA==
Message-ID: <207be180-6792-4382-ac96-11ce290813b0@mailbox.org>
Date: Wed, 2 Dec 2026 04:14:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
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
References: <20261129173739.282027-1-marek.vasut+renesas@mailbox.org>
 <20261129173739.282027-2-marek.vasut+renesas@mailbox.org>
 <8e77b7aa-b5cb-4e60-9a01-a37bd6791b22@app.fastmail.com>
 <76cc2ebc-9e5c-48eb-8219-4577045f01ac@mailbox.org>
 <274d1d76-098a-4bb1-8ba1-c1c1689dffdf@app.fastmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <274d1d76-098a-4bb1-8ba1-c1c1689dffdf@app.fastmail.com>
X-MBO-RS-ID: 54ef990c5ae244a5e9d
X-MBO-RS-META: eyfzky1j346te7w18w8wgoe1prua8uen
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_194845_019758_B12478DA 
X-CRM114-Status: GOOD (  16.93  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 9:03 AM, Geert Uytterhoeven wrote:

Hello Geert,

> On Tue, Dec 1, 2026, at 00:01, Marek Vasut wrote:
>> On 11/30/26 5:42 PM, Geert Uytterhoeven wrote:
>>>> +static void mp_phy_init_pcie4_ch_req(struct mp_phy_priv *priv, const int chs, const int chd,
>>>
>>> unsigned int first, unsigned int last
>>>
>>>> +				     const u32 cntxt2, const u32 txreq)
>>>
>>> No need for all the consts
>>>
>>>> +{
>>>> +	int ch;
>>>> +
>>>> +	for (ch = chs; ch <= chd; ch++) {
>>>
>>> unsigned int ch = ...
>>>
>>> Or perhaps drop ch and just increase first?
>>
>> Can you please clarify this "Or perhaps ..." part ?
> 
> With the const on chs (== first) dropped, you don't need a separate
> loop counter but can just do
> 
>      for (; first < last; first++) { ... }

I think I will opt for easy readability with this one.

>>>> +static int mp_phy_init(struct phy *phy)
>>>> +{
>>>> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
>>>> +	struct mp_phy_chan_priv *chan = &priv->chan[phy->id];
>>>> +	int ret;
>>>> +
>>>> +	if (chan->initialized)
>>>> +		return 0;
>>>> +
>>>> +	/*
>>>> +	 * Note: Current source code support for Ethernet, PCIe initialization
>>>> +	 * is based on the bare metal code shared by the board team.
>>>> +	 */
>>>> +	ret = pm_runtime_get_sync(priv->pd_list->pd_devs[phy->id]);
>>>> +	if (ret < 0) {
>>>> +		dev_err(priv->dev,
>>>> +			"Failed to power on domain for channel %d: %d\n",
>>>> +			phy->id, ret);
>>>
>>> %pe and ERR_PTR(ret)?
>>
>> pm_runtime_get_sync() does not return error pointer ?
> 
> Indeed, that's why ERR_PTR(ret) is needed, to convert the error code to
> an error pointer, which can be converted to a human-readable symbolic
> error string using %pe.

Oh, all right, added in V3, thanks .

-- 
Best regards,
Marek Vasut

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
