Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A067060A5BE9
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FQsBKZ4h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdyKf3mR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f65AhzgrvuAaFelW7w0sDeJF/6uVeFfVUcliOwxdkxU=; b=FQsBKZ4hUoX4Pi+Em/RTI3T6Ze
	/DcwB0F3Y1UrXNx9f9qKCd0jGkb9hoAl7lA2ullHm+h7/mnO493OosfVxVwSzhqNDRdPIV6nzgXRR
	XOO9G5x1YMx4A8gkWuiuKFKUi9qQKL1mJc8Uyh1HTnJr8t3+pFtmReZBom07IFTsQCOQiomUZkuQU
	K6RoQyNY0TIFyaLtieS6AEZGiKGhY2BngLhxS2hLASe7n3NMnHazi2BpZfUi6plxzsYgZoOSX4Sgc
	kaGq8ShD8HkQUXwFvqiNDnd3GD1VTyFdCgfmzW3JYYzwmr+RM1KBx/djFYdV8FrmkGZ8Gbf6ijvqm
	urVrHJRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZL-00000001esp-1TNF;
	Fri, 18 Dec 2026 08:44:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZF-00000001enO-0Itd;
	Fri, 18 Dec 2026 08:43:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A97BF45CA9;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714EE1F000E7;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=jWEpNLSv3hhIhH6Uy7cEyDGcNfqqmU21Wy5SB8hKaXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fdyKf3mRluGVnxbFLj5Xkj3qwJ2Gd9sJBtEOdpoB6UZsjpsBj1IEZA2JE3UvEMK+G
	 bCKVYVkh0+iP1spI8MPXmZPu0mQTkFF5imNEsUknMeFpoP1zFOwojlUpgacI2s81B+
	 h5s9+a9dvxl9I89SaaeynobNxshcaqn0Kx0eHJJe6E3n3rPaaM3B+C5ttPg4pEo07d
	 q+KfU53BDQG7sw4lR7qJkU2xnQwFErLMe/cMeAwS7Z7omjxhJtGEH2crAIK5HsraY4
	 kQnirLQ47XvpNW83bVkWuS3x+27EqTIltA1eRpwHmakyIOTgqzqtvyjAYxWZivpZpc
	 QFUbs9NmlQ0FQ==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Frank Li <Frank.Li@kernel.org>, Robert Marko <robimarko@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Will Deacon <will@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
	Abel Vesa <abelvesa@kernel.org>, dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Ulf Hansson <ulfh@kernel.org>, Radu Rendec <radu@rendec.net>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Manivannan Sadhasivam <mani@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, linux-mmc@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, linux-phy@lists.infradead.org, 
	Georgi Djakov <djakov@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
	Amit Kucheria <amitk@kernel.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH v2 19/22] dt-bindings: mmc: sdhci-msm: document the
 Camano SDHCI Controller
Message-ID: <20261218-diligent-visionary-crocodile-9abb10@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-19-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-19-05cf157bf454@inferno0230.in>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026 11:06:37 +0000, Aditya Choudhury wrote:
> Document the SDHCI Controller on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
