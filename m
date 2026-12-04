Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5833E606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 20:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hmG6zqko;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gD8ZoLN6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=29hlnTDgoRhrhOkYJIVCQcSu6RHs7r7sR6sfl7qmGFQ=; b=hmG6zqkoRyUaZAPiOKYVVc6Pdd
	1nYN/SnB1HM0gpT4+J46CxsCct6SKgjSMZWEtal67k2zKLIrHH0kgqtcRgFdeMKBLh7+k84NFTcdI
	wVWKrFj5ZcpGN4/mbOR/mAfZU9aVNer5oDCCrllCfypbBMClqKPpsBAtIb+9rAnTbvVHJej01dqTr
	iKDruOgUS9VCEwGvC2isyIVfbgJH9XkE8qmEUd52XW5pAo8mLngCkxpWxZ7OHi+XMnczhvkQ6p7Yz
	7yzzue08S232aMsQbpo6XzHvWKsAp3STpn1Y0cCWqUze5CsV1AeD4+9Mzb4gmGAMvN9JgzgqYJE4C
	HSEn2ZTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZse-00000001R8M-3OCJ;
	Fri, 04 Dec 2026 20:27:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZsa-00000001R7E-3XJb
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 20:27:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F41E76182B;
	Fri,  4 Dec 2026 20:27:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5401F0093B;
	Fri,  4 Dec 2026 20:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416059;
	bh=JJAScCTUFA07Psuxm1iZ7ZNiRKT4pYAV++hAYrPglk0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gD8ZoLN6yDtko+PN5aQnvA/ov0wrhX1oEpzrd0+yShv281ARuqatS6MdLEIj0Isuc
	 Clibq0DFVsPe9CAzMnE5K+ytCixghWcdN7ZM5CQaXItLNo0v+GLTLemHQdC/rKovL9
	 88CWNmWYTGRtHoDJaIr+ib053VW0tAulfsEMBmU6Em+ACpw/6G2pv9lWnnnv1bs47w
	 NlxNu9uQPa7JM8NvwZOwYvARYoU+ZiOAH9X8NCn/FTcgUZDn6lgY0sHyCZd68AGjKt
	 unH9bctEQgwzWe7e7lLIW/YGrUPuE56AVMG96hpWI5AQDpzkt6m3rc6i2SpxCV/uov
	 wrLLH+y5gTVKQ==
Date: Fri, 4 Dec 2026 14:27:37 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Frank Li <Frank.Li@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	mhi@lists.linux.dev, Kishon Vijay Abraham I <kishon@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH 07/11] dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
Message-ID: <179641605715.1173308.9817664490954999393.robh@kernel.org>
References: <20261122-nord_ep-v1-0-6d8839ffa9aa@oss.qualcomm.com>
 <20261122-nord_ep-v1-7-6d8839ffa9aa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261122-nord_ep-v1-7-6d8839ffa9aa@oss.qualcomm.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 22 Nov 2026 08:26:20 +0530, Krishna Chaitanya Chundru wrote:
> Add the qcom,nord-pcie-ep compatible for the PCIe Endpoint controller on
> the Qualcomm Nord platform.
> 
> Like the other DMA-capable controllers, it has three interrupts, requires
> an IOMMU and uses the same five clocks as sa8775p. The instance that
> supports MSI-X additionally exposes a dedicated MSI-X BAR as an eighth
> "msix" register region, so permit Nord to carry seven or eight reg
> entries while leaving the other controllers at seven.
> 
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/pci/qcom,pcie-ep.yaml      | 38 +++++++++++++++++++++-
>  1 file changed, 37 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
