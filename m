Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBC9606A329
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 07:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gvoYxbBu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZ61JysZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KLF47MuX5+lGplQaLBhX3KEZKoVMu7TXbMfq4jCQFY4=; b=gvoYxbBuvIH6CAsSk3NfSDFC3B
	uu9RHoOH+mDSU3An2nS3/gD1LnxphyDJ06GWOL4DYUG2iMsG3S3peGRTIwf87oCu2IVa3282zQOhw
	o0ai9s6c8iWjJ1/MEpGxUAjd1C0fU0v1dhbqDpB4GS2rvsVx8kk3hmsegbQS4/Yc1S6p0NIYJBW3Y
	/KSP3ucbgWKpCZD39F5B8qxpVxkXkeS/JQ+mjkIziXztulps5+WDAlifKlpvRTbb9D/gJlV4N+un+
	99rH1mRRecRjAGuFwX1dn/afzBYWId9wLDY1DCvq1VMJ6xR4A50w0UYTP5kOgN3JofmOtgBHqW6rG
	RZX54T1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5wk-0000000FyAC-0QMP;
	Thu, 17 Dec 2026 07:30:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5wi-0000000Fy9y-2XdW
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 07:30:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1262962093;
	Thu, 17 Dec 2026 07:30:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25471F00936;
	Thu, 17 Dec 2026 07:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492635;
	bh=5FVkscGa6bv6BOhPEat17/Wz8wvsZRVDcSu/A4b03uE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KZ61JysZi9rDOd2Cc1bz5hX2+cdr7yaDLxRDEdhPdVrFdT8+/yE6BfXxlaGGhg6jx
	 JXJopcwE6ezj9YK9TqvS4ciL/KKKRUCGUTtleT34pDPS81R2RSGW1/Tui6MAhKiVVU
	 sEq8ecmWppTYiLNEEgnPDaxDcTTxXPwRtIngLtUZx4jufl10Bmfyn/5BXfx991fQ8G
	 p8u7E68UD4lscmjT4c5f/DoRnomkmDrwGKEpIanmxR3K9pqfYFVNmjr4wOobTV9q6Y
	 Zc38vVxpGKIrVaCyOS8awcNc5qdgGnpBh1LF75iaIGcwT+4CS6+TgZJzTHMllbB1Tx
	 p/st4qfemJ1hA==
Date: Thu, 17 Dec 2026 08:30:32 +0100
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
Message-ID: <20261217-supportive-sapphire-barnacle-938d14@quoll>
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

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
