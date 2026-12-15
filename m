Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACED606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 04:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IV7UHy8I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8FEWzVV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fyXcQqksepq8ctAg1jPzdsLkYpcL3kJF5jmgYo9e0BE=; b=IV7UHy8I0zH75kTGRvdxHoYJw9
	NTLFq+AN1p3BBVv5D/g9Z/3aP2/89rkNKBRIloD82Qkg4Y70K9O0llbTpH9a/mLmofXkldxBAOlUs
	nuz3sa/FY4izD2bc0qJ6e2gyCMwyRRcvniH7hx/COiNVd96yiWEuIktZrslt6cRtz8NVOpDl1wG/c
	Fkil2ubn7aSB1nPqZANp6P3E5KCFs2Nutl93MEEjMrd3/ULAXC9bVv0eZegeMzXR9QecFI8ApdnYz
	qvae4K6+l+v46JSntQ6g/3LE6VbJUYuNhDeZjJIOin7U+2ivcjOsqZgI4tCQWzacWdyamy3ERjaB/
	3wfQaAqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKMY-00000009c3C-0tGK;
	Tue, 15 Dec 2026 04:42:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKMW-00000009c34-0aeI
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 04:42:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4541E60D5D;
	Tue, 15 Dec 2026 04:42:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 567321F00936;
	Tue, 15 Dec 2026 04:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309723;
	bh=kbjtC9bcN3ij9vfMTgidiOU9Za+bT7bpav9MfB+HrRM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=i8FEWzVVwhBWyKsoYGpNUI+F8CeVecQsaI7za0KqLv0FBeE2snKMPe1MaQ1uBXdUW
	 pRKx6CSzD8/eKyWd7lqyV4gF5Z0pAoqPK2bEL9JS5khsf766mbwi+TWshIfK/066XS
	 Lr8QvHuQ4oYOLhc4w74yJEGHmzLzGiKv4qsI0sJFQtNwSobHWQ6WiQlmOEd8e48ReE
	 JAOvLEkGBhVnwKLkL6XPEQyTd7TNxDFv8yGIOBDcsPonzV11OSSgorM4v+GcntIgmn
	 MX6pjOkmz1K1lmbi4Kt/IYQoJj19VuXKR7Ww4JN20jTqQ7MdGXqb/Oyj0bQtxm/ahR
	 JzGgKhNDnmugg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 1/2] dt-bindings: phy: qcom,snps-eusb2-phy: document
 the Seca eUSB2 PHY
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-seca-usb-phy-v1-1-a99213b370b0@oss.qualcomm.com>
References: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
 <20261214-seca-usb-phy-v1-1-a99213b370b0@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 05:41:59 +0100
Message-Id: <179730971924.23258.10325061754995244010.b4-reply@b4>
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
> Document the eUSB2 PHY on Seca. It's compatible with the one on SM8550.
> 
> Like on Nord, Seca has three eUSB2 PHYs but only two QUSB2PHY block
> resets: the HS-only USB20 tile is reset through the controller's own
> USB20_PRIM_BCR, so its PHY has no reset to describe.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
