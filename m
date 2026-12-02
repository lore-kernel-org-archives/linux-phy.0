Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16EF606A330
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 14:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FnG3A5yG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bs++NRxw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FBHNnNfq4qzyHNWSG9AdPW3cLaAw8d+jZ8v55hvJoW0=; b=FnG3A5yGXHUx2Db/WEW72M5d2T
	e9hmH0W6dCPzhyUtdQrzLhzLjN2HmFOqlFOWYiAGaQXJI9KhLBVR9jndzsvuLdy3vWuBHVTFtepB3
	hGk/2SxCtoDruxq4/HG1SQHht5vI1XirtWm2Bge5S7rzkdOGW0iWpoIljykggYKM0o6YzI7rxkBBF
	ROfX8L0e/v9Ok28F/293e/ul3tuu7Yx9ldICap0PA1Fvk65aV3toA7BRU506PF0ZERjb6lwVcF075
	ZkKOLl+Lz/wON2i+nhMyJb7GMyMxseWS7K11rlbhEuAsS717C2HFlCmaf+/j9FBM0+ZfOlVklxELA
	DxMy+CVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlAQ-0000000BiiN-0LCj;
	Wed, 02 Dec 2026 14:18:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlAO-0000000Bigy-0OVX;
	Wed, 02 Dec 2026 14:18:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F05943BD0;
	Wed,  2 Dec 2026 14:18:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2451F00897;
	Wed,  2 Dec 2026 14:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221118;
	bh=A1iJvnHwMx1nN6jJmPjOM6T44zy0rrdonBbTaYOHCVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bs++NRxwehZEVZ3/AncFY1kVqrWVj40k9VcQdFilgwyBqHtPgZINOvtX5oYnHfmnI
	 ohczwWhYI5cUU3qyP5MCOnOb2eCbembezcj45/YBPYVMcvD5wYWwgXe1DcQQ6cKYB/
	 id4I7EXOgIrt6XSGetjE4x4TKJ0zXbOy67Vxrl4g9/+Zn8ahss4bAJIr+AzJ6Y4jRv
	 0uXsX5LU+KVp+uZId7gUIMOZg9Mvnl5t3+DFuhlmt0K3iMICagVYTLqM53BHbSo+8v
	 J17mLMpSU+vm2UL1/T3m3sngOtEidOY3G9nBj4hiRsigzLyDZHW9nPkAIvDdleNd3P
	 c9N0TXixzQaxw==
Date: Wed, 2 Dec 2026 15:18:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gary Yang <gary.yang@cixtech.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Fugang Duan <fugang.duan@cixtech.com>, 
	Luo Liu <Luo.Liu@cixtech.com>, cix-kernel-upstream@cixtech.com, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Message-ID: <20261202-vehement-mellow-caribou-0df12b@quoll>
References: <20261202112955.4189591-1-gary.yang@cixtech.com>
 <20261202112955.4189591-2-gary.yang@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202112955.4189591-2-gary.yang@cixtech.com>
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

On Wed, Dec 02, 2026 at 07:29:54PM +0800, Gary Yang wrote:
> +  resets:
> +    items:
> +      - description: PHY core reset
> +      - description: PHY APB preset
> +
> +  reset-names:
> +    items:
> +      - const: core
> +      - const: apb
> +
> +  orientation-switch:
> +    description:
> +      The PHY handles Type-C plug orientation switching.
> +    type: boolean

Drop type, already defined by usb-switch

> +
> +  mode-switch:
> +    description:
> +      The PHY handles multiplexing of the USB and DisplayPort lanes.
> +    type: boolean

Same here

> +
> +  cix,usbphy-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: phandle to the S5 system controller
> +          - description: PHY instance index within the system controller
> +    description:
> +      Phandle to the system controller used for Type-C plug orientation
> +      control, followed by the PHY instance index.

usbphy-syscon feels like handle to itself. This is USB phy, no?

> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports

Best regards,
Krzysztof


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
