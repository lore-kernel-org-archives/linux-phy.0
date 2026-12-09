Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D7C606A6A1
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xJy1F5sJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hID4i8Cd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f4AFTWaIiNTNqhQlwCU3QMaGXcurthxm3BmXfFXDTcQ=; b=xJy1F5sJFOoITE5wSWHEVgKrXZ
	8nE485tGMcFkkQ+4Ug2Gr9t2Hk2WQf7yFHW36sq1QVfsuKRSZbcJSS8rj716l5FfFmJhBzeq0OC1O
	G+9mjUpmJy0o3pk60sHtOoPmw7iP+UEM6cS3B5WPDOk4gQj2YsHyVLeyGzuPhFBUghMyc9TheC64+
	sBmIjBy6snBUkqcnu4rA8XB6VqaiG0t4UUVHmLxpmetcseBFZ1Q4K2JHaHHl6NezPap49Zt9xAqc0
	Qhi2nagUr91pX8XQkIKSvqBYhHZPeF8CYhKf/+G+olVEsBmnCpcnmaRNM5cOdxKaF0HyMDWnZgWd2
	9+KXHN7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKh9-0000000CeuV-3MYJ;
	Wed, 09 Dec 2026 16:39:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKh7-0000000CetB-07jk
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 16:39:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7740544F24;
	Wed,  9 Dec 2026 16:39:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2171F00A15;
	Wed,  9 Dec 2026 16:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834344;
	bh=iiSJKfrG1iqSBFDxIWsJ1xHzao3rGxen7V2t2ghKB8I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hID4i8Cdzi1OoTLe6/Rgq6uNKQ2f2CAbXWu7ZgCZpIC+K+6mncVPD7SWCvfSaqa0s
	 FvYhR0bu1FyfSptckhet8Px/+o+VzI3eDupoqqchPPbGlle8Mbz4PTCpeFclXCM7eX
	 aAtLSIvT+rLybwLGwUPO6IXZ6CM6Np5hRd6kl4HnxYm1FmtbMGYMZvqXXAl5x3n4Sh
	 4YYGNdzZtKm8sQ5hdO9FxJtQO4W4CP5urytJmmV+gwA07aVXz8QZYIHYm5iCP4/aat
	 w0vG2Nk1vTUHzJdGCvSMujz7dUsI4vzft3qyEeeUl9uEujaU+JUHHhb37GDiaGbFrC
	 /5t2Wh83DbiDA==
Date: Wed, 9 Dec 2026 10:39:01 -0600
From: Rob Herring <robh@kernel.org>
To: Qiang Yu <qiang.yu@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/5] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add
 vdda-refgen and refgen supply properties
Message-ID: <20261209163901.GA3115511-robh@kernel.org>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-1-5ec36ece6dc6@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-1-5ec36ece6dc6@oss.qualcomm.com>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:28:34AM -0800, Qiang Yu wrote:
> From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> 
> QCS8300 and SA8775p PCIe PHYs require dedicated vdda-refgen0p9,
> vdda-refgen1p2 supplies for PHY and refgen supplies for QREF to provide a
> stable reference clock. Without these supplies, the PCIe PHYs cannot work
> properly. Mark them as required for the affected compatibles even though
> it breaks ABI.
> 
> vdda-refgen*-supply is required for all three QCS8300 and SA8775p PHY
> compatibles. refgen-supply is required for QCS8300 only, as a workaround
> for a hardware issue where QREF actually depends on refgen3 rather than
> refgen2 as documented, so the PHY driver votes for refgen3 directly via
> this supply.
> 
> Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
> ---
> This patch depends on
> [PATCH v3 1/6] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add qcs8300 16 GT/s PHY
> https://lore.kernel.org/all/20261114-monaco_ep-v3-1-7fe227cdfac0@oss.qualcomm.com/

Also, please ensure this patch is either merged with the .dts changes or 
after the .dts changes are in next. Otherwise, transcient warnings.

Or just don't make the supplies required. Presumably things worked 
to some extent without the supplies.

Rob

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
