Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9564606A325
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 15:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XhFtC4dA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=VSV4Vor9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pV3oDe8Lf+jTZm1RPSCDFmLR0GOBJo41/iZ6HLAQwp4=; b=XhFtC4dAwzxCMdmaPbNR24ImGn
	URPboXZgPR6joztuXtf1xhWIATYFkvKeEyENxUbefKCj0ReLsfXoVPrdfnlgLvavRy6pcLaEjPFP5
	VckP0xuYO7T2Tq/Lf2H3pfPZmq7NsBqujg0Nem3a14RWc796l7Dfp4sldfHUHoekvZdBCCpXGmetF
	YA/XwfH83QNi8AH8SipNj3ogVqMOpJxrox5GUKcRqqaqLVfxFg5FIfh5AyXcu8kRY5j8V7ICtp4H0
	Nppq3exrRIGsAzbtG2ykv7Kq3F3EhXxM4CzB8Ce67MKrnFwkM8Q/CrRXvXC7GweFl/jCk8r2YpbYy
	Rb0Y81cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfwq-0000000Fhmu-3cdj;
	Thu, 10 Dec 2026 15:20:45 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfwn-0000000Fhm8-47ME;
	Thu, 10 Dec 2026 15:20:43 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1A303205B8A;
	Thu, 10 Dec 2026 16:20:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796916035;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RpoZSkL1zP4BaRuNcGMPSdsbwBS/m6GHYbWig/2+Tdg=;
	b=VSV4Vor9lyNskyOVqC4anebtQeZPehhvxUhzy91VdKs46W3b/pSQLTFtCxoyfzViGOmSgw
	6dEB2UEVSKKDm8MAVCBnRPhr9bJP2SRoDATBxVLzEXsqm+7HBiY25HRD1YKZi0Y/8WZWSG
	nCVJP5ilqvZ9EPnw6qsbTb6lhbWShJbSp0eNj1Xj9b7QKLiEIbuPhJWRuj1w1hOnTVHxtq
	QkvUxIsea1bfxXYXIU8kSSh0Y6evDoE2m4PdFpig6NEu2e/xxpOisa9w8jbstvn2WoMGp4
	ztQWL3+G4mReVPxhbuo38zJ7AxOts2bBhjY2gUXhqA9Q7x76zyJvWWYr6LWBRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796916035;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RpoZSkL1zP4BaRuNcGMPSdsbwBS/m6GHYbWig/2+Tdg=;
	b=GObv+dEPnV/6/jxrhEx8LrxCcJdXmr0tk7YXI+4pugfCgnp+ug2njQ/7FOLxIC4KeANGeU
	Bq6NUlLg0lTdvNpgLZDmSOArTUX/S23muhuiAReeTu2m9KqKu9wqDBpaWvExA4Shf/2Ncx
	ZyOdSH3TycBw3+8vt4GXMEmwjlBGCofwqvcDSxnEyDsHJIEeCVumQpQW6H6O0y6jXtyVTn
	B2amba7PHMHxkL8eKOZcqFsMIPn1IOTlAjO7G9fvMCqmQlcoEGP2iwWsAAmQbhLNXEg9fQ
	YzWPs9gv9iWEgCt/0too/B1IznZ3zavX4mKPJpltQ46jDBTjZQKxaow93lch/A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796916035; a=rsa-sha256;
	cv=none;
	b=XV+v6FBmDKKIeIvfxP9FDXX0lhCv+rOz/tIRX/HuwtbMs3h5TSrYbEqMTJPrJwfktlMiJr
	sqRbtodW+5Um/sEEKIiLom5MSk9MYPwv1Jbdq1c73lKFiRDwqE03SD9EObL+bzka134aUE
	VzwgOWYUSNpy47BLX7ZPDA1fp/PACTob4OiT4pheyx3jMzWnj5uUtN4wnlZ3p98QLKs0A5
	BOrUSeryoPwRNasBnmkPd4NMI3EwRIRS6wyHOp/AV1J27PGxfyTe4umRa7Gw8goowLRIqN
	JOTj9bU+ewq+ruAo0tNsoWsC3FnRCwOwsutIsNYlgxMT2GviP88z4rPRFJ6LJQ==
Message-ID: <a18488183e9999a060568a07a8e87ba178319716.camel@pengutronix.de>
Subject: Re: [PATCH v3 05/21] phy: cadence-torrent: rename symbols to
 prepare for rewrite
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Benjamin Robin <benjamin.robin@bootlin.com>, Nishanth Menon <nm@ti.com>,
  Vignesh Raghavendra	 <vigneshr@ti.com>, Tero Kristo <kristo@kernel.org>,
 Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski	 <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siddharth Vadapalli	
 <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, Andrzej Hajda	
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman	 <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli	
 <luca.ceresoli@bootlin.com>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Vinod Koul	 <vkoul@kernel.org>, Manivannan
 Sadhasivam <mani@kernel.org>, Swapnil Jakhade	 <sjakhade@cadence.com>,
 Milind Parab <mparab@cadence.com>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, Thomas
 Richard <thomas.richard@bootlin.com>, Gregory CLEMENT
 <gregory.clement@bootlin.com>,  =?ISO-8859-1?Q?Th=E9o?= Lebrun	
 <theo.lebrun@bootlin.com>, Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-phy@lists.infradead.org
Date: Thu, 10 Dec 2026 16:20:34 +0100
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
	 <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072042_166766_F0E1B517 
X-CRM114-Status: GOOD (  13.05  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Do, 2026-12-10 at 15:57 +0100, Benjamin Robin wrote:
> Prepare for the Torrent PHY driver rewrite by shortening and
> standardizing names and grouping related helpers. In particular, shorten
> the `cdns_torrent_` prefix to `tp_` (for "Torrent PHY"), rename the
> PHY state pointer from `cdns_phy` to `tp_data`, and rename the per-link
> instance pointer from `inst` to `link`.
> 
> Move clock-provider, reset, power management, port configuration and
> DisplayPort helpers into functional groups to make subsequent changes
> easier to follow.
> 
> No functional change intended.
> 
> Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> ---
>  drivers/phy/cadence/phy-cadence-torrent.c | 1131 ++++++++++++++---------------
>  1 file changed, 565 insertions(+), 566 deletions(-)
> 
> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
> index 42d60102c0f8..6f4a3579b056 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c
[...]
> @@ -344,17 +372,17 @@ enum cdns_torrent_ssc_mode {
>  			CDNS_TORRENT_KEY(CLK_ANY, CLK_ANY, \
>  					 (link0), (link1), ANY_SSC)
>  
> -struct cdns_torrent_inst {
> +struct tp_link {
>  	struct phy *phy;
> -	u32 mlane;
> +	struct reset_control *lnk_rst;
>  	enum cdns_torrent_phy_type phy_type;
> +	u32 mlane;
>  	u32 num_lanes;
> -	struct reset_control *lnk_rst;
>  	enum cdns_torrent_ssc_mode ssc_mode;
>  };
>  

What is this reordering for? The commit message doesn't say.

regards
Philipp

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
