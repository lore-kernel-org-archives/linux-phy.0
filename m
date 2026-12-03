Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE75606A32C
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 18:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QYG/avsP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtojCA7V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8haDDsBtKiaCnVB5xQ1hxiYb/PXxSbDL7GyrClY0Jc0=; b=QYG/avsPtai4WyRotMLS9A3cEv
	hq9UKvlQkw89Dirh4T9OmDRLpMnDt9dAScry84cfo9b2PRfyb7qtg6preMQ0yixUFt3xcX232WrUB
	a+t/dBJECJ1Cd5k3zbTAAErItClicxqmoeu9+37F3/dzgdNWpQbcxh/JuV3xTbDSmro5nfEySYl0W
	WcUAlGergSNjypmvtuIAuBqdNz1Vzo3gB9O5Grxsie7xqDi1w23VeBmBzPiHVfmd12kj6+2Cvkxlc
	477bZbPV7k7mH1aiZRxTt+QIaQX8c45KzhH4UfVu/s400PSUMqzql+eaO763cLVhOc8YrPXMC9b0P
	XpRrGRRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBnm-0000000FcCl-1c5w;
	Thu, 03 Dec 2026 18:45:06 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBnk-0000000FcCO-30S8
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 18:45:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DBBF361225;
	Thu,  3 Dec 2026 18:45:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6351F00893;
	Thu,  3 Dec 2026 18:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323502;
	bh=GfNWFKpDgyC7bopPfY/igrg1o9QqrwM9yDEHWW4/+LE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DtojCA7VkH8BYKPHrwObVODOJwbTf0tmlK7iMqSrCYUB+DDaYfEpH+kX/9KHndF0B
	 2OXESqBNFic29CUqx2JnL5pJe3qOZFe75eUQeMSXLrW+g2gOiDzEXAXdwYoeYuAWdA
	 HiSCgGuUITOCHnulRFnQU92zZgeCaC2LaYR+ttNFBGb+mqy81vLx8MzJIPVoMFTtzx
	 4Q9P1FpSEpM1ltGc6elxG/pfKcuB8hfVwgdunVfMacYfFMdx1h7Q15OZGZWKFKp50h
	 AY0wU4NeBV0LU+j8cV4nfdMHB4oX88CJNruUeUulIsfiFobyphWlvlbyiBTG6afdhN
	 vXj39STuJGg8Q==
Date: Thu, 3 Dec 2026 12:44:59 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: John Crispin <john@phrozen.org>, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Vinod Koul <vkoul@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v5 2/3] dt-bindings: phy: airoha: Document support for
 AN7583 Gen2 PCIe PHY
Message-ID: <179632349936.156226.15365164783862200370.robh@kernel.org>
References: <20261124222452.219832-1-ansuelsmth@gmail.com>
 <20261124222452.219832-3-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261124222452.219832-3-ansuelsmth@gmail.com>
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


On Tue, 24 Nov 2026 23:24:32 +0100, Christian Marangi wrote:
> Document support for AN7583 Gen2 PCIe PHY used to make the Gen2 PCIe port
> work. Add the required register to configure the PCIe PHY and provide an
> example for it.
> 
> Similar to the USB 3.0 PHY, a dedicated phys property is required to
> configure the serdes for PCIe or Ethernet usage.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  .../phy/airoha,an7583-pcie-gen2-phy.yaml      | 63 +++++++++++++++++++
>  1 file changed, 63 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/airoha,an7583-pcie-gen2-phy.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
