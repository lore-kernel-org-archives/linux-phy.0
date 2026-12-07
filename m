Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECE5606A32D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 19:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bACFvnVt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsI7cHuD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oXptEhgLKl6ub83X5kt9M8Tw3F+rfxG7QShMF9OwNUw=; b=bACFvnVt0Ks7hIvWFtCsZHv+l/
	QKrCujLMh5fJlLEA6aIn04ERdKr55w9Rr4Evt2sD0gsuHCuxrAkcPg0aTfhKKocAiKq8jwcPAeOhM
	hHnhjqKc8ECNTRcmviFkgWEzyxtl/5AdTAfc9QV5DNkyfEMArtpuGwwmr2uEfRP3dA5tWrf0V+5t3
	y0gB7CS6nNDkRxi2Wxy2fYUJxw/jlUSPNz8FogT42MfTSl3OFQVeolhZfTzxCzWOQDJaYNUAdcUrc
	DDQJaEQY7y2C+4rX8vEKwu/eDJWvRLeoYqZVGBSP/gUp/AIYWHD9DWPLJh9QRW5019ov5liNixyis
	y5qz76tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaec3-000000076Tw-1u7l;
	Mon, 07 Dec 2026 19:43:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaec1-000000076TL-2TRq
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 19:43:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B2F4A62232;
	Mon,  7 Dec 2026 19:43:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9EE1F00A06;
	Mon,  7 Dec 2026 19:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672580;
	bh=HlxlLfG3U5+yTiXI88LTzy8cnai+vqPp8Km19n633XY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WsI7cHuDTaoAO0SdUqMUy4WqTW1JmQLh0VYsGgs9RJNZ/ORwoM5CZV43TKKAmRz85
	 9lggMcRN1HgG8R39llay1OzdEPY50F/Y7rMkgXKZAjBoKp8kDFw9WqzoeNYC/xaV+q
	 xgHgKWCEwqmE/W3uuCZKqmB7gqfQIypGKDIZGEWoa27FEkVXBM20yyoV/jAF3FlOUS
	 fjlfk2OS5XUpHstPUu0Gihe8P+LYIjz9Ad3kXuRtwv8XqU2pTyAQ2kglmPNCUJqwb5
	 QRQaQ+oPZ4vV9SEtZwFZpWnrqE98MRCZHEtqKuYWKTIpy0TmxgxRAAH5he8MAtn9eP
	 Utu2YoxUJjXWA==
Date: Mon, 7 Dec 2026 13:42:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, Manivannan Sadhasivam <mani@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: document
 the QMP UFS PHY for Seca
Message-ID: <179667257837.2950290.15516134262824834079.robh@kernel.org>
References: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>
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


On Fri, 27 Nov 2026 12:44:25 +0100, Bartosz Golaszewski wrote:
> Document the QMP UFS PHY for Seca SoC. This is the same IP as Nord.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
