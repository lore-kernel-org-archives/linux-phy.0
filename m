Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5518606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 14:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ua6/TQMw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvxj7l65
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i0l0e7nMZoFlvVf5DqvxY/GoPRR8SYwANIJnSEUhg5Y=; b=ua6/TQMwDdDF5+hNOjtmP68nXB
	4F5wrTP0r7t5q9+xfCZnK3OaMKq+NEhpP+CMQt2l1zF24WJ+v7eJqeze29/TuvkGd80/djBEcwIVR
	WFNN5UoongF0IHt5jd55ol3dCW31AMiIqUk8mMan1hl3OQRGTGX2Fia//l1c5e04t5RpSr7+W4ddA
	wM6kQGLMsY+rj4WbWoP4B54mwreuHSGjBk2QJVdipXk1pwPwSwusLLGPfnCWAeY/E/tc2YCuw3AmF
	zYBFngnyME5C8eeJXKZR/zUwuI6pAZYmrQRdJjnN+ZmrHWs8MXb73t335DArZEQWwITOG81uDNDM+
	3HYRf/FQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeK8-00000008HD9-2ETY;
	Mon, 21 Dec 2026 14:25:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeK7-00000008HCq-3GI3;
	Mon, 21 Dec 2026 14:25:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C01244623;
	Mon, 21 Dec 2026 14:25:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE841F000D9;
	Mon, 21 Dec 2026 14:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797863111;
	bh=AsNFX91Ta7GxF3UjuXlCPWCofdw/iBx+XnyJvigJEiM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dvxj7l65bq0zor3Pv8zcnT3IPv7i87eEc5JlLF2vLq2TrBkH24k9RJVGZoTwBFmt+
	 v+zp32bXhL8SDy5sZL3vgRQrwCSFecW5vL9ynEMDk7L1fyajI3zjIwkqjgiKbaALh4
	 EJrxI7x/t8c66CEC/MfrExZvlkYAylyV17++ZcnBnJtNbDoM2Cnxt66QPdLzWDrrCQ
	 ko3ZpRNKZNbeCjZeAjM8vOpWKqsVOUCoQsl/hHG98v7lLbBetl01kEZHvm2keR2Bkq
	 BNXYQxwY/vX8K00WLCGFNkJoJbWqFy8rcr5/09hIWvD7gioJjdNPfmY2ICs5fZSHs8
	 IkF4tLEhFAVmg==
Date: Mon, 21 Dec 2026 19:55:02 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Heiko Stuebner <heiko@sntech.de>, Niklas Cassel <cassel@kernel.org>, devicetree@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/3] Support using internal reference clk in SRNS mode
Message-ID: <ayk1gZbpOxBW6bpg@debian>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTEsIDIwMjYgYXQgMDQ6MDM6MDhQTSArMDgwMCwgU2hhd24gTGluIHdyb3Rl
Ogo+IAo+IE9uIFJLMzU4OCBhIFBDSWUzIFBIWSBwb3J0IHRha2VzIGl0cyByZWZlcmVuY2UgY2xv
Y2sgZWl0aGVyIGZyb20gdGhlCj4gZXh0ZXJuYWwgcmVmX3BhZF9jbGsgb3IgZnJvbSB0aGUgaW50
ZXJuYWwgcmVmX2FsdF9jbGsgZGVyaXZlZCBmcm9tIFBQTEwuCj4gSW4gc2VwYXJhdGUtcmVmZXJl
bmNlLWNsb2NrIChTUk5TKSBtb2RlLCBhbGxvdyBhIHBvcnQgdG8gc2VsZWN0IHRoZQo+IGludGVy
bmFsIHJlZl9hbHRfY2xrIGluc3RlYWQgb2YgdGhlIGV4dGVybmFsIHBhZCBjbG9jay4KPiAKCkNh
bid0IHlvdSByZXVzZSB0aGUgJ3JlZmNsay1tb2RlJyBwcm9wZXJ0eSBbMV0/IElmIFNSSVMvU1JO
UyBzZXR0aW5ncyBhcmUgbmVlZGVkCm9uIHRoZSBQSFkgbm9kZSBhbHNvLCB3ZSBjYW4gZGVmaW5l
IGl0IGluIGEgY29tbW9uIGJpbmRpbmcuCgotIE1hbmkKClsxXSBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9saW51eC1wY2kvMjAyNjEyMDYyMjI2MDYuMjkyMjM5OS05LWNhc3NlbEBrZXJuZWwub3Jn
LwoKLS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7g
r40KCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBo
eQo=
