Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5FE606A334
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 16:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XPtJFuJy;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Jz6V9dj8;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hLbrXver
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=KhQotqR31OaA8KGs7mw1fuyyOxIMQe1yUKjjb5qqBSs=; b=XPtJFuJyk8RHAD3gFrHArBOA4S
	JF8d/kVZAkLb9KL3TdNMFJACbc03tA/C3SLn8UkyMxf1lKrBQd3w0TEyFfy2csin11V3AtfOhdu7h
	CjN2wK8RPJcxyt1pcGwyEk9lA6f2tgFIRPGHqBy0JmVrJUh9KZwJxe3pCkTk7upLkYnYzLrk5+8xS
	gQ0l/THxIuDrSv5q/VdcznS0z3qgcw5XF8k+JXP87YKUTT7od+LwRCxswqhbZ0AkNae6j6zck6R2v
	fwN35CaTbFu9sJ0qqapFNG9b9fXnpQV3Oo2T0LYuJDeNcqrBausCJqXmEC9zQrpFb06YGFtxiG+RD
	hqe+yqmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgt8-0000000Fw10-1d2x;
	Thu, 10 Dec 2026 16:20:58 +0000
Received: from flow-b5-smtp.messagingengine.com ([202.12.124.140])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgt5-0000000Fvzw-39oC
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 16:20:57 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 7E6271300CED
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 11:20:51 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 11:20:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796919644;
	 x=1796923244; bh=7GGdHQrW48XxHBR6y5e4vmtgqkRxvhyXueNW2tAhkyM=; b=
	Jz6V9dj8cw8h6Nt3yHUGPbTqel/ldDvoYw8Nw/Q7XjpWok436P9ZMM+2NeSbQyQw
	kdutC0JgJJnk6xZ87iO9WANJAjy/JuBMQ9hAjN9dyUGYjncXwv6RB2P7xXcLt5Q2
	YB6LkOJ3rn70VKISbzixCW8yQLAl3rZ8s28sZliQ2GWruPyniin4fyBn1mCH6CjO
	yhY0n6+rHsLZnZoHBntFQ5GPHkmJpLQBqDEzcfo8z+eeQFmNqSiCEik5GETB9n3E
	+oyA+fcapoBMX+WkHeGhZDkyxHW9Mv8J0sn0ONTE45Y1G/sPjo9oWE8K5qqcTeB0
	Q1gKawcrhYITBXvoPMGbYA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796919644; x=
	1796923244; bh=7GGdHQrW48XxHBR6y5e4vmtgqkRxvhyXueNW2tAhkyM=; b=h
	LbrXverywHGE+oDY9dUIFg41QDq2KQQ4lz6QHY41D1ndu9BFqSyec8s4NPM9BZeF
	Rf9SySUs/B89UeyvHgV6A4uXHZ7Uxfn72+CW2dvxS+3j4J9NZOD7nDbY35GNd2T6
	Ieto5N5O1eid3olJiAxWbns7S2oc0mOS73RlxPqU4MQn+UwIlZr32A1eNjIROkFG
	BG4X/4624CZuOl+ZIDiYizyBBUW8hwGcJP+6Lh/S9BjMy9pYUgC1/7mEKSrjOaMP
	3Ocm1yzJYhgxbMIWYtvPzb212XqR/K41g/ItWsXOL1erAjvFao3lMIt1fzek5eeB
	agiyvpCi7KNB6ZnW5nQMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796919644; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:lvYOai5J+okwJXCpdMtTHA7OntBluYckv9lNvMMKqLk5Oxa
	txsoXPtVFKVjZeSrT9jgOiwkwG4k5SeZ+MmPajxjpkRUnoT9hdYoGe8Bu1IbZCqE
	9vA230ZFLRF5pXQrg0fkgVZpzeu+9PXYVMHPkpFkI3vKnucDKDpBs1Q8jkIAA9Nj
	u0gnB4G6gF9ISBz+8ohHsYYXp424aCCaluSmLGFPAsCo4B2KCB+1OGQ5ddGgx0th
	c7pc+yhc8fc3EMlEeI5+/p1CIUzaQaG7Mp2RAR6ARgKNnTypcigJ1iIWfrsgTiVG
	0LMrSepdFJD6iZryT5id0wM3TmFnXpSaxHkgY4w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:U1zrj5tEKH39a2Rf5ipCGNIRXJWxzGGoqTokH/AtkXU=:g02Mv+/b6CV7DStuvKjOUzoJ4xbPG1KDfQU/GzanyS0=;
