Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661DA606A31D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 20:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZyGQvDGZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKOtb1Ge
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GfWhaX3axvd9zzi03r0Xxk7t+/5q7Bt4BQ5oihmUGq4=; b=ZyGQvDGZralDkwUKomse9BrmQS
	++xnyrYm27aAjYEdS1ncRK0RfMkC99FVB1PmmCA6ExlNyzNaJjMASQoAuWFTK+D7iiFpDiPdQMVQz
	yTIhkjWIqsVBBlF8wu8XB3z0nC9G9j6Uyn4aIcw3pr49cX1T7r1O9sTnBIv5XryZCb3UV1EsMOmIE
	TBcHVNo2JXOhylP7pMsHcNFZBmOa7iqeyMHgFqDjnPpiATwseC2POYILYbVgXKvK27DRSk2NSOXjO
	4yvaB8sC8GnCKjT9VSc2vjP/xMmGHqjmtFtZprgI1PDAoQgmdO01ArvHnbuHlYb8GMgJ8rHV9oeH4
	NDXT67JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafGd-00000007DfH-42NC;
	Mon, 07 Dec 2026 20:24:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafGb-00000007DeH-3iwG;
	Mon, 07 Dec 2026 20:24:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EA3AC62354;
	Mon,  7 Dec 2026 20:24:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F6C61F00936;
	Mon,  7 Dec 2026 20:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675096;
	bh=E1mP7QpbSr1h8HATo9O2o1VObb6VL5x/IeWj1I4AGGo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HKOtb1Ge3ANP86pp+VYi43l49oim4J0JTuSyXzZC1nBB8q0zZB6mVnO5hRzrqagxo
	 R/LHWAhg+oumQ1uNFMAfbNSkEmVkbiNgDQdr/g07iBHqDlGnyXb7PDulqprDJEUxau
	 tyVZO0kzpFSUtnrCaJ7qm1kHhqcTJhpRNdgVo7SxMS8YoatTY0LZRBth7AhaiBP27d
	 prQ8BI7pIVlrnlBWWZkQJ8IrQzkx4xHE8kdAjMwCiITLmz9Zni8aMv+U2lwdRLFIhr
	 jV0dzJWCxNSnADf/SyC+j/qojv7QWODqd9wJk04MT7L7Ck23mpa8NjBjxtQFECKUQG
	 k6NjZ8Mn5XF4A==
Date: Mon, 7 Dec 2026 14:24:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Manivannan Sadhasivam <mani@kernel.org>, linux-usb@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org,
	Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	Mathias Nyman <mathias.nyman@intel.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Message-ID: <179667507164.3265565.12100956247578945480.robh@kernel.org>
References: <20261129092810.146043-1-tanure@linux.com>
 <20261129092810.146043-4-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261129092810.146043-4-tanure@linux.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 09:28:04 +0000, Lucas Tanure wrote:
> The Amlogic T7 has two USB controllers that are not described. Each one
> can be a USB host or a USB device. In the host role it is an xHCI that
> cannot use addresses above 4GB, although it reports that it can. The
> driver must know this, so the controller needs its own compatible.
> 
> The binding allows both roles, so that device mode can be added later
> without changing existing device trees.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
>  1 file changed, 78 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

But fix the sashiko comment.

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
