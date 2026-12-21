Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E29A606A332
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 11:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WukJXB5G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jN31Y3S1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fpr4D0bfYK7kssqdeYarhNXFefvwjRxp+zIM41Cfcoo=; b=WukJXB5GIh6Yg/Pf17Scw0EtdU
	amvyIlMj4dqSZnOpW7WFBVXTlMei4umaLuyPu4qk5jrRcR72qg2NUSpq3y3gFe+Roq8CTCgzm6yvc
	w+b9cQONXUtW99txt7n5ixndh2M26VAVRpExTakLWETnTisSHxDh0wIly+duomAJle25fetU+wfCf
	rIyGF1yywaggprxRTUFgZfgUn1chs8xHGq8VRnfs4X72a515VpK/48jq8kw1DIfhtNX8coRq3vZ+f
	nHARTlfE0tX4SUE8S3cjxJeb95FbgSSq92ro0MnBSo/npy13so3xB3FVuGXy4pAtrrzn7XgGahyBu
	qUWZA7YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2v-00000007uym-1Zqs;
	Mon, 21 Dec 2026 11:59:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2W-00000007ufF-0ztC
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 11:58:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 68F6661E0B;
	Mon, 21 Dec 2026 11:58:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 783BE1F000DC;
	Mon, 21 Dec 2026 11:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854331;
	bh=qJg8cq5BrzOCyvXYOhBLhIFZd0I/648TDsT+9RjXxj0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jN31Y3S1pA+JzGWUDXll6RbVUDKJuY++2z2ryDzKquD60/VWAFJ0nKsZwcX/B9lh1
	 G0vnECXEbHnes7sTRGcd3/mqU3EzoapTTkcwWfXsqzA+gGLp6wBOlWEaBXqmd3eicp
	 UpTPsB8EygnRC56GUsILNX6yt1JEY5bg69QC4llqtFM1xuXc4RgE0KYNUdpCJJazj9
	 gE/+nxbbes/3cjWHB9/1R4klZEa1gbpK3h2m/7coGW6V60EChuEngH41v4krvF3tZ1
	 g0gi1QDGH9IwSYg547kpd8A4v6aaTbX/W9CQPPdIaHVrK28vePzPcRglmGZc/+XhBn
	 C62NfGXY0yuGA==
Date: Mon, 21 Dec 2026 12:58:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Cc: lorenzo.bianconi@oss.qualcomm.com, linux-kernel@vger.kernel.org, 
	sagar.cheluvegowda@oss.qualcomm.com, Bartosz Golaszewski <brgl@kernel.org>, 
	hongmei.xu@oss.qualcomm.com, Neil Armstrong <neil.armstrong@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, bartosz.golaszewski@oss.qualcomm.com, 
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy:
 add SA8797P
Message-ID: <20261221-groovy-pygmy-frog-1c3edf@quoll>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-1-f018169fd1ae@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-1-f018169fd1ae@oss.qualcomm.com>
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


On Mon, 21 Dec 2026 15:53:14 +0800, Jichao Zhu wrote:
> SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
> different interface modes and its firmware exposes two performance
> domains: one used only by 5GBASE-R and one used by the other modes. It
> is not compatible with SA8255P, so add a separate compatible.
> 
> Add the SA8797P compatible to the existing binding. Require both
> domains and their names on SA8797P, and keep a single unnamed domain
> on SA8255P.
> 
> Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
>  1 file changed, 42 insertions(+), 3 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
