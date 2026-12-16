Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18505606A6AB
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 10:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NZ/XYurB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7+YCVgN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WBul3EXJfGwVJHf9VPOLRy1++allLbTbBlbOdVPHZ8k=; b=NZ/XYurBwz4JkHQkGimt0wDpxi
	ra8Q4RS9Y6gyjXQJ1Xa9ILh4+L/hxn1A5OimfEVea0v0qy4DWnQsguyfzcdCHJF7+4CroVF4vBMKx
	T9SpAqlmEw+ApBShctAit1cgIadEQc0qYIW8gV2AJ+iEXmk+6bUpDKpC3fOO4/LPr07GIdg8i9KYH
	jgD1AFa/B80d0isB24IwAZBq+PKhOgA4XxiXzWiCN9ZpHGQf+tQYV0p6f6T3xmCXNxbpHQtKp8ci+
	TSNfhHwa1Q/S7Q+44+PkvwciHotI+EjRneOXCP3oqLhB5xcEXLHw93fEq5Z4A+gZp1oWgJ+SX/iRr
	77Hd3JZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlt8-0000000DJQl-2vyz;
	Wed, 16 Dec 2026 10:05:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlt7-0000000DJQY-33n3;
	Wed, 16 Dec 2026 10:05:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2B4A344597;
	Wed, 16 Dec 2026 10:05:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09FAE1F00936;
	Wed, 16 Dec 2026 10:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415533;
	bh=416WjVNbRmkV7/Jr4Ib+7ckLi02cV8HBN7cu2ysC2Pw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=U7+YCVgN0XvXAixY4+wrHLpBVw5fbhbgHoULr4q5hh8N0DUJh3p37+kSYJ2uQeVzw
	 7wDCbA1FmPCNtxUhTCab1Ab4f8sAIDEa+lY9MqlTmmIVwQmmfwMyWnf5vS6Cxx5tPb
	 jop1atzdxOIn85YeY+I3PcoI0nH5Jm2xjCsOnVUIxB5bMTHKVznBXyzh+z5T/iz1gP
	 Yz4Ie3kDZYWvBO15+MXZKKphNiNBC5wlwBEBjhwc261ph+mvlSNMlntmusdb9dgowF
	 pobvflCUIjBJ04ydkwGmEX/yWfNxqoMdULp9SVc63pHXYBtKON9sbDkZccWcNV5GUE
	 iMBFAHjQ29PtA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, 
 dmaengine@vger.kernel.org, linux-mmc@vger.kernel.org
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
Date: Wed, 16 Dec 2026 11:05:29 +0100
Message-Id: <179741552966.18224.1257184164713787364.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 11:06 +0000, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  drivers/soc/qcom/socinfo.c       | 1 +
>  include/linux/soc/qcom/socinfo.h | 1 +
>  2 files changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
