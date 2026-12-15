Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0719606A326
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 04:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gjy/ye9X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=okV06sCE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IhDPvgg3b7XUSWz5QGJUna+fX2MKIdmSt1yHmhVGdEc=; b=gjy/ye9XjzltGc9l+WgzXmNTKG
	bD+0QdQq8ZN7fr/mYULGdYhy4UHgX9N205FJlY/MVj7D2x/OwaNGrwnNxrpsi/0seaTnkrakV96Rp
	JJlcNMiJPjqF3mzkAqCSeurdxVKjQ2ZjVrS75KuTz/FrIIBrCmGyZadvEiquVnu1NHdyrkZLsl8UD
	8D32xCDjAMaWiYvIR2QO098gyo7odCrZErx5WFwtcTjKt2afpm4YT9BIIHMVXVLxaCJukmOKAzfcv
	saT0jlgEBFK7Km8AvMkClAZBRRIxxivGIDXo3h6FTUf0ggD68+2lBr0+c89Sx1J2eHkIwYGghH9ne
	DWHz7toQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgwt-0000000CPza-1gnt;
	Wed, 16 Dec 2026 04:49:07 +0000
Received: from mout-p-201.mailbox.org ([2001:67c:2050:0:465::201])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgwq-0000000CPxZ-25We
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 04:49:05 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jq1f30hJqzMlrm;
	Wed, 16 Dec 2026 05:48:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797396539;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8mwm87g8T05CWfexEvXhIBGQ1XCHgNf8bs3GSWeFcE4=;
	b=okV06sCEmaVFeO8y3Zilyystbb4CDPfVudip550WqDSIjQ96NwKgRRfqaF9nmkGQkSDLMN
	bnhA+GAN/Mupq7x+4IXmA3SXWBgR7de5jIKe8o3tH0ffpVDmQwnR6ZA7aWLbjVmN35+5xj
	NRx8Y7jf+jeiqKdkzmA9AwvSltlFYwbOpNrH5jEuUw1VHklFBOG/63PiAJQh2A2qPwmaCy
	Cak4TfVK2gwsL9XSh/XakD6m8SKn5nCjrKo/6ZS/XTtN8v0MMo9MYU0snU7krwWvlPQAlM
	yn3LTdpqpLEo5OVzW2vu3iMx07HqOhM4aoGRkpE+sCclN0tg1OPDIgNItkHpMQ==
Message-ID: <ae9e2d84-88f1-4bf2-a09b-54a194c1d634@mailbox.org>
Date: Tue, 15 Dec 2026 17:01:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: Document Renesas Multi-Protocol
 PHY driver for R-Car X5H
To: Geert Uytterhoeven <geert+renesas@glider.be>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Biju Das <biju.das.jz@bp.renesas.com>,
 Conor Dooley <conor+dt@kernel.org>, Hai Pham <hai.pham.ud@renesas.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Magnus Damm
 <magnus.damm@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Phong Hoang <phong.hoang.wz@renesas.com>, Rob Herring <robh@kernel.org>,
 Tam Nguyen <tam.nguyen.xa@renesas.com>,
 Thanh Quan <thanh.quan.xn@renesas.com>,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Vinh Nguyen <vinh.nguyen.xz@renesas.com>, Vinod Koul <vkoul@kernel.org>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-phy@lists.infradead.org
References: <20261201002008.413380-1-marek.vasut+renesas@mailbox.org>
 <12fa1c54-ff09-4194-8dc3-7e6171675a46@app.fastmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <12fa1c54-ff09-4194-8dc3-7e6171675a46@app.fastmail.com>
X-MBO-RS-ID: 1df53b9cf1d2a88f260
X-MBO-RS-META: fh19meyqts1syjy31qj4i7z5f3md3tjw
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_204904_681210_542B63C2 
X-CRM114-Status: UNSURE (   7.39  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 5:20 PM, Geert Uytterhoeven wrote:

[...]

>> +  resets:
>> +    items:
>> +      - description: PHY0 phy0_phy_reset, and if Ethernet mode also
>> XPCS 0-1 reset
>> +      - description: PHY1 phy1_phy_reset, and if Ethernet mode also
>> XPCS 2-3 reset
>> +      - description: PHY2 phy2_phy_reset, and if Ethernet mode also
>> XPCS 4-5 reset
>> +      - description: PHY3 phy3_phy_reset, and if Ethernet mode also
>> XPCS 6-7 reset
> 
> Drop the "phyN_phy_"-prefixes?

These phyN_phy_ prefixes are part of the reset signal (in HDL) name, 
that is why I kept them, but dropped in v4. The rest is addressed in v4 too.

[...]

>> +        clocks = <&scmi_clk 340>, <&scmi_clk 341>, <&scmi_clk 342>,
>> +                 <&scmi_clk 343>, <&scmi_clk 344>;
>> +        clock-names = "mpphy01", "mpphy11", "mpphy21", "mpphy31", "mpphy02";
>> +        power-domains = <&scmi_devpd 17>, <&scmi_devpd 18>,
>> +                        <&scmi_devpd 19>, <&scmi_devpd 20>;
>> +        power-domain-names = "mpp0", "mpp1", "mpp2", "mpp3";
>> +        resets = <&scmi_reset 340>, <&scmi_reset 341>, <&scmi_reset 342>,
>> +                 <&scmi_reset 343>, <&scmi_reset 344>;
>> +        reset-names = "mpphy01", "mpphy11", "mpphy21", "mpphy31", "mpphy02";
> 
> The SCMI clocks, power-domains, and resets do not match the hardware.
> FTR, current SCMI implementations do not provide the USBSSPCLK_HSCN_PCI4
> clock :-(
I will do v4 on top of the remap method, so the scmi bits will go away.

Thanks !

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
