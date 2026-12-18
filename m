Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB9E606A332
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 14:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VeHdMCj6;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=jQzLNXF4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mw9wgfGm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=H5jwk+OzKuZBWyDg9nQ4JOZD69VVsZXFk+Ty3SxUye8=; b=VeHdMCj6zqN+FJ7oUrCbmL7cEt
	f/iFx+HOqIcXrHyQ6Bc/STnoCDIqJilT6g+cBFnRBkBo/qoJFul2gHFw0LnD9Cbd11MHM7qSpdkRC
	Fe7uKvtT4IfILr9TYlgVHVuyCF+j1teNysrS6Jf2SUgD6W6exy/f5LKGgEqGXX0auRC9iB2OLVTFz
	TnPjXO9Q1sFam2qzBsoVQauQGMRZxxPH3NQS5y3wW8Xpu4DTBmsG8X/zEIbWXR4exLgCxZkjS8V6b
	3M4nOUk0AHz/4II2+aa8LuKIoqmyNmI9lErIFhzt8MwhfVZhhEHj6yfAH0pgvxNyUQweyT1y8AwST
	4VCAyvbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYXA-00000002hkv-00Nx;
	Fri, 18 Dec 2026 14:02:08 +0000
Received: from flow-a1-smtp.messagingengine.com ([103.168.172.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYX5-00000002hjC-0p2H
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 14:02:06 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 82485138045A
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 09:02:01 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 09:02:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797602516;
	 x=1797606116; bh=otsc18MzDMQOXiGb0RRh5+DcFEV4X/2j2oYqxpZrrUg=; b=
	jQzLNXF4PRgjzHosvN9h3XdE//8NrBvIDCTMOOSKCIP5YBJ0+EcrxPqqMRKB6KKP
	TUH6TCFVgGbET9sU7Kzxh9coN0gBrz3IbiweFYyaDecVZ6oR3fn0JLkK1PXzwYQP
	o+fPEtQOP/FCq2SpKeI2uPK505GENATd7Nf0wAeQfL5oNQXePynYpLToP3D3asBJ
	fPe6XjvGQaZs2MToNJyG/ktUhVkg58phlV+af6USbPgsQcu8cQnmAmF/YNdcWJwW
	GTgU//Lwl+ocx2PRd6koJhv+XCgIqjGwIDY/EGEImwuigyqeSXH5DjwoD1TuKc9i
	p7HDLpNZ0D6GhiMm01lg9w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797602516; x=
	1797606116; bh=otsc18MzDMQOXiGb0RRh5+DcFEV4X/2j2oYqxpZrrUg=; b=m
	w9wgfGmtdrOHB75A8UrY/oUkx49x+qgNpK0BRkyGXyY6Z8mUs6xlFUW0OGt25BTq
	aRBR9MTQQZS72VGREY9SqCRAfLFgw1Pta26eEOmFx+gZaWhcobkQQXMyDd0bHFa6
	rhzbgBEZ3IWRSKIIztHrfztdZfWcmpSFxT937FsyonkUUnmwqFdbq4JfXMt/91N4
	VyzapMb1mfzPKaY+UjXZP3k02dI7IRerJyu6HUyS1oVCguwjp14LeLQUdpOc9afF
	6hT/h50qqDSVwjuoln0JCobLzRrOT+8GH1vpEYM49O0wrhZdje5Bx35S+62ribAK
	ZWepReB1z7lwPtZw4FBkw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797602516; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:n886uzaXi/muCuPZM+tLo2lYRoBFybbZ4QjFnmQ22yZ+05P
	Kk6SgV2tRfJbbCHL7zSisAEfBJtnFM9EniZU4Y0FiKnkpLO7fyLS/3S3x8t3rig1
	KZNfqFV7o5o4l3WKmVKh0NR3ZeSFg1tCBGyiMVbi32iurTn69B9xHXb+szRwgNY8
	8it56AB/XZByH05K0jUtEKWzzXEf4eGZOPy5vD1kJGK4iAvR6+9RLezbM1NOCkAC
	fVB8mb+hi05pdqJQNZP/OLprGIvu/ULyR7Pn/ic4sWeRKikpK6S60M83xJg40dv1
	zooUqgetapvsbdRhzfPdq9EYAMIeozTSKmM7cSA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iPD6ZSek1GDK7D+Lm+7p5e/z+wSfzBz8e4O0pDEVgX4=:V06k8kCrceWeW0w7EO87I+sPh+lXNPR1h9m1eZc8M5E=;
X-ME-Sender: <xms:zjwla964AKYZXgdqM7qLHio5DiV95tUMNma4CNQZSDhvbbIQRs8XsA>
    <xme:zjwla1v-nCBzCqIznkM1uhzfDsOiRAsV5VwVNJoq0I8Jvadyc1XCGDIbYpStpBlkS
    ZWjD7dtIuBNIk3a0eAzW3AszkA0qhBm_gbQHL4syLl1LHFL3ZdL>
X-ME-Proxy-Cause: dmFkZTEmWucOoLXmn7LkGrMbLF/6cDCmoMWP6MarH+ktT87rH7zS/uJgjwnyys9TawbsX0
    lnL3g/zoEEfBpOHwO02pDQtgou1XlCjD2oXBLfdPycrLWSDk6Kh1ATSHqd4hPZ6fmfHrhQ
    9tiunZ9HAoXQ4rHgFoaQga69HSuiCfLNVGjTVQFH26vs43e05gNuJh6ECDdCY/6d6tYQVI
    vsk8nsBiWFeT2qjar4l+T4fJlrIyZFdkzo7mcw5jSqgy60HeTo+xjhek5HBHUhDjyMeXev
    pOouQ6ktvJRYqE0S1T4PQGf3xNntBvcSaG9cWFfGnBEyiylD4LnOb2c1xwW8eI2asdsphG
    kzhUCbay2cMlKfNtBWfwQjItyXhSHDPzP7CjMwWEuoiEOnoKBAOLSG/o6fRaJXVQE6iM6+
    rLNYACHAPqOKVKRiPQHG+bzD/FSA+iHgJz415LeWK8Lb/tQ+sQtTMqCUWs9CeZzxgRNcR2
    KQfcXPQ4hyz6Rno2bFIEj8/4Zx++Al6lTrC9cCOEsLT/aDYi7I8QdsqV2k4uy9mdOEO9xc
    KM3tNoxh1mBOcrQKGFYabRENyCO1VdHoIa4DZkf6x53RZyGsRzZQQXJpj5EYuoYKxebFff
    hTy3qUKTUaUXDQvDCOZU5G7qj1Xc24nrwr2XxVhD7XFmSjDDroV0GTG5EITg
X-ME-Proxy: <xmx:0Twla_p70rtfK8dlkAGGIKLdozVieNNyThXW1Ik6Nj7VYxtUE1Fq9w>
    <xmx:0Twla6Es5kXcH9Vzbi61--9Qq2a60ShXEaIk9DmBP-0t0fl0HittlA>
    <xmx:0TwlaxrqQyZXWceq2YLIHn0kIA2IFl7BSbFb9axaW0UWihbFI6wq5w>
    <xmx:0Twlaw1gbsG2hsJdIHShaQYgNZRKpT4jCAW5YUc1ee1Op1iLbmSBOw>
    <xmx:1DwlaxFSJVbsDxETmhypZmL8y_1TgNFa7v-vJKBXUSVNksbtI0nRE7IL>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 66616F8009C; Fri, 18 Dec 2026 09:01:50 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AFdIBjG3OH4F
Date: Fri, 18 Dec 2026 15:01:30 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>
Cc: "Arnd Bergmann" <arnd@arndb.de>, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Conor Dooley" <conor+dt@kernel.org>, "Hai Pham" <hai.pham.ud@renesas.com>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Magnus Damm" <magnus.damm@gmail.com>,
 "Manivannan Sadhasivam" <mani@kernel.org>,
 "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Phong Hoang" <phong.hoang.wz@renesas.com>, "Rob Herring" <robh@kernel.org>,
 "Tam Nguyen" <tam.nguyen.xa@renesas.com>,
 "Thanh Quan" <thanh.quan.xn@renesas.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Vinh Nguyen" <vinh.nguyen.xz@renesas.com>, "Vinod Koul" <vkoul@kernel.org>,
 "Yoshihiro Shimoda" <yoshihiro.shimoda.uh@renesas.com>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-phy@lists.infradead.org
Message-Id: <a45c6f8b-ca23-468b-9053-9c6a9ae8138c@app.fastmail.com>
In-Reply-To: <20261215184723.332083-2-marek.vasut+renesas@mailbox.org>
References: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
 <20261215184723.332083-2-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH v4 1/3] dt-bindings: phy: Document Renesas Multi-Protocol PHY
 driver for R-Car X5H
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060204_475813_5375F59D 
X-CRM114-Status: GOOD (  15.50  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On Tue, Dec 15, 2026, at 19:46, Marek Vasut wrote:
> Document Renesas Multi-Protocol PHY present in R-Car X5H (R8A78000) SoC.
> This is a multiplexing PHY block with inputs from five IPs, and outputs
> to four separate IO blocks. The five inputs are two PCIe4, two USB 3.2,
> and ethernet PCS, each connected into the PHY with up to 4 times 2 lanes.

Ethernet

> The inputs can be multiplexed to the four IO blocks as needed.
>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml

> +  renesas,phy-type:
> +    description: PHY multiplexing configuration for each PHY within 
> the MP-PHY.
> +    $ref: /schemas/types.yaml#/definitions/uint32-matrix
> +    minItems: 4
> +    maxItems: 4
> +    items:
> +      items:
> +        - description: PHY mode (PCIe, USB, Ethernet)

s/USB/USB3/, ... from <dt-bindings/phy/phy.h>.

> +          enum: [2, 4, 7]
> +        - description: PHY mode index (PCIe 0 or 1, USB 0 or 1, Ethernet 0..3)

s/USB/USB3/

> +          minimum: 0
> +          maximum: 3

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
