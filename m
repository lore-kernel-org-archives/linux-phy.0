Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80D4606BEAF
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JBlyCH3G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5pLR86B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	MIME-Version:References:In-Reply-To:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GLSetIL1W8cRWGr7ICq/14OIx6cLwc/wgHc/xVcitj4=; b=JBlyCH3Ggg5K9RWJ5wl3TjDm9e
	QxNF4CUc+Mv5zjzqFB1SIdrA3PtDwspa6PMjULponM4Vmesn87040dYWfqtQO6oG42glZ0zspVKHA
	Knc1OpyFP9PcfWdCPTl1Qoh4kob+lY/rkDLcoPR3v1UhuuNaMv21iTPvefKsDLDjCK2GH9H/sNO1o
	S4tUnSeZ/vt7tdjnGaUpqgYkVLXzm7ByoRS590RDkW85qW8dCAKOrh7MoLc7KI+zfngWnVthJX22H
	GZyiqLOYEBjy0buMJQbXqvSg3p8VapW+T3DFcrSQcrKVCjSaEhuS4EDQflNSPOgqZlmDkQ/nFxxrt
	sBN8gOhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2RA-0000000B0Md-2D3w;
	Tue, 22 Dec 2026 16:10:04 +0000
Received: from mail-oo2-x09.google.com ([2607:f8b0:4864:31::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2R7-0000000B0Kw-2IBd
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 16:10:03 +0000
Received: by mail-oo2-x09.google.com with SMTP id 006d021491bc7-71bc47a6759so434389eaf.0
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 08:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955800; cv=none;
        d=google.com; s=arc-20260327;
        b=l9ShxzNquSwAGIQtP10onzrClNNVbBFgNQPa3pVTVeOsf8LDSZs4r66XjDSWjMw0KM
         b7AB5n91tK59o8egL4Hl083gfG2iyQATe8OnEX+T3fEWhFc2/IKvr+KhLpE3ZF8eJblN
         6L9BdNhvAiHRX5oB07gW9ac1WyBYzfJqgFG96GhmwEbq25gB9/l0QwpGpGVAY4d0APm1
         y2y8QJRhmqLgw8iVYoNk1XXvpZnZUBLXVJmRT0iPi9WX4GFhWdxxGtWjAyBFiIdAf5Y2
         3XBrq+/9Vjqxo1nVfSmxichxuwqzmUqLFz9By0+nbuLMgEMInqITX8dCj59Cn/QsXsq8
         tiMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        fh=VcHF3XdacCPmgtCIh9360J8pz9BD+yKpMwSM39qLfvg=;
        b=IA+NJRgFE/CnNbqSuNLOAodiIUhe4FsER19y6sol0GfN6b2gFfOohPhLXK0RyAseb6
         SoM3Qf4VIENbzCzxAu5P3MwEO6oQOgQ2mmVG8USwwwrPQlfZYSXuCr63xJl8Waa+iQM3
         4i9hfjIERKaiS/XOLonz24d2w/nc0JTy2NK04oYL9EW55h5USvqyAMEg1cY6zd3amNBQ
         Ef1zGY/J2E0nuTVCjGnRDMu92Q1ieMzqVOCGpI1ujSGcLP5nOF4oh7WGl0/H6IgJ75+j
         1z3C6/1DEFDmZ5tBD13FWQMJPkgED6O5c2YPVFSTl/PZU9sfeihlmeSogbtgFXJYuR94
         H6Gw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955800; x=1798560600; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        b=i5pLR86Btz+p0wAozY3FAzfdNmiKeR69mEgl4XD+/5wez67pRdYRx7CrR7z6laL/tp
         /OAaD74W8ZwZnsoXxBPNMVYisB6/6hzEKigsB5uUasNh8dt7Zp0wNch4uXx7c+inGCGZ
         6ZVSzgARZuLoj/C34fecFGUJYElxAMH19KFvKPxDYTgjYMHN5cJFBMfqnursoMIGYipE
         rQ4yuWGzEzgLCNQSf4mGMv95idh6B7ZTEpz6s5o4ia/MLjtEYmVQg3ZXAY/xyQS28bQm
         o4IftoSK9J1rDJG1b+VCYUVKQ9Er91cP1h7Wyzwzs6qzmGYWgGp8ATHDsCmpl/tZKnNz
         S1gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955800; x=1798560600;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        b=Mu75fNN8SWZL4T4/ciWJL/UxHqJX9TOGut3pUHKhqM6obiStloXANfzcKva1ytSElH
         dJ1zC3w3xedBCKpzTUnALl+ZqltlYKsVGJ1ZKqLRGeQ6PfzyH51ZDq6Nb2wSDTxCb68h
         1vd4mt4Q8DwukyhoHy3vTlGB7vJLsHIfSLSZHIihAWyWF1BlTpQChnhyL1FCdoU/iEW5
         A3j8wMIg4ZNLGZAaUbvNEKNCt3jc3rH09vLztgoSTPQpXrftSa1AU/fWSELNQKEC0+Ah
         BeFLeQ7G+hHJVK/C4svFKzmaZ/bsir3a318B6EopOBJ7XaRr0r4dhK4Nd6y0KBoxBQDI
         ekwQ==
X-Forwarded-Encrypted: i=1; AL+hErEINyQH0BP5t/UCdO8f3PrmHdbCEwRSaCCDztLBXW4YW8LUalZVm/5q7T/mUDiZI2+I58SwftfMbtA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFrPk4nQzpwcwvUppFH/rttD2iVQsHXAcKLZROnvVrHA2zc0dIg
	aTdn2uUGJDu2fhTNTPt8ynbdMRL3YpWLKpqcsSKd7siAjJegC1JOA7pt+w8HFU0wLVTvWcShCm4
	HpBSMAAWfsQKs3tE+5hmZttG3d/Ao+Mw=
X-Gm-Gg: AZFdTZfX8xKnhhA+xWG8RUWTjWPO0XJd6711YT9ITRh7s7QmTeWXOxeu+F5ZcgISX+W
	gtK2ff1QiMz1yoqxCZNj3Q7ZVscuL8FuIi30bqC5voGSfZ2qLONFXy2sncx//7LzafywQdDDTRz
	KgDlI/uFxJVCvfJfgZ51IBmKdlwhrAVWPS6Xfp1vFjoJyZSPYJyWzFhWu4dhR3RwypbLUsR2aoW
	6SgSowfT+0LyyDYiCJLPNZDd4yOYZTUlT/33RE8mPtANwzUQpqQM56+DyPihNZLnbwfs84FRqhR
	oN3iZGJvT9ZrN/XxAl3MogcdV0TtV2bCfghxK6jlsDEMZaTykiMIZySQD0emKnmeylpeV47amr4
	C6m2xCuHYlxj4/+gzxqcf5RS2xZ5tAo8u1ZtKFfybjRPpcYb44fcpARp07Q==
X-Received: by 2002:a05:6820:c0cc:10b0:733:37b6:8d01 with SMTP id
 006d021491bc7-73ac68683c1mr1402492eaf.66.1797955800408; Tue, 22 Dec 2026
 08:10:00 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:00 -0800
In-Reply-To: <20261221-educational-stirring-meerkat-a06aea@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com> <20261221-educational-stirring-meerkat-a06aea@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:00 -0800
X-Gm-Features: Aa3M54qVRkNcrMZ2_BqEtiU9VVUPSJ9pdHu7cbdOPTAl6Iv7RquY-EqL4WGoxmM
Message-ID: <CANiBRxcXOGJFZf8=NEG+PE0jk+2OKfND=h=0ogYN5iw9-coPHg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: krzk@kernel.org
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, 
	devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
	m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081002_344013_29EC0621 
X-CRM114-Status: UNSURE (   7.80  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

> Does it? Where?

I meant the downstream exynos7420.dtsi [1]. The EHCI, OHCI and USB2
PHY nodes all list gates 5020 through 5028. I should have cited the
file directly in reply to your question.

> Drop "(12 MHz on Exynos7420)"

I removed that parenthesis in v4.

> I have doubts these clocks really are inputs to this device.

I can't establish that from the downstream list. I also overstated
what the power sequence does. HOSTEHCICTRL is at offset 0x30 in the
PHY register window. Accessing it doesn't show that the PHY needs
the host controller's AHB, AHB-to-AXI or AXI upsizer clocks.

The upstream EHCI and OHCI drivers enable usbhost before powering
on the PHY and power off the PHY before gating usbhost on suspend.
That ordering is relevant to the 48 MHz host clock too. In my held
local draft I fixed the misleading <&host_aclk> example phandle to
<&phy_aclk>, and I'm holding the binding while checking actual
hardware clock-gating dependencies on the board (there is no public
Exynos7420 TRM). Once I have that evidence, would moving ahb,
ahb2axi, axius and usbhost onto the EHCI/OHCI bindings and drivers
be the direction you prefer before freezing any PHY ABI?

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L1127-L1155

Best regards,
Jiang Tianyou

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
