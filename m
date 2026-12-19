Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4586A606A6A9
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 16:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XopJBnyo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ResTtz55
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z6erzcJtTa+qqitgLy8tozySG+RFfS9grkzkNmdnwfw=; b=XopJBnyo3ggLsZtmnE+ZEWCZ4n
	3WnxE501IHcRJcOPHy6/vI+x/JgLn9CtSGkBrq/5nm3B1ZmgXs0uXdWtcMA3uU68WvpEeFEuICWxO
	RobVZHlIVydIhicI443lqjJHKPCmC3rbzWo3DYuW+/zg9Ch46MtOfcf8CAJKaM5DACj7CxAFvOT1O
	YS7lG11bqYT008Hw5ERSs7tuNlEDBpqvl/9Agx2J7LAb1CbGBTY3wJ2ijTL9SPQh2veOXhMAvQN9V
	q0u4RmIJsk7moujT8ks90YckygbR9riEgoa7qmV48K2012dS7XBlOV0Vj63wu8MoTB6lTzXjLvMK9
	Y3EQMF3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexYG-000000059HX-48nW;
	Sat, 19 Dec 2026 16:44:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexYG-000000059HF-0IqI
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 16:44:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F21C6189E;
	Sat, 19 Dec 2026 16:44:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DD21F000DC;
	Sat, 19 Dec 2026 16:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698695;
	bh=VsOSLRwOAOB/oF5dHfuyix4zU97gqmORdgDUeFYb/OU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ResTtz55hZL0WtzSXa0S9gOyv2O3h0/GsoQuKC7x9XJEg0R0wp3pVjL3P7BmWFfhA
	 8IdA7q5abz86KAPkuVZpajtfRFGo74pImg9rZ6AvnF5egAIu1t/kdKnyg0YsO135FH
	 DhTvLXcvQm/Ubrg/lVe4TMhEeCIaEBslDCXmOT+F2o9md78HQgLJhKpZsfgYPIJd1b
	 H+nrDBNiq1QhILbxG8aPTO6GcGTuQf0xyZNAB3AncYMtB9AzKJGtJW26qHNpQfeeV4
	 yHL1fnetY7TPtmevTQV/E3op4kxS4VVY7Z96S3XnKPfu85wlXETyetug+gTBWVGEG7
	 SWN0QD3SCZcyA==
Date: Sat, 19 Dec 2026 17:44:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Manivannan Sadhasivam <mani@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: Re: [PATCH v4 02/17] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
Message-ID: <20261219-fair-solid-wallaby-78a82e@quoll>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-2-c57330e55b5e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218-msm8974-usb3-v4-2-c57330e55b5e@oss.qualcomm.com>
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 18 Dec 2026 08:09:23 +0200, Dmitry Baryshkov wrote:
> The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
> SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
> identical bit layout, CR protocol port for the lane registers), but the
> binding only covers IPQ806x.
> 
> The analog parameters programmed into the PHY differ between the SoCs,
> so add a separate qcom,msm8974-usb-phy-ss compatible. On MSM8974 the
> PHY has its own block reset in the GCC (GCC_USB3_PHY_BCR) and is
> powered from the 1.8 V analog rail supplied by the PMIC and from
> VDD_CX, which has to stay at the nominal corner while the PHY is in
> use, so require the reset, the supply, the power domain and its
> performance state there. The IPQ806x PHY rails are not
> software-controlled, so do not allow them for that SoC, but keep the
> reset optional, as the IPQ806x GCC has USB30 PHY resets too. The
> MSM8974 PHY takes the USB30 master clock, which clocks its QSCRATCH
> registers, and its reference, fed to the pads by the PMIC differential
> XO buffer.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
