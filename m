Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456F0606A329
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 07:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gYDX/Plu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiEuG7uc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+j8dDsZ1FCXJUSLVzCMyn87NlGawVBm3/FP+KNOWziA=; b=gYDX/Pluwvd+TYf7bR8QAKqKUP
	bkA2RPf/hUt6p+YACgXrCE3PV+cI/5bbG8zePUlAUGhpIiLjvWVgjq6kYs5Nca0DqouNNnzyWfBiW
	Kzp2b7HcdFwMKN72Mfs6TiA+LS6iWEn7r8loxIIKCyn12/4OqJOcRQUSyybXxJ2P46lyGWMcj4BEP
	sD57o2+vA9O7JeK5jR0P9rZIm0YAswK50nSAMspQalxcTNXKhkqN9JNRlvAcLOcOkuDABXOk51p+Q
	LIZskN05Fj7iarFgtLXmx56Z9xqeYeGoaPrKvEg7JUVsj1JsPaCjqfrWnKYjgxxRmqlgjzxcK14LD
	sO0bbCkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5sY-0000000FxSm-49dR;
	Thu, 17 Dec 2026 07:26:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5sX-0000000FxSc-3fHV
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 07:26:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 08EC461FC4;
	Thu, 17 Dec 2026 07:26:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07E201F00936;
	Thu, 17 Dec 2026 07:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492376;
	bh=Jo3tVF8WrPJeI5qPASndsluTdHhN7GMucxTU5a8cvcA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UiEuG7ucXPPKq3uASBN8aNxsxNJz7dJX+CCu9DsRK/M+Il56KJYHE85GfGebPFJqw
	 BcrSJWv0tOjxT/4JrhqNSLDpyeJzmFEmdh7JXt7V8Pn0a54czYEA/7MhHskNsQBUsA
	 329mwv9D3DSVp1uJ2Wdn61pl3o+XfjbAbsHHE00l6F3pS/tGuvjaCaXmwqzcsri/MT
	 KJ1iwtKp5Y46UXiivK4joyme2FZyGDtgDI/v3hrgA9F4EzggUJPjxNh8eJ5yyGenxo
	 fP2tSSx9VQ9pZKAf/M0Ql4f04SAu9EyNob0OoHDU9u3HpJZeT80QNfy9C5k/UoHQai
	 xyor9J1CJQl1w==
Date: Thu, 17 Dec 2026 08:26:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
Subject: Re: [PATCH v2 2/8] dt-bindings: clock: qcom,gcc-msm8974: allow a
 power domain
Message-ID: <20261217-outstanding-amphibian-wrasse-8fb685@quoll>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-2-f0ecf46d43bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-msm8974-usb-hsic-v2-2-f0ecf46d43bb@oss.qualcomm.com>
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

On Tue, Dec 15, 2026 at 08:51:39PM +0200, Dmitry Baryshkov wrote:
> The GDSCs of this clock controller sit in the VDDCX power domain:
> consumers of the GDSCs express corner requirements (the HSIC USB
> controller requires nominal or above) that must be translated into
> CX votes. Allow describing the CX power domain on the clock
> controller so the GDSCs become its subdomains.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