X-ME-Sender: <xms:VtEaa0UVt2Y1CDlSyVH3jrNk0OqYOABXMJanqlyh5F5U1a5G5xmO4A>
    <xme:VtEaazbgOoZMtRFSu50rKWADmS3HC2DH3_sEgEJfhskuvPSmG8T3Lwm-BYy17Slmw
    c6_xBSi9odfuFAlj5jDNqBRH7Qbmw6BUA8hSpMZtBSCib7uUqfU1AS6>
X-ME-Proxy-Cause: dmFkZTF4tBHINvwpo0byTOPLN/oixq9WwOLV7DZBuVYcO+yRJ52E/k05Wjnu0XgS5OXetD
    5pwX0jsW/b8pEkb1WTGIpsLcDB3dWQ78Xqx2Bu7K7wcnCHEFiVU1cdlRIlw8OBJzecUno9
    s94ZE9BW7yO8yrSvh6OmNCzCuXzIMbflHQriKGVQ3nsGdV/9yMzYJG7Ui4wwT1B1PcRLb8
    k1pTepbwp8ojjdOm/IzZpCkS5ydy9A/dCVkYjdmeyEJ7VQUMRzx74KsY2b1ib2aBX+FyCA
    gkDcoPDxm/sbth8fY9q0FW7byJjnaFXwF6if8husiZPTFJnqxjQf8SfCGYH+b7FLy16fB6
    /g0gkRC1wLkqbXedi06zhSQTZDwQkwkQoijK9Bdp43Sv4G5zOeaLKvyiu72TWKs68twzwf
    DNWoGHmS0f9gfWUofVv0NrRB+Dbrp0PYabDsQi4+DuCa54JU6RIkZ0AmP5dgZ4JIEFXiUa
    Hny/nPg8bg+WH5C7fWGBS6Mm5tunwrIzMHg67Sge8Zog2s28TSMhoxRSqnum21KQefWlG9
    vvyht5gIND/z7t2j2yuWDs+OTsGjONm45MTyPH4IkKlcICqQLMICuZ39dHUQj4hsBi3hKc
    ayiOIXuiAanrovxvtamhBYuK3Vvx+xMzdfR9ex6lqPKMaHGaAhsqe2N84bSg
X-ME-Proxy: <xmx:WdEaa7H5JInaNWbvXYovUjIWjyxVW3_UyNqWBoJvH5oz1AKuasHe-Q>
    <xmx:WdEaa4wdrGWhmXAK9vVf5drpxrnzxI4fZ0Qs9pmAKqYx53526cahag>
    <xmx:WdEaaymgomZu7kkXfliMbHXua3oZ9T3pvQJoeWA1ZlcfevynIpktYA>
    <xmx:WdEaa3BeJxnpwc3ycOus_rW_UbqsI4nn4TZLSI0ENhJJFQUVhBlOag>
    <xmx:XNEaa4DCXdJJGjGdk_jq1jHdjvL9wwNgCCOzgAM4eF_qGYBL1Ppz0dCD>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CA48CF8009E; Thu, 10 Dec 2026 11:20:38 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIBkgO4ag-Bw
