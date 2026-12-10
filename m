Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD135606A323
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 08:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dEQXTieE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUccpEO5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bzVgn9j34Ma2iA4vlyVyBK6bVbnCmQ2pjXB852MQYtQ=; b=dEQXTieEe5T5trug2/L74rIwbB
	tKTLkfXWTStakrGEe3GRGLi9gD8Ybm6HmruSKHRoHcZj1O+sKaWvDhg+cwS3Uo6NbLOd6PzaFYxKb
	Y3E/maOrXI1m4AvvWLsYexn36nMTb1XmOgJT3MQzlxyIpkikwfpMdyNulRqQm5T2trPS8gtWIMKS1
	HVdss6lKSU/5UxoygXCvo/3V5rHHRi+F4D/F0MJzAiG0Ibqz7IKLNKkNIqY9gGjQ4S26Qch00t9v3
	oZBClXsHlFl0TT46a3sYdtLmJPQvHObvx4TzZz7qVUi71OKiQK2pMS7RyuhjM6YM/Q4Y/rBKOFvz7
	bN/L7FYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZMD-0000000E7Wf-2HXj;
	Thu, 10 Dec 2026 08:18:29 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZMB-0000000E7VX-1FD4;
	Thu, 10 Dec 2026 08:18:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 60972621E4;
	Thu, 10 Dec 2026 08:18:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EAFE1F00A04;
	Thu, 10 Dec 2026 08:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890706;
	bh=TCgigwUaENSB4EF3IfxvEdXjuDAHuyf3G9frmqj586E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SUccpEO5wQhWq8hkiK3IvadoQ+nj0nLOwCZbqABSVrYicn29fqUqWZQbYcNPacP/f
	 APIbQqnxm3mpJT3f9jXE3b7QC8u75oPEH/Gwf6OkGBFlu1cgGYQjFF/CYUV8g3nhJB
	 tsRZcwxI0GcZV30mfJEppPSlRdtxBvzxpB26r70Z+oeu9upReKTU51qxuggZ1JD7eu
	 JBoFNtWl1H73pGBZqYvFXbHCfkeObtbB39aTSkZpu1aoAjmZ7RnR3MuqehL8FIJImc
	 HNCu6EE6BFiAZkAqIVOAyx4ED6sk7enw6k+JQhFfE9FLxkhL+4DzXjvsXndTBFDeUn
	 SyX7YX47/4X1w==
Date: Thu, 10 Dec 2026 09:18:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
	Alastair D'Silva <alastair@d-silva.org>, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0
 PHY
Message-ID: <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:40:23AM -0300, Vinicius Pedrosa wrote:
> The Allwinner A733 USB 2.0 PHY uses the same configuration as the D1,
> so add its compatible with the D1 fallback. The A733-specific
> compatible lets the driver clear SIDDQ before releasing the PHY reset,
> without changing the PHY configuration.
> 
> The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
> block. With the OTG bus gate off they read as zero and writes are
> dropped. Add that gate as a third, "bus" clock, required on the A733.
> The other SoCs keep their two clocks.

So are they compatible or not? Does the device work correctly, when
bound by d1 fallback compatible?


Best regards,
Krzysztof


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
