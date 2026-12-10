Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9227606A33C
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 21:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w3LmLgwJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFl5PluO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Orrsl4kh0Wlum+uz+42a0efICOnuyOMUkaYOa8AG4Mw=; b=w3LmLgwJoSdcYJSjl/0BkzsnBN
	Wx9PoUjPL6HLYxZTZl/O4RzCdL0x2nXWZ7upYzqeAcZ2+KhkL7rxw2oiA5KmlLlftGU6krmMB34UR
	qP69OfrXkXnX8G4QBF19RKEN3RPOwQ1E1UPbeUaeffJXOfRh+yxlmiiZyedi2kRsDYXRk0aa39SNI
	dKA9rBs1y7Y5VEv9mCPNe9PuMyFgh2iFyoEklz+FBjTkCmA12biDpFZLxH3prh4KENgqSFjleu8nT
	4TOTq0x2j7a3l2tZNck2zACIT8/cZBo1gLrT5+ClVHmNfDv3gN/zoLlGSj365inNAURyCVxO//Z44
	vMxBfP4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbm51-0000000Gkd9-23iy;
	Thu, 10 Dec 2026 21:53:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbm4z-0000000Gkcd-2Uxx
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 21:53:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E3ECC42B15;
	Thu, 10 Dec 2026 21:53:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CAAC1F0092B;
	Thu, 10 Dec 2026 21:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939612;
	bh=MknZdkl+pbIJTKALlutcd0SJQo6Hd0Zsr9E7UghOmLs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fFl5PluOSqRLm2rbZcPU8b3zxJLcII4NtyyJC62FmJr8s3E9rdSMDd0fJYgtuuBOP
	 O7hFZcFF0KbHxuWifGCPuuZIg88LQzNYPcV/YAopkseLs1AqVJ+QAeDAp0YQdlsxuq
	 EGRuv3kg/Cn88p9V03JGGHHm++m6cXyRRYNQdDkbC3vUFY207PJUu3UC2sI2SOGQyP
	 dNJwyRJferBxmsXDo7bIAzrTWt1+aQNOTW42x0hxnH/1F73dWOUaeA7ILOCJnLSb4Q
	 /pOtexxh/PX1T2U04cOlMO1Bi2pGq+FtXNzTuX4H4hRVLF+4brRSyz16xVlZCw7gX8
	 irLPuzxcaajnw==
Date: Thu, 10 Dec 2026 22:53:30 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Suresh Vankadara <svankada@qti.qualcomm.com>, 
	Vikram Sharma <vikram.sharma@oss.qualcomm.com>, linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-media@vger.kernel.org, 
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v6 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2
 PHY support
Message-ID: <axsfJb5rWPxZR3gG@zenone.zhora.eu>
References: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nihal,

> Hangxiang Ma (2):
>       dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
>       phy: qcom-mipi-csi2: Add Hawi support
> 
> Nihal Kumar Gupta (1):
>       dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles

I'm sorry for the very late reply. May I please ask you to rebase
this series on top of the latest i2c/i2c.

Thanks,
Andi

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
