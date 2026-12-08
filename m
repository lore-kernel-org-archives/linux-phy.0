Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2643A606A334
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 17:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xG+wNwr8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NACuOBLh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pDL8U8CQKxBvxbBoXRY4eRKRtpz02EOGVP8xIsw04LA=; b=xG+wNwr8kQIeyPnqA/3fxRxdEC
	PLUu2c0nrK9L8ZjYAxg2QtioDrz5twD80FMyouNt5FHU+F0eOEkvheY8OrtuszQSJ+vyVpWkeFefC
	SEg5lK6e61FZ2nsKrMbN1BNeBTihJOYXa/pkzrUD/L3BxiTq5zzR8uNErC3M5lNXt3qRpP+9/esam
	P6mkc2cC4Zwb/TKdRYN1h3QoWfTnhiT2BirEBmOQpevT8AwRr6alJNVsIHy+lo5EjPVTTYeiGEeWS
	bTMBEDYEa5z3FvAs/Dh7gLlBKgqortb8IX5Gf4KPK7AKJca8+8fp5WzacBp1Fb/eZcmLL6KQozU2b
	sCHcrE9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaypL-00000009ngm-3lrk;
	Tue, 08 Dec 2026 17:18:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaypI-00000009ngO-1O6c;
	Tue, 08 Dec 2026 17:18:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2E7D4040F;
	Tue,  8 Dec 2026 17:18:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE8E1F0092B;
	Tue,  8 Dec 2026 17:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750283;
	bh=FpYh0j59UrDH97kQUV+GGb6Zi6cYNit3XTVnRuMCKfc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NACuOBLh16KE6Yu8Pj6Z4rOWDzJasxr1vSFIPfusdCeSpOJsYSXWPI/LwEW5FcQiq
	 RoB3XAWUpn7c3951BfY79uVevqm3OKDUOIuraKj06sKgHeTv6O55zmXmArToXBZNfQ
	 oFwvTW9aK4s4TzPu8SyYQTNGvF4fXtkLgGp//kJrmsdNYr5RdovLSraENpdLB/y/K8
	 /Fpuou6HLsxN3DyH0g+MXwtszviVOHgg34zhKPFIEM+h0rJaD4x3VPcrG9kn912SfB
	 eVOJWUWmR/78HSCAGFaWc0Oa1Lzm0xWt3uA+0k0kuESp0tR4i0BRoZ4XDDa3/1Oe5T
	 qFyALkaqyoCCg==
Date: Tue, 8 Dec 2026 11:18:01 -0600
From: Rob Herring <robh@kernel.org>
To: Benjamin Robin <benjamin.robin@bootlin.com>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Swapnil Jakhade <sjakhade@cadence.com>,
	Yuti Amonkar <yamonkar@cadence.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>,
	Abhash Kumar Jha <a-kumar2@ti.com>,
	Thomas Richard <thomas.richard@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linux-phy@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 03/22] dt-bindings: phy: cadence-torrent: make
 cdns,num-lanes optional again
Message-ID: <20261208171801.GA972052-robh@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 04:08:48PM +0100, Benjamin Robin wrote:
> Make the cdns,num-lanes property optional again by defaulting to 4 lanes
> when it is absent from the PHY node, restoring the behavior before it
> was made mandatory in a previous commit.

Why?

> 
> Fixes: 074e99153594 ("dt-bindings: phy: cadence-torrent: Update Torrent PHY bindings for generic use")
> Cc: stable@vger.kernel.org
> Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> ---
>  Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> index 9af39b33646a..827f76e5edba 100644
> --- a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> +++ b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> @@ -129,7 +129,6 @@ patternProperties:
>        - resets
>        - "#phy-cells"
>        - cdns,phy-type
> -      - cdns,num-lanes
>  
>      additionalProperties: false
>  
> 
> -- 
> 2.56.1
> 

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