Date: Thu, 10 Dec 2026 17:20:17 +0100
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
Message-Id: <12fa1c54-ff09-4194-8dc3-7e6171675a46@app.fastmail.com>
In-Reply-To: <20261201002008.413380-1-marek.vasut+renesas@mailbox.org>
References: <20261201002008.413380-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: Document Renesas Multi-Protocol PHY
 driver for R-Car X5H
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_082055_971006_DBA1F305 
X-CRM114-Status: GOOD (  18.85  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On Tue, Dec 1, 2026, at 01:19, Marek Vasut wrote:
> Document Renesas Multi-Protocol PHY present in R-Car X5H (R8A78000) SoC.
> This is a multiplexing PHY block with inputs from five IPs, and outputs
> to four separate IO blocks. The five inputs are two PCIe4, two USB 3.2,
> and ethernet PCS, each connected into the PHY with up to 4 times 2 lanes.
> The inputs can be multiplexed to the four IO blocks as needed.
>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

Thanks for your patch!

> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml

> +  clocks:
> +    items:
> +      - description: PHY0 module STOP clock gating
> +      - description: PHY1 module STOP clock gating
> +      - description: PHY2 module STOP clock gating
> +      - description: PHY3 module STOP clock gating
> +      - description: MPPHY common part module STOP clock gating

According to the documentation, there are two clock inputs: the bus
clock (which is always-on), and the programmable USB suspend clock.

> +
> +  clock-names:
> +    items:
> +      - const: mpphy01
> +      - const: mpphy11
> +      - const: mpphy21
> +      - const: mpphy31
> +      - const: mpphy02

These are provider-centric module names, not consumer-centric clock
names. Perhaps "bus" and "usbssp"?

> +  power-domains:
> +    items:
> +      - description: PD_MPP0 power domain
> +      - description: PD_MPP1 power domain
> +      - description: PD_MPP2 power domain
> +      - description: PD_MPP3 power domain

There are actually 5 power domains: one for the common parts, and one
for each PHY.

> +  power-domain-names:
> +    items:
> +      - const: mpp0
> +      - const: mpp1
> +      - const: mpp2
> +      - const: mpp3

"core", "mpphy0", "mpphy1", "mpphy2", "mpphy3" (or some other
abbreviation)?

> +  resets:
> +    items:
> +      - description: PHY0 phy0_phy_reset, and if Ethernet mode also 
> XPCS 0-1 reset
> +      - description: PHY1 phy1_phy_reset, and if Ethernet mode also 
> XPCS 2-3 reset
> +      - description: PHY2 phy2_phy_reset, and if Ethernet mode also 
> XPCS 4-5 reset
> +      - description: PHY3 phy3_phy_reset, and if Ethernet mode also 
> XPCS 6-7 reset

Drop the "phyN_phy_"-prefixes?

> +      - description: MPPHY common part module reset

I would put the common part first, to make life easier when a variant
with less or more PHY subparts appears.

> +  reset-names:
> +    items:
> +      - const: mpphy01
> +      - const: mpphy11
> +      - const: mpphy21
> +      - const: mpphy31
> +      - const: mpphy02

These are provider-centric module names; use the same names as
power-domain-names?

> +examples:
> +  - |
> +    #include <dt-bindings/phy/phy.h>
> +
> +    phy@c9a00000 {
> +        compatible = "renesas,r8a78000-mpphy", 
> "renesas,rcar-gen5-mpphy";
> +        reg = <0xc9a00000 0x100000>;
> +        #phy-cells = <2>;
> +
> +        clocks = <&scmi_clk 340>, <&scmi_clk 341>, <&scmi_clk 342>,
> +                 <&scmi_clk 343>, <&scmi_clk 344>;
> +        clock-names = "mpphy01", "mpphy11", "mpphy21", "mpphy31", "mpphy02";
> +        power-domains = <&scmi_devpd 17>, <&scmi_devpd 18>,
> +                        <&scmi_devpd 19>, <&scmi_devpd 20>;
> +        power-domain-names = "mpp0", "mpp1", "mpp2", "mpp3";
> +        resets = <&scmi_reset 340>, <&scmi_reset 341>, <&scmi_reset 342>,
> +                 <&scmi_reset 343>, <&scmi_reset 344>;
> +        reset-names = "mpphy01", "mpphy11", "mpphy21", "mpphy31", "mpphy02";

The SCMI clocks, power-domains, and resets do not match the hardware.
FTR, current SCMI implementations do not provide the USBSSPCLK_HSCN_PCI4
clock :-(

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
