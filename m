Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7D6606A324
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 04:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=47tiCvW3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=BDw6a0j3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uz61LYYSiOE8x9HxZJSPgeZ4qainysLvkDbwQEEbKMM=; b=47tiCvW3NilxZldHmeupJrH/7t
	l8n16yIuZ48znxE5GOgoPvFUugMvBwWvlA0CZ26s34HgRLvDM81pS3Q84BSnP+wRPa1FnmpcnP44D
	Gt6usk84GXYwPWWyMXQ55rwiRDhFmB6verStGX2YRt0+Arc98m7qwouSJCn0pkD6NGEc75zZTqWZ8
	Gm479zEyeVK87eKnhIGs17qgNpk0mquGWW1WmCyvulazZA/pZv9THIncSSvNx+ss1k8V3l6pSHH7S
	K3aBDwDTxoAWnEVCyOcHE9Zml2LyGsb0ZDBNJULS5el1ssoqmtE+DeNDRQKuGOLxxBLkk10XF4i5D
	ug+BbzZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgwv-0000000CQ0X-1skM;
	Wed, 16 Dec 2026 04:49:09 +0000
Received: from mout-p-202.mailbox.org ([80.241.56.172])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgws-0000000CPxs-0ncw
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 04:49:07 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jq1f64bJWzMlrm;
	Wed, 16 Dec 2026 05:49:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797396542;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=im+Xi/JkAz+Bj1lkrgwg6P4wyvYiL+I8UZGmgsicW7E=;
	b=BDw6a0j3OccSN9nTSA+n88Ex2zO1Fyz9Me+9oE6azyJSC/QdBvNiNZHkh1NO7a0UFQhHV9
	iw/KJqpkxxtWS9KcZ9wNAG9F17f5M1aixij+6HMazSVZJhreGCb2lrUdS1e3Fme+0U81mE
	p+lRKMVJsVxKRQSUiMLvyjT4uD5JFPPBAAjajmlLbS+yZOBJiZZSqFYISIQsQe8IB4dudq
	Jen1Po+8Avud0nOzr4zbSof8I8y1eR06cQE+TZkX1XE6gU5FcmBIqX7jLBcIOZ6MPzmsQQ
	eDcZgPmKDopXjzlaGN4Dysa3i6WW8oceNjCss+kO+wU/YfpL4Y+R6qNSX9mfsg==
Message-ID: <97b33612-e195-4839-8ef0-15c7e06aaca3@mailbox.org>
Date: Tue, 15 Dec 2026 19:23:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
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
References: <20261201002008.413380-1-marek.vasut+renesas@mailbox.org>
 <20261201002008.413380-2-marek.vasut+renesas@mailbox.org>
 <85a0ab38-1ff8-4fcc-bedf-2ce07caab5e0@app.fastmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <85a0ab38-1ff8-4fcc-bedf-2ce07caab5e0@app.fastmail.com>
X-MBO-RS-ID: 077446e3e9cc8c43b00
X-MBO-RS-META: ecguccyp57d1j4t1aotqiahp4qaiz4a7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_204906_380682_C57A9AB9 
X-CRM114-Status: GOOD (  13.05  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 6:09 PM, Geert Uytterhoeven wrote:

[...]

>> +static int mp_phy_init_pcie4(struct phy *phy)
>> +{
>> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
>> +
>> +	if (phy->id != 0 && phy->id != 1) {
>> +		dev_err(priv->dev, "Invalid PHY ID for PCIe 0 or 1\n");
>> +		return -EINVAL;
>> +	}
>> +
>> +	switch (priv->num_lanes[phy->id]) {
>> +	case 2:
>> +		if (phy->id == 0) {
>> +			mp_phy_init_pcie4_ch_req(priv, 0, 0, 0x2020201, 0x80004);
>> +			mp_phy_init_pcie4_ch_clk(priv, 0, 0);
>> +			mp_phy_init_pcie4_ch_rst(priv, 0, 0);
>> +		} else {
>> +			mp_phy_init_pcie4_ch_req(priv, 2, 2, 0x2020202, 0x8);
>> +			mp_phy_init_pcie4_ch_clk(priv, 2, 2);
>> +			mp_phy_init_pcie4_ch_rst(priv, 2, 2);
> 
> "0, 0" and "2, 2" are actually "first, last", with
> 
>      first = phy->id * priv->num_lanes[phy->id]
>      last = first + priv->num_lanes[phy->id] / 4
> 
> right?
> 
>> +		}
>> +		break;
>> +	case 4:
>> +		if (phy->id == 0) {
>> +			mp_phy_init_pcie4_ch_req(priv, 0, 1, 0x2020201, 0x80008);
>> +			mp_phy_init_pcie4_ch_clk(priv, 0, 1);
> 
> Same rule for first and last?

Considering the slight differences between the various cases here, I 
don't think this is worth the extra complexity.

>> +			/* No reset pulse here. */
>> +		} else {
>> +			mp_phy_init_pcie4_ch_req(priv, 2, 3, 0x2020202, 0x8);
>> +			mp_phy_init_pcie4_ch_clk(priv, 2, 3);
>> +			mp_phy_init_pcie4_ch_rst(priv, 2, 3);
> 
> Same rule for first and last?

Same here, this one has a reset pulse for example.

>> +		}
>> +		break;
>> +	case 8:
>> +		mp_phy_init_pcie4_ch_req(priv, 0, 0, 0x2020201, 0x8);
>> +		mp_phy_init_pcie4_ch_req(priv, 1, 3, 0x2020202, 0x8);
>> +		/* No clk settings here. */
>> +		mp_phy_init_pcie4_ch_rst(priv, 0, 3);
>> +		break;
>> +	default:
>> +		dev_err(priv->dev, "Invalid lane count for PCIe 0 or 1\n");
>> +		return -EINVAL;
>> +	}
>> +
>> +	return 0;
>> +}

The rest is addressed in V4, thanks !

-- 
Best regards,
Marek Vasut

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
