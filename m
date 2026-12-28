Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3492F606A6A4
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 14:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sYhrIFCz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PUGi5jit
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:Cc:To:From:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ahKY5ProiSHKtrc3FhsP7NOLQTPqbrJ1WoNJSxiL9ts=; b=sYhrIFCzoP9+HS5dLc4VommfZe
	5mS6PRfNiNR+LM5CB3egemC2Caj92twZkhPTUdyK93LDFwJhhICqp9mo0ZvTZu6z2/HURugjcSOxn
	NaFpLVNuQrVOw5aPbd5KlMEnPqOO5r+TQ1khlbHdsog5WZecU/1f1wEh5rj+bdkU923q6Io57xtmA
	yC7BZRqjX6Rgvob39rKTpncBOD96L/+RfKUocrSXou6kLbW8PSBErZOqu7bz6KmMaSjQA8uUgSHhG
	23EQHQ4/jMXTnURiw4QxRBmtnxquNcIhGrb5jWEuhuq5i7polhxZ3mRZIUHVDchGhpBxympqeviB7
	wVf0Cd0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBfL-00000002Rgz-3svr;
	Mon, 28 Dec 2026 14:25:35 +0000
Received: from mailout1.w1.samsung.com ([210.118.77.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBfI-00000002Rfw-09on
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 14:25:34 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261228142526euoutp019b2c580244f061249b86f2b91aa3a00c~1cQ0IJtMe1288012880euoutp01D
	for <linux-phy@lists.infradead.org>; Mon, 28 Dec 2026 14:25:26 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261228142526euoutp019b2c580244f061249b86f2b91aa3a00c~1cQ0IJtMe1288012880euoutp01D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798467927;
	bh=Ino8TVhcW//OW+j6U/AlA3His4r3iPF8Dl5jv9tEnqQ=;
	h=Date:Subject:From:To:Cc:In-Reply-To:References:From;
	b=PUGi5jitlrTBIoC6ZDxTAwQh7rU9B81EAEFSoFXkE3kwxH8hxk/20VU9KkKV8xMgx
	 U9rN3EF40QYYXJwNINpj5QPNWLI9jQsGbzxN6/kGT3wgpWkK9f3P4FutsRPb5ZrF/U
	 tRXJc+GpYYCftl3RjSK4iaFygv34vBppZGkvJ0fY=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261228142526eucas1p10fb3df376a60e7be393b2f1a92df9d77~1cQzv2Sqn2813128131eucas1p19;
	Mon, 28 Dec 2026 14:25:26 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261228142526eusmtip15090bbbdc75147a96a258b7c035dc69c~1cQzSWQgG1756517565eusmtip1H;
	Mon, 28 Dec 2026 14:25:26 +0000 (GMT)
Message-ID: <b6d0551f-8a85-44d2-b736-c5455ff7003f@samsung.com>
Date: Mon, 28 Dec 2026 15:25:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] phy: starfive: jh7110-inno-hdmi: Fractional pixel
 clock fixes
From: Michal Wilczynski <m.wilczynski@samsung.com>
To: "Michiel W. Beijen" <mb@x14.nl>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, Heiko
	Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, Hal Feng
	<hal.feng@starfivetech.com>, Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Content-Language: en-US
In-Reply-To: <b6f08304-95ad-4e96-8953-ac280223e812@samsung.com>
X-CMS-MailID: 20261228142526eucas1p10fb3df376a60e7be393b2f1a92df9d77
X-Msg-Generator: CA
X-RootMTR: 20261228070420eucas1p28e29007d89e84a820721b486fcea25ac
X-EPHeader: CA
X-CMS-RootMailID: 20261228070420eucas1p28e29007d89e84a820721b486fcea25ac
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
	<CGME20261228070420eucas1p28e29007d89e84a820721b486fcea25ac@eucas1p2.samsung.com>
	<20261228070406.3306097-1-mb@x14.nl>
	<b6f08304-95ad-4e96-8953-ac280223e812@samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_062532_641051_FF4429FF 
X-CRM114-Status: GOOD (  23.47  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 14:19, Michal Wilczynski wrote:
> 
> 
> On 12/28/26 08:04, Michiel W. Beijen wrote:
>> Hi Michal,
>>
>> I own a VisionFive 2 Lite board, tested your PHY v8 patch set and ran
>> into two things, here are patches:
>>
>> The first is a bug in the series. A pixel clock that runs the pre-PLL in
>> fractional mode makes my monitor drop the link every five seconds or so.
>> That includes 1920x1080@59.94 which you included. Integer rates such as
>> 148.5 and 241.5 MHz are fine. The StarFive vendor driver always sets bit
>> 7 of register 0x1a2, setting this fixes it for me. Unfortunately I don't
>> know what that bit really does, since bit 6 already keeps spread
>> spectrum disabled. Do you or Hal have documentation for it?
> 
> I can confirm v8 leaves bit 7 of 0x1a2 clear: reading the register back
> at 1080p59.94 gives 0x40. My capture device doesn't drop the link either
> way, which is probably why I never saw it. I'll fold your fix into v9 of
> the PHY driver with:
> 
>     Co-developed-by: Michiel W. Beijen <mb@x14.nl>
>     Signed-off-by: Michiel W. Beijen <mb@x14.nl>
> 
> if that's OK with you.
> 
> 
> 
>>
>> The second lets the PHY compute the pre-PLL settings for rates that
>> aren't in the table, from 87.5 to 297 MHz. That brings back
>> 3440x1440@50 at 266.58 MHz, the resolution I need for my display, which
>> the monolithic driver could do.
> 
> I'd rather not go this way. The table only lists rates that are known to
> work, and computing settings for everything in that range would let
> through modes that nobody has verified on this PHY. If you need
> 3440x1440@50, please send a patch that adds a 266.58 MHz entry to the
> table, tested on your monitor, once the PHY driver is merged.
> 
> I'll send v9 in early January. A Tested-by on your monitor would be very
> welcome then.
> 
>>
>> Feel free to squash either of them into your next version, whatever is
>> easiest for you.
>>
>> I wrote these with Claude Code support. It compared your PHY
>> code with the vendor driver, proposed both changes and wrote the
>> commit messages, and I tested every step on the board: first the
>> fallback, which failed to lock with the dividers of the fractional
>> table entries (24x VCO), then the 8x/16x dividers, then the flicker
>> fix after narrowing it down to fractional mode with the modes above.
>>
>> Thanks!
>> Michiel
>>
>> Michiel W. Beijen (2):
>>   phy: starfive: jh7110-inno-hdmi: Fix fractional pixel clocks
>>   phy: starfive: jh7110-inno-hdmi: Compute rates missing from the table
>>
>>  drivers/phy/starfive/phy-jh7110-inno-hdmi.c | 105 +++++++++++++++++---
>>  1 file changed, 91 insertions(+), 14 deletions(-)
>>
> 
> Best regards,

Hi Michiel,

Following up on your question about bit 7: the RK3228H TRM documents
this PHY (chapter 17, "HDMI PHY"):

https://github.com/DeciHD/rockchip_docs/blob/main/rk3328_rk3228h/RK3228H_TRM.pdf

The TRM says bit 7 only matters with spread spectrum enabled, but your
results show it also matters with the fractional divider in use.




-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
