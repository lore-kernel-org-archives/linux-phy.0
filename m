Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAEF606A331
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 07:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u0vA32cw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hw00NVJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ff5LJ1ocKcZB5tcajYBBP8Vw+cpaOoc8lbyR/6azxs8=; b=u0vA32cwIyDLcvy59TkC5MvhIK
	7BHPdZpeaDSR2+RZEd1UELEPrBO9A5K1023IytCpZvd7kcV7Mq327t0wWm8U/mKze3X7L1JTi6vaG
	QDDqagHlIBV6A4t2vbVKPvtLN8e3OL3t3gHpt9qjKQfNtvLcmbVxn4WlchrJsuI8Nk5O3Mu5DeDbI
	NH5rl2rM/0ENVYTaDEWgaqB0+LuiU4DQqdAsGE3nFA5s0j/SD8JTxCearJNhqMA6wUbkMnT8BxvWj
	3oSCkStJkqOtijJdWnvE++g7iInwEipD3z7TA5U+OMKveHIwJlO2Qx2jMvP+bHF/CZ75JN7f6nY9c
	QOudVKpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe61a-0000000FyXj-2w9a;
	Thu, 17 Dec 2026 07:35:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe61Z-0000000FyXc-0VkV
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 07:35:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A085642DDD;
	Thu, 17 Dec 2026 07:35:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1BD91F00936;
	Thu, 17 Dec 2026 07:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492936;
	bh=dmuxG/DU287f7V61vgAF8tGZ8sBaFK0hHdV/mL4T2ak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hw00NVJUITU29AnwonI6f0qjTMIpa/vDUzB7gr/ACzvbGzPDNc1PvqngbitLbzKU3
	 Zed2/bqL3321LvV+QZ4ICcJzL/wOTQCCgguGGxyqkd8f7h/VZqwFaeXIYh0sabk9Em
	 uLjNRPgtYUpDYEeQ0Abn9xIT4My4CWRq4j2SqIx3o+VQ1N3IY8OAg8swG8PfiIN/AI
	 gCXGQvRxLXk08ihAipxOkWOotLdka8PkGhpJsBX5ApKlQVHA3wAKqvgbNizgsZMdIZ
	 B9MzQj/6USJMn7IZQuEnciWOjmyaN/y7s3uG0wPK9KTbbUparu7DfIrHn4YyD049y2
	 4l2Ikxiv/GBMA==
Date: Thu, 17 Dec 2026 08:35:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Christian Marangi <ansuelsmth@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 02/18] dt-bindings: phy: qcom,ipq806x-usb-phy-hs: add
 the MSM8974 supplies
Message-ID: <20261217-elastic-jumping-mouse-db7bce@quoll>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-2-22f424155c58@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261216-msm8974-usb3-v3-2-22f424155c58@oss.qualcomm.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:26:09AM +0200, Dmitry Baryshkov wrote:
> The MSM8974 HS PHY is powered from the 1.8 V and 3.3 V analog rails
> supplied by the PMIC regulators, but the binding has no way to describe
> them, leaving the PHY to rely on other users keeping these rails on.
> 
> Add the supplies, required for MSM8974. The IPQ806x PHY rails are not
> software-controlled, so do not allow them there.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml        | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)

IIUC, you are adding supplies for the compatible added in previous
patch, so squash these patches. Adding device bindings is one commit,
not two.

Best regards,
Krzysztof


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
