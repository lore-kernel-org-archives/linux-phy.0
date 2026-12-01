Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3C8606A320
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 08:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T+dqKkFJ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=lSFFdBpD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=jta/vZTJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=z1iTbKN2H9MGBaj38dufGoXYsATlvPbFandm1aES8sc=; b=T+dqKkFJ++f32a4a6HYySwCbnG
	GtOzVfhLuftyXHQQsvmnYnmUQlokhXrDsaZ+qN8Tr9WOJnXi6PzSkvomHS2pAlymdTqP3n8wwm1mY
	QUqa1Jutkr7VlVQtpboTp3oRv/fiZGQH/O4+5GX/Q+5EhZPjRBGdZbzrjH2gM5vNNYouLIETdAek2
	VaXDDXWU40ZmKc/8GHAOJ1PoQQT5aOv+pcBVndBzcew0Bg5o6UC2Vf4SL2L/GKKgh3ep6ItpJAobQ
	MPPMFzHW9ukkP5H4Bj0eOhX5+2XAqhfTz0W6eCGNiad9qf0vDeQv8p/he6+W4cvikWbCys9PYiQRb
	OfQf1NVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIqE-00000006xru-3gLu;
	Tue, 01 Dec 2026 08:03:58 +0000
Received: from flow-a2-smtp.messagingengine.com ([103.168.172.137])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIqB-00000006xqu-4Abo
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 08:03:57 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 12EA31380D8B
	for <linux-phy@lists.infradead.org>; Tue,  1 Dec 2026 03:03:53 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 03:03:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796112228;
	 x=1796115828; bh=fs7V9pBcmnNI6oQZUeQuVeUdCpy9wqbv2+5o1Pec6Nc=; b=
	lSFFdBpDcbsVanTXakTL0e5ebfWWYxu6BAtEiV8S7xCfnU32Db/XWlbvialqVswT
	1DWrVqKalufK8Z3DKeMV9mJGXc5rsMUAfTqaFNndBwEhJNSfV66xyM5O3jACjGLh
	OiInQN31avK8LdOrglhbC0qk5yAT3eVNPmiTKTnEH46LQan2R1vKFMARJlZGEOsJ
	CZwaGh5QOzNKPkGtB9kAXWu8M1u/5yAI72Vrj6gZCPxu0EXRebDq2CZ6Ju3njqKh
	X1XSJeXJiXx1ne4GSNp+G85pMD24GsVIa+qjqdqkIFIU5wyGs4eycg7bevxTnlE4
	ZKzw1hRWDHudv89fpcCNng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796112228; x=
	1796115828; bh=fs7V9pBcmnNI6oQZUeQuVeUdCpy9wqbv2+5o1Pec6Nc=; b=j
	ta/vZTJLb7K/BTN9JeOZRFtzN1qmxTImMo6Jl0KH9b8zAdAJDpyP1Y6j3oaGeTkq
	wonmf0lh240gZ4gOlG2V9Lhbwgsd2tyPHcb02m/fGi9+Xa6QlQHEn6IFQBOD3MPu
	6GKnRZ+yM9fpNPeksFFMOTuoI4q/CfYk6fwEsl+UsswBqM6z2NTYhPexivKgSoUF
	0ivTwpNvjFjNPeGg3N9sJZBGt78U610s11WHxL+NwuFbmHUwcIvQfmoX1Ap6fOV0
	J4Qcjl5Ebj+qk5KhbND6sBMq1J6m6uSlDB39Zts/j3akaeYZglG933vhizI64F5P
	Yjn1eELattyQwNaqpuu/w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796112228; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:ASBBnbXvWE1Q+9s7u1sfUFUQE2fbR/uTJdlpWl0D1D1mm5/
	ks/ar70voA6kLpcysriytIKVIDAwMl30ROTbGIL3AZ66DsCKgKRiiPKchrB21HDq
	8zSEBjFLuCqk7QoV8/azS8THHmYOhnhV9yQVAJAulNf6A5WoDslADoZ+9s9zw7Ib
	jYVHD95+MPdMM82H5PR/JcAj6Oi/7c6bjvgDaoUcYhJkyfdq39rW2yAfJGKd4Pyh
	Vtw5pJ13jl6cY4+70VcdCUarpCXHRrP3Dg+fG9suo/r2eRlwq2bdBQY/9+R6doHm
	pQWuNapWWvphdA8YffC5+rkWPZqtQmnBiL8ozfA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:N0Ay9EhxeGnRa5I1NmtCDRyD9qSroSEKf6BgJFnmy0g=:YpTiTxZQuVMI0kQwu4ybDaadr2wk2tB9xRbjbkCj6Fw=;
X-ME-Sender: <xms:Xn8Oa-GWzDLSJGDMbj6QGhsIj5nzX1Nh9iOorFiMiTvJFIXOzEUERQ>
    <xme:Xn8Oa6I3pYH80n4f7Wyjo6bAoPYjsvBBHtzxGcm59bXv0dovUnliC5LUYVASkoP2U
    4DMX0ac12kNnRJpNNGygMt2riP0BOjoTF05UKAv9QTW5ZMa7xXtv-_D>
