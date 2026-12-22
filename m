Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE259606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=licgs/Z8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRuDECPK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y7rceruhGnH/UeqntJVKM5Mri4gwHxlfDIZGdzoE4n4=; b=licgs/Z850tueCCg5VD7X9kPMM
	toDkKtctMgjMiD//SN03JNDOYwVonWTwDxdf4/dE/AqAieGOBgl2GX9RVKIaGH3W4Q7SoQ95omgd3
	Ap5jUxSgpt92d0hKpGsFMWS2doTPScegcoSGQPOAebdZ4PG6PCKk+/67CBGEIfEwzD9mm+q6rjdth
	TqPtM9tu9FQCt5PytaIihdkuhAiXMD3XIaekvogg7DXUGXJwcXpHSjvQltl8lhlOtzk4HQGvoxXr1
	kfAMi8cgUQb+qRNZprVnvgvi5tV1QJq6vC/u6YAeRVWM3vAwVGPO2DFFLUYGolEhxYjRZDTncXrXu
	ZJxZrTVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvHO-0000000A5jY-1xPn;
	Tue, 22 Dec 2026 08:31:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGp-0000000A5LD-0fNl;
	Tue, 22 Dec 2026 08:30:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6EE5643A98;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64D961F000DD;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=jN0vc/UoMzi74yiPOn2LdnLgNskUZBIJrlaD1/RlIaY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gRuDECPK6N8szZI4CwPM1Y8Raza7xcVZG4Cuihc0m4UKhg+W2p/4OqN4Z0br9Tz1q
	 xjpcz8/1+Uchv9oXfouvx906nIbXeEOEpQFf0ekuzfN2bbK90oa+SXGk1ET4c4gjb5
	 jNEDL7yIjZV5IR8HW7OOnH77zS0RSNpJW3KMfzVGgo7jmCofPmw4FQ4Ac4ZGOULATD
	 Nk+cdISAISx3cWRBej2nke0+FtFWdHjDuJWnrzYiPqVVmsCQWY2lKrxfyGJ2s7agCJ
	 G9xzIPbCK4DRk8qYKj0KdO3GlJWLzcutGEHSGi84WGh11wL1xcWmYuRUisPgdlEJkI
	 25B0rbTdnfpAQ==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Robin Murphy <robin.murphy@arm.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
	Vinod Koul <vkoul@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Frank Li <Frank.Li@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-mmc@vger.kernel.org, dmaengine@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, iommu@lists.linux.dev, linux-phy@lists.infradead.org, 
	Srinivas Kandagatla <srini@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Ulf Hansson <ulfh@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	Bjorn Andersson <andersson@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Georgi Djakov <djakov@kernel.org>, linux-arm-msm@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Will Deacon <will@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Thara Gopinath <thara.gopinath@gmail.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Thomas Gleixner <tglx@kernel.org>, linux-usb@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v4 03/21] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy:
 document the Camano QMP UFS PHY
Message-ID: <20261222-ruby-labrador-of-admiration-f7d233@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-3-69333fbc3230@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-3-69333fbc3230@inferno0230.in>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 22 Dec 2026 03:58:03 +0000, Aditya Choudhury wrote:
> Document the QMP UFS PHY on the Camano SoC. It is fully compatible with
> the PHY implemented in Milos, so use the Milos compatible as fallback.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
