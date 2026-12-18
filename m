Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C633B606A688
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sv1J/Gia;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqmYHHAj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0eFnxTF/jpun1mLLgZIVBq/ikX8mxZMIVkq+i5TONNM=; b=Sv1J/Giar2U1/mC2ctJTpXozo8
	cNodC6/+OZt9NKSq4ONfUplLKfJE4B/ROsH6uqyQdo+ok6VxrOOLi6jYB+D8FkjneY0eu3BQa4vl8
	LdboSSjPCBuvGhFz2mTnYkv+PUEhit/jtNsej949TkRl8QPRboTLV2ivH4oYQE742Pq5K+/SHc/eD
	pY4gHbEWh8cDd4ic0UT+411EE/PmlVezQEhZUppMNbgb69BtisnqR3f58rmTtQR8mBIXhkXlg8T2Z
	ahXaqrWTd9Wv/7gn+dMyrQEyjKjyzbKkhLymIDEDmOQdgvFiPr2sBSjMpruqcOTHR7J+aTwMjSyat
	N0M3/RHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZR-00000001exo-1zGK;
	Fri, 18 Dec 2026 08:44:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZF-00000001enO-0fQx;
	Fri, 18 Dec 2026 08:43:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A976D45CA6;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669C31F000E4;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=OprJ69tOWJcy1kSI43hH5MpUH7y5nucT/QVwcSnS4jE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dqmYHHAjbAgeX3RJwnETsv6Ku9BN4k20YL5JrU4etjSFdt6rxKoCS0NDyBIPxekVe
	 cYMwLrP2OOhPBaUrT+aTFEFF13uZgye2s7plI7rUYPVb7eUMuSh3KE9I3lId7yKeiF
	 SZEVSB/P7p0ThZzh6TugcFAuqkuCivBT5HEPpnUWWtQcI41yJjIH7ixqytM0435Rso
	 B3KIf6T0gFh44e60d9KMFNCtpPE01i+1AGzNTk8vlXD058b0q11FVi72t91zKjnR+A
	 20ThRoyGcM29JRGTZAGfHtXQUyeuYuWpc64TA1lbAoWou1qWhR79LTlJK5Oh+ZdJRQ
	 mBL6tb+MDTdCg==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Robin Murphy <robin.murphy@arm.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	linux-arm-kernel@lists.infradead.org, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	linux-usb@vger.kernel.org, Frank Li <Frank.Li@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Radu Rendec <radu@rendec.net>, linux-phy@lists.infradead.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Abel Vesa <abelvesa@kernel.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Bjorn Andersson <andersson@kernel.org>, Will Deacon <will@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, iommu@lists.linux.dev, Viresh Kumar <viresh.kumar@linaro.org>, 
	linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org, Amit Kucheria <amitk@kernel.org>, 
	linux-mmc@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>, 
	Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, linux-kernel@vger.kernel.org, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Zhang Rui <rui.zhang@intel.com>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 13/22] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <20261218-purple-finch-of-opportunity-6becf8@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-13-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-13-05cf157bf454@inferno0230.in>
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


On Mon, 14 Dec 2026 11:06:31 +0000, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