X-ME-Proxy-Cause: dmFkZTF2jgXGk6huF/PC2rzxuzPasKsEWwWzO2ET6cqbbRHEWW/PIJNJADjiJD3pmvn8o3
    40CBueYFYYlFrPQCLpLEF+rBKGvpLjOOKBbz2/JYndtSQ6hgXfNC9r2oAAewa3dIVJKkn+
    HkQkI07Vg4t/YGZfCswt+srrhtBTAAGDRS6QLHY/Aojhtn9JrDKAEKNgq5Riwvkj6C4xuO
    dVCoq5fYaOxcwDUWFQe3gyKqMObFnSFGEOsVPyX5r9OunpkUv/O/4+E8o2fwIOaedgml8g
    HnYVCg8oUk45RZAva2THjCuNbtZawvCLgrQpd0B0A+U1Bl7z4Arm22Joyc2oajyjXcCGmL
    Omk/YmGhlISz/Hgkj/uCg3XPlhKVIzYi4YpETmBHl6oLeZ24sazywNi50Lt0q5oNMpiDPf
    u3HENzQNQGR8ioXN2W9cUSX/GfZpQg0x5ibgwEZnhYBIkjjH6iFys5tqIljiCVjdg4hGHP
    pCpoSTBOuw/G883Ff3P2LzIGhK32xOHVv6kO8wbmWWlhysAYsg6JExjyH244WqSrGygz24
    Vo4t8rJyBv88RyXd8TEvlPj4ehPjC36GWG1iL+1zvK2OOzA8AfbCYLmQ910jNmWt05JsDv
    tnw9yksaIlpZIBZAqu8Gz+lzbyf+iWDjEdFBGe4TSA8z1GCAsGWJujxyslMg
X-ME-Proxy: <xmx:YX8Oa40ADptUWHTTW6AHjGsXblDEcF3Ql4gxfq3fNytYHxYPXiNRdg>
    <xmx:YX8Oazix3XzHLOzRcKwUKBpMGNqsInn3197OZJ9TQF7W40CWwpjxkQ>
    <xmx:YX8Oa2UI-xumHAXfoy3wa8AbMQlA-mxVcyXXA6N7vDgZfEG4bnPf8A>
    <xmx:YX8Oa_ynwdwo9f9SjPi7wtvNvBO5_w5I9gPB9jx8Dg7MbJ8EKXUymg>
    <xmx:ZH8OazBhfUIZRnOpuUiuANxb0ez5F7pMn_LdvM__Oapoef96Dd1u0Xjy>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 048AAF8009C; Tue,  1 Dec 2026 03:03:42 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ag0XD5FkW7ns
Date: Tue, 01 Dec 2026 09:03:21 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Marek Vasut" <marek.vasut@mailbox.org>
Cc: "Thanh Quan" <thanh.quan.xn@renesas.com>,
 "Phong Hoang" <phong.hoang.wz@renesas.com>,
 "Hai Pham" <hai.pham.ud@renesas.com>,
 "Yoshihiro Shimoda" <yoshihiro.shimoda.uh@renesas.com>,
 "Arnd Bergmann" <arnd@arndb.de>, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Conor Dooley" <conor+dt@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Magnus Damm" <magnus.damm@gmail.com>,
 "Manivannan Sadhasivam" <mani@kernel.org>,
 "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Rob Herring" <robh@kernel.org>, "Tam Nguyen" <tam.nguyen.xa@renesas.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Vinh Nguyen" <vinh.nguyen.xz@renesas.com>, "Vinod Koul" <vkoul@kernel.org>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-phy@lists.infradead.org
Message-Id: <274d1d76-098a-4bb1-8ba1-c1c1689dffdf@app.fastmail.com>
In-Reply-To: <76cc2ebc-9e5c-48eb-8219-4577045f01ac@mailbox.org>
References: <20261129173739.282027-1-marek.vasut+renesas@mailbox.org>
 <20261129173739.282027-2-marek.vasut+renesas@mailbox.org>
 <8e77b7aa-b5cb-4e60-9a01-a37bd6791b22@app.fastmail.com>
 <76cc2ebc-9e5c-48eb-8219-4577045f01ac@mailbox.org>
Subject: Re: [PATCH v2 2/3] phy: renesas: Add Renesas Multi-Protocol PHY driver for
 R-Car X5H
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_000356_256949_C0E977DE 
X-CRM114-Status: GOOD (  21.73  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On Tue, Dec 1, 2026, at 00:01, Marek Vasut wrote:
> On 11/30/26 5:42 PM, Geert Uytterhoeven wrote:
>>> +static void mp_phy_init_pcie4_ch_req(struct mp_phy_priv *priv, const int chs, const int chd,
>> 
>> unsigned int first, unsigned int last
>> 
>>> +				     const u32 cntxt2, const u32 txreq)
>> 
>> No need for all the consts
>> 
>>> +{
>>> +	int ch;
>>> +
>>> +	for (ch = chs; ch <= chd; ch++) {
>> 
>> unsigned int ch = ...
>> 
>> Or perhaps drop ch and just increase first?
>
> Can you please clarify this "Or perhaps ..." part ?

With the const on chs (== first) dropped, you don't need a separate
loop counter but can just do

    for (; first < last; first++) { ... }

>>> +static int mp_phy_init(struct phy *phy)
>>> +{
>>> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
>>> +	struct mp_phy_chan_priv *chan = &priv->chan[phy->id];
>>> +	int ret;
>>> +
>>> +	if (chan->initialized)
>>> +		return 0;
>>> +
>>> +	/*
>>> +	 * Note: Current source code support for Ethernet, PCIe initialization
>>> +	 * is based on the bare metal code shared by the board team.
>>> +	 */
>>> +	ret = pm_runtime_get_sync(priv->pd_list->pd_devs[phy->id]);
>>> +	if (ret < 0) {
>>> +		dev_err(priv->dev,
>>> +			"Failed to power on domain for channel %d: %d\n",
>>> +			phy->id, ret);
>> 
>> %pe and ERR_PTR(ret)?
>
> pm_runtime_get_sync() does not return error pointer ?

Indeed, that's why ERR_PTR(ret) is needed, to convert the error code to
an error pointer, which can be converted to a human-readable symbolic
error string using %pe.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
