Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D36606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 10:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rrGlB2EG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvugFjTF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G/1c9KZmAahJW/Wq5ny/UREp9BeroGvEndSHP74uTwk=; b=rrGlB2EG3Rs6hpoCCK5NSxPPaC
	EsfOoBEJyTCg+kFetKILt6LRKy7Tg5ZdgsvikdR6ro3HDsDVOl6XsuAiYmECA1CLTJCi92IyUzuTD
	drp5BN/iNQK9zWx3W2ZyrOLODVOAPi7lL2dR0cH4W8hz42pBkRlpt2UjBQOuLUjdPz6SLmgv91Arm
	n95ECzM1bfbmxfPNyN6ciY4gRWTzjgbFTP1GAfTC6SqPzw8w8Ti2ZlW7fSY8fSaA+OoX0cxBpYcp5
	FO+E3+P/wknLuDBQjICrwEA41lPKe0k4JicZB4RrbfA6Bam/so2HRBjvV7SUq1bguHoy6TcOfX0QW
	q0NC6h1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb6u-00000007nVT-0B9H;
	Mon, 21 Dec 2026 10:59:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb6r-00000007nUv-3ljG
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 10:59:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 59607611EC;
	Mon, 21 Dec 2026 10:59:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5875B1F000D9;
	Mon, 21 Dec 2026 10:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850757;
	bh=xa2uUZ6BaG2QFsEx+8+b8ien7r6YNRNcG0Y+JDtTaEA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XvugFjTF8QBPOiXOOgMF2p1UKLej4/4iHlbuF/C5alzdGVbhMKIvFQsr9KjhSzJem
	 zrTAFtIxu+uNs3Pi9TEyM3q4hWw9JazYmgemD8Ak9AZNSQw+zr7NCIAeoG7SUiTLK+
	 v5Tg68UfFAXRcHCe22KfX/KIcVfxpK0hFez81rJlbKi4lNMoXP1zpswpP0cTpNsd0o
	 9kvSgnrnu8A9QAE/SKBa1J8O6mN6hv9Y3oPZZVM/MFlt+841xcklpBHMzBGGmGfiNr
	 3+MqS0UjG49pRHThB1YwchKw1YFvOm5WyO5JxgZkOZKW7KXni4Otoy73a3DBuAK44x
	 +VUFkZnAjNAHA==
Date: Mon, 21 Dec 2026 11:59:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xilin Wu <sophon@radxa.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	Luca Weiss <luca.weiss@fairphone.com>, dragon@radxa.com
Subject: Re: [PATCH 1/3] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp: Add
 Milos
Message-ID: <20261221-awesome-brainy-spider-e8ceab@quoll>
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
 <20261211-milos-combo-phy-v1-1-a3676a0fb109@radxa.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211-milos-combo-phy-v1-1-a3676a0fb109@radxa.com>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 06:59:17PM +0800, Xilin Wu wrote:
> Add the compatible for the QMP USB3/DP combo PHY found on Qualcomm Milos.
> Require its power domain, which is controlled by the GCC USB3 PHY GDSC.
> 
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml          | 2 ++
>  1 file changed, 2 insertions(+)
> 

Clocks look unconstrained.

Best regards,
Krzysztof


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
