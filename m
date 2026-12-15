Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83634606A324
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 04:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gcXull6b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDzpIwVK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j86TB0PAaZjnGXwygns/f59ndrPb0WyiCahAnO0n5uM=; b=gcXull6bwSl1ki/znHpFYcxt/N
	FJ7R9GjRopalp+Ouk7/0hgmRo50OYsUkfmUJzxHS2k1OUAfm8TO/cj/kIaJ2iiKISMOnTwTwsH9VZ
	+q6bNEeHpBafOq25bHQeyUGx6D9aA4cpDwJydnKbAP71DxqVSUKkXja07fQRhe7Wjs1xeq3WIPBxm
	yUfty64YIHNPfjQGFTQ8rfiQgvxO6inCc1+p/ouikiugsVNAv/eXMKAskHmBv8zTnuEWd26Gu9HAt
	D1MIHTY59zTwYoA4Q7C5eSlrhF9L7XO78CMRLZMeh47dQ/tG3VOewYRIDNjbCiZOhR9X2Ndr3JHoS
	V7/a2XiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKNL-00000009c4T-1Xpu;
	Tue, 15 Dec 2026 04:42:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKNK-00000009c4N-1gAL
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 04:42:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C17A611EB;
	Tue, 15 Dec 2026 04:42:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E35B1F00936;
	Tue, 15 Dec 2026 04:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309773;
	bh=SLv6hxbO1mBZEhOljgcbF8acaMpxj7zhsW78q8bPMgI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bDzpIwVKRdvf2qtXff+0lhRRCLyw1B7/SnOroR7pjHxn5+jDiq7wbCkg0gO7dBDbO
	 uxAoPdWqRUMCIfT5yd1xhYbgzvJh1e0dgcCVGqGFchvdq7M9ZiudMUXdTdZvjrv+UV
	 ji1voLm6EiQOmej5B8Cx49Pj9e7MWdNQYpEK0yig6umJj1jJPLrlXtigKxihs1si+n
	 DenVzr+4JzPOVkm+SHYCCUmRJY5+K6HNJUASqkS54m7Vn/dXQYlDD4jqeuIbZZZ+I4
	 JFDqNxOQSxPm//A6YZcbOP7yuPyfOhtv46y4hQXdxUApqwoYB7ZsXDQlQ23jm8JxO5
	 ZcWlTcnh9YCIQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp-phy:
 document the Seca QMP PHY
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-seca-usb-phy-v1-2-a99213b370b0@oss.qualcomm.com>
References: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
 <20261214-seca-usb-phy-v1-2-a99213b370b0@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 05:42:50 +0100
Message-Id: <179730977007.23258.4536194946025345536.b4-reply@b4>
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 16:44 +0100, Bartosz Golaszewski wrote:
> The USB3/DP combo PHY on Seca is compatible with the one on Nord.
> Document it with the Nord compatible as fallback.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml        | 4 ++++
>  1 file changed, 4 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
