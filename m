Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BAD606A336
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jgNIUQPj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLn16iKU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a2EGvmtPBsRG4Ao7fKvAf+5EL/+ANK7IL/yzn50TLWo=; b=jgNIUQPj4CCeT8FjEqp96Ylnc4
	JnFtiaps4wD88R4ZLsXi6Fam16YjhO3GfrY5vL/VbV3RsWcOVvwUP9aVpiGwnMmpqEus7fq4zovHq
	tIsf221sqr3IMO9Xj3SYZOmxXjdhQ5C+X3Iy8GcDtK9yej7IUSWt6HSs/sEIHbV+Q/OwNUc1nzSl8
	vcLJbzp/F/K/W281HMSWDCDSqt8XYxiiqrBqK7BtWnwV2vxF2XMN1YZXPMDRgDDX/e2zHeks2cnj8
	yTpHnzwyOuK3z9xJeQki0WSThruB1Rp124zZJsS9FqXLpG9O1RVCUku2iCIakPS4+IIkEtLr7+T9f
	9PlsBB2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvH8-0000000A5Zu-05LV;
	Tue, 22 Dec 2026 08:31:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGp-0000000A5L0-008b;
	Tue, 22 Dec 2026 08:30:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67D0843962;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628571F000DB;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=dxPRHQEwsT6vzQHQ7o9zpLY5N75+Z4siTEYlSQWYePo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CLn16iKUfAwG528MnyBajeiQr9kLo9bOp3rhS7waOqs57cAopzoPNUiwzfHcdEHn0
	 w1ZfikQxw9/r33RWM2ymZEF8nYV3+r8Pnrm4vIzTcX7Q2vLRqePEtnoXVVUevnPeMQ
	 tP60IA6tr9IdiDTdEMEwrDRblHr3ZVYrExBOMkdJgcN90RqZ0cmtBdeSLRG3f/XZgy
	 TsEXefR6JNfL0Z5kQai5Kzswn2M5avk+vlOzNeDfk7MWMySOn3AIBM9yeG0QRY5Gtg
	 xH5o/2fYgU9r736yLwJAylgejWquU/wRAL12SYo68/wCKOxn/OMCnxddwA6txPcN51
	 3l1e16dJ+nySA==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Thara Gopinath <thara.gopinath@gmail.com>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	linux-crypto@vger.kernel.org, Zhang Rui <rui.zhang@intel.com>, Frank Li <Frank.Li@kernel.org>, 
	Will Deacon <will@kernel.org>, Amit Kucheria <amitk@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
	Guru Das Srinagesh <linux@gurudas.dev>, Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Robert Marko <robimarko@gmail.com>, 
	Georgi Djakov <djakov@kernel.org>, dmaengine@vger.kernel.org, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Robin Murphy <robin.murphy@arm.com>, 
	linux-phy@lists.infradead.org, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-mmc@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>, Conor Dooley <conor+dt@kernel.org>, linux-usb@vger.kernel.org, 
	Lukasz Luba <lukasz.luba@arm.com>, linux-pm@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v4 06/21] dt-bindings: arm-smmu: document the support on
 Camano
Message-ID: <20261222-legendary-spiffy-eel-72c9de@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-6-69333fbc3230@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-6-69333fbc3230@inferno0230.in>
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


On Tue, 22 Dec 2026 03:58:06 +0000, Aditya Choudhury wrote:
> Add the compatible string for the APPS SMMU (MMU-500) present on the
> Qualcomm Camano SoC.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
