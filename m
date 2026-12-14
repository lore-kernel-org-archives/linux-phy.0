Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F200606A33F
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 15:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cUZOG9EC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHi7uZvi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XNLT/idAyHnEI1m70TTXdutE+18odcbknMxsio2wRD8=; b=cUZOG9ECR0AKqo008BnpADd41C
	hzOrheEHtDcNW2J2q4u2aSGXz+nM/Udixnam/O7dq5jLKXviZJnqqmABVVq4L5I2OfOUZhwbM/xvi
	6BgoniNJucZtmgV6sBuoJ1XUkvhB2UGZVW/XpSnYaS1iabPDtZBK6zRmHZxvJWjbVuwDTRMGJjiwt
	q0WqeWh/+9sXM6wm0/TQc+LPEtyyOvVrCzUitxDkGBctx75F1GJ1LF0AKcpa7kz3EhM2btTnuYnu+
	8xSnact2shmrWr4uOc0kF68Ma0AZun0lGhB8Gh0PHCTWNCf9LxSyGPD3wgV9WJpfqFh+rd9oqVgTM
	mfePigBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7ox-000000081bS-04IF;
	Mon, 14 Dec 2026 15:18:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oW-000000081Cu-0x3z;
	Mon, 14 Dec 2026 15:18:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A31E062219;
	Mon, 14 Dec 2026 15:18:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9823D1F00936;
	Mon, 14 Dec 2026 15:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261487;
	bh=kkqTvs/Ib0RC3o74H9oEXnC9Pjjv/VmjSFhvLAT8vZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YHi7uZvia4dYN6nLjHoFjBtTapAS7LdDLbMW7iiSbxoiqm5Me02kzG3udT8c8iQKn
	 Wbftl22hlpnLpkRhcwLeSrxgtllfxQxuya6XQm7EeMMMAiQwZUks7OMhCoAH08o/jw
	 Z6dceJ1tuMIaLXLsHBALGWYQ6ahZD5Dphh1agSlC0Vnyh59rZcoAIJw30mWgzP7Vmy
	 KbppzWnRF9K3tqfKDtQtcgWrTJai1tlazb/pP6IetSnsE1aP5rKJ11E5MtyILkZjGZ
	 3YudIXCvHMmbKUnaXDtLVsMqcZ9QMbODmrL7pZR/RlNVL6i5gPdzun6gQIfkXoEgal
	 udsKjNm8iJqrw==
From: Will Deacon <will@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-crypto@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 00/10] Add initial support for Qualcomm Halliday and Samsung Galaxy XR
Date: Mon, 14 Dec 2026 15:16:59 +0000
Message-ID: <179725588170.445748.6282745945605361189.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 14:20:40 +0000, Stanislav Aleksandrov wrote:
> This series introduces initial Devicetree support for the Qualcomm Halliday
> (SXR2250P / Snapdragon XR2+ Gen 2) and the Samsung Galaxy XR headset
> (board compatibles "samsung,xrvst2-rev22" and "samsung,xrvst2-rev25").
> 
> With this DT and the driver series, the headset boots to an initramfs
> with a shell over USB NCM.
> 
> [...]

Applied SMMU bindings change to iommu (arm/smmu/bindings), thanks!

[02/10] dt-bindings: arm-smmu: Add Halliday SMMU
        https://git.kernel.org/iommu/c/38f890edea54

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
