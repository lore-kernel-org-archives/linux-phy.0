Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A623A606A32E
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 10:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XueVXf6a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZDlJIpFd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eWZXrTAFe9cmuNChULX5FSfEAsjmO0U81IT8jNt4PrA=; b=XueVXf6aTmuh9N1lHxf+XO7I1M
	3w2AGBsIMHOfVINEyV4wcfvlORb2Z79IFRpzdxGXtpqUCqolT16iHQFXhqakjzJkdhvShMke38EHz
	DIL40OL6NSFhYBD5EIxcyLpXTdEv3c+lvBqsIo09i07dlfDp4DBs70Ss5p00ulPsZrCoxb1l35Pqd
	9iPnt5GNbVOMdlv/R9SkIdBdW7f0ch+LL1rOfV8R1wpcOLp8QSI5npgszNl3zur3NM7s9gNfXUoKx
	SFn3ewvzDNQt5wA2D4Qah/n/DYt2LhShSbEQhDlxo3Oa3ZYdoBptFZvoNk4QDyf5vyKq9lJ4w42zf
	Ft2MAOjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL03-00000007LrA-3i8R;
	Tue, 01 Dec 2026 10:22:19 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL00-00000007LpD-2yg1
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 10:22:14 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BCBBC20200B;
	Tue, 01 Dec 2026 11:22:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796120530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BimeyDv1DArUPWsgBsf+TIhnvCWcWzjUyG5SDzoK91A=;
	b=ZDlJIpFdImLsMiXtaIZq3BSzfzKnT/td8shy/aHQY7QwfgoPT+Jmn5lhnSVg/6gqjj4agJ
	4BY3nVXtlw97/LB3hWQVgbo8A2HiySCS7IjdksDYsSGhs/3lMJjnDKTAnbWEtr9PqBKsyA
	70mHw7WvKLq+cdX1SEBdJLxlyVBN4cv4J9ORKwOp7E+423Toag6bFUVxKQZJf2XIx5fr+E
	XN4c+SZX8EOubQVUDItA0lZcHywVAfURp1SyPuEMagJGD7GHyHtvKW6WhytHz8qZXExdmB
	OeR+LjlIyuo6Bt2GBdSoLA+3a67g3RBM8UQOxTqCwL9RfIkJR3oEeFa6e8tb7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796120530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BimeyDv1DArUPWsgBsf+TIhnvCWcWzjUyG5SDzoK91A=;
	b=cupblwxoSdKUDoLDWd8S55QK271ZQ81QLZ9QvSP9zqJZkQFSz7lXMycwqHQUmVCQr61pmA
	86/O9Ei5Xy9MsTrZLftZLD1ZxkWUa0moE8M+5J4rht86VcBymihJbryw4cXKPQsaf0lTHc
	UC73VPvaEmJLAk8T9c5H9vJ/qT1sjloygl6ldoZ59GF40tTGsJJW+Fooeoxy/mU4/Vd+rt
	KdiMGpX3cE8YnmdT2KNBAqVnyPbv5b0us61348ONvxAJL/PBxGlz9JIo1nl1izUuB0erXj
	XyicXCSr3ZSD7udWulJ3Dm87I1RsMJ8a3gNpYv840aFWy5TjhkDoRoeN8p1/7g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796120530; a=rsa-sha256;
	cv=none;
	b=T+/cMRc2lgqnz+Zj2sfCBU1JKJD424ZTTDjfkDseIID0+ksU0IfEwe08OGiCDG7hiu9T64
	CjtxWg/3XXwLplsO1m4GL1F6C/FXuVeKdZApWj3GGqBZpEe0pP0+ezMumkIIxP3lydVUYs
	vNteYiiok/fcC+mnhmKW/JX324AbDS1LME8jwFgEgqDdZInYxBzqkvTIQ5YQxtr/msuHDo
	YXIDcsNECQ50bawvG8y5ERu3bIlGcJu6z6+Sl+ZmVp5/WVGAYY79rCbQPgDjYIgipKssQw
	MkJbdEjtezKUnO6jAu+LnXJCVj9qWvgSQTBygRxJqURmEz72OHWaEcL2UxtggA==
Message-ID: <9ced310aaca0a27c526fe010a66a3e7e7ed87ab3.camel@pengutronix.de>
Subject: Re: [PATCH v5 2/2] phy: add a driver for T-Head TH1520 USB PHY
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski	
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Wei Fu
 <wefu@redhat.com>,  Drew Fustini <dfustini@tenstorrent.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, Drew Fustini
	 <fustini@kernel.org>, Manivannan Sadhasivam
	 <manivannan.sadhasivam@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:22:10 +0100
In-Reply-To: <20261130-b4-th1520-usb-phy-v5-2-230a05b7e5bf@iscas.ac.cn>
References: <20261130-b4-th1520-usb-phy-v5-0-230a05b7e5bf@iscas.ac.cn>
	 <20261130-b4-th1520-usb-phy-v5-2-230a05b7e5bf@iscas.ac.cn>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_022212_900652_FE172E34 
X-CRM114-Status: GOOD (  13.54  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mo, 2026-11-30 at 17:07 +0800, Icenowy Zheng wrote:
> The USB PHY on T-Head TH1520 SoC is a Synopsys USB 3.0 FemtoPHY, with
> some PHY parameters exported as another system controller along with it.
> 
> A few PHY parameters have unusable defaults. Add a driver that programs
> them before releasing the PHY from reset in addition to
> clock/reset/regulator management.
> 
> Reviewed-by: Drew Fustini <fustini@kernel.org>
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  drivers/phy/Kconfig                |   1 +
>  drivers/phy/Makefile               |   1 +
>  drivers/phy/thead/Kconfig          |  12 +++
>  drivers/phy/thead/Makefile         |   2 +
>  drivers/phy/thead/phy-th1520-usb.c | 176 +++++++++++++++++++++++++++++++++++++
>  5 files changed, 192 insertions(+)
> 
[...]
> diff --git a/drivers/phy/thead/Kconfig b/drivers/phy/thead/Kconfig
> new file mode 100644
> index 0000000000000..ba0ceac54c1b0
> --- /dev/null
> +++ b/drivers/phy/thead/Kconfig
> @@ -0,0 +1,12 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +config PHY_TH1520_USB
> +	tristate "USB PHY driver for T-Head TH1520 SoC"
> +	depends on ARCH_THEAD || COMPILE_TEST
> +	depends on COMMON_CLK
> +	depends on HAS_IOMEM
> +	depends on OF
> +	depends on RESET_CONTROLLER

Drop this, only reset controller drivers need to depend on
RESET_CONTROLLER.

regards
Philipp

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
