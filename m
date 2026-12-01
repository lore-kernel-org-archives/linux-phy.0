Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A404606A322
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 20:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2XViutX9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAgVBbBc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NC1799IxuOzfA8Qe3uwhjiHI4DBDm9/mSyDpVq67VKI=; b=2XViutX9p0IziYxXvh8ztoSTGh
	b/kZ36Is2Gke7iqEcWp5YLw4jOTVkbTL2rlywoEIovXKhnLG6qxWnk9FVFZoGwFqgcRlkghYHnbOW
	eQqlxkRAAnPmaJm7tfOpRaIuFLRdk7stX/LKJ+VT7dkIRcrj54FXWAqa2ACnv5IvtGvrlV44vER5e
	HPOMHJyyuIHNWOesJgeyXy32E2dZvyTtPg6R5BrxmaduCNdqu6JIy2tLh+f61iHV0FFIzQm3dBWao
	J5zm+cBV8ftxUpP6L53wW9+poALqBMJ7o4tnI+6p4c3bce+LN8k1qnIeuZ2JckJLhTzGWAMeGuS4b
	HoEN1aew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU5J-00000009IJs-0RHL;
	Tue, 01 Dec 2026 20:04:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU5I-00000009IJa-0a0U
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 20:04:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 934CE4112C;
	Tue,  1 Dec 2026 20:04:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4A41F00897;
	Tue,  1 Dec 2026 20:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796155455;
	bh=KAnI7Nf+JxA+r73WHZkJxD893ZzWyKjpBfFOh3Osan0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dAgVBbBcbbC0KA2nQFq1KyvTriiQ7lD9vJ4T1Rp4rMdRp4tOPIjsK3/7AmVBhSUJp
	 Xmv+3lSvRp77jZvFUDst/wgu+/XRXRfyJB5Cfzbva2tMVurPFKjqMfzS0SBPlz1y0z
	 YlGbIAMJX20s3XnTolz88APzgg3DnIos8C1FjGHC4w/iD85NAn2LVu//xt5ZU5LqhX
	 livGEXnXdK2XEdFRvNsRiK0ye9S7FkPWBD/73nYpomiXYKAvusq3dBE9Bs5Imyn6LI
	 /T1dRkWKDxWp5cVpCeW7ECw4XcZD5c6gDx12C9kgl0kto0VIn64CT0FwjPV/nHSLSn
	 kTjrncOl9dCPA==
Date: Tue, 1 Dec 2026 14:04:12 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, linux-doc@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>, devicetree@vger.kernel.org,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
	Alex Shi <alexs@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-phy@lists.infradead.org,
	Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: [PATCH] dt-bindings: phy: Delete old 'phy-bindings.txt' bindings
 file
Message-ID: <179615545211.3044529.852801467793834835.robh@kernel.org>
References: <20261119092429.2414671-1-ioana.ciornei@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261119092429.2414671-1-ioana.ciornei@nxp.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 19 Nov 2026 11:24:29 +0200, Ioana Ciornei wrote:
> The generic PHY provider and consumer properties ('#phy-cells',
> 'phy-supply', 'phys' and 'phy-names') are already described by the
> phy-provider.yaml and phy-consumer.yaml schemas in the dt-schema
> repository, which are applied to all nodes. The old free-form
> Documentation/devicetree/bindings/phy/phy-bindings.txt file therefore
> only duplicates them.
> 
> Delete the file and remove or update the dangling references to it in
> the remaining binding documents and in the PHY driver-api documentation.
> 
> Signed-off-by: Ioana Ciornei <ioana.ciornei@nxp.com>
> ---
>  .../phy/nvidia,tegra124-xusb-padctl.yaml      |  2 +-
>  .../phy/nvidia,tegra186-xusb-padctl.yaml      |  2 +-
>  .../phy/nvidia,tegra194-xusb-padctl.yaml      |  2 +-
>  .../phy/nvidia,tegra210-xusb-padctl.yaml      |  2 +-
>  .../devicetree/bindings/phy/phy-bindings.txt  | 72 -------------------
>  .../devicetree/bindings/phy/phy-miphy28lp.txt |  2 +-
>  .../bindings/phy/renesas,usb3-phy.yaml        |  1 -
>  .../bindings/phy/rockchip,inno-usb2phy.yaml   |  2 -
>  .../pinctrl/nvidia,tegra124-xusb-padctl.txt   |  3 +-
>  .../bindings/usb/nvidia,tegra-xudc.yaml       |  1 -
>  .../bindings/usb/ti,keystone-dwc3.yaml        |  1 -
>  Documentation/driver-api/phy/phy.rst          |  4 +-
>  .../translations/zh_CN/driver-api/phy/phy.rst |  4 +-
>  13 files changed, 12 insertions(+), 86 deletions(-)
>  delete mode 100644 Documentation/devicetree/bindings/phy/phy-bindings.txt
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
