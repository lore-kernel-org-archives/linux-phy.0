Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53AF606A682
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 09:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HyWzQn+F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=rnTh8M//
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h7eIJ6RTAFyPeacq7uWLJVNCvmZNNWfIm544Xai/Rk0=; b=HyWzQn+FD1R7kYgnm6xv84Zv25
	eohUTxYRlu+m9iR3QrS6kSmBOZ8EcMCnIj5V0xV68MAPCcRxiNsfgFv5zfrD8TtS790KGnk8gkcHT
	oCynIzTMDiI/PBrZUrIzvAocPHO9nn2yEYCyfSGGbwd30uMCLUpW1W1ADlzwCO+55vRaTqxNMRFgr
	NCg0h7Tj9hngtVoIxjWPLBzwy68fXTy6IARgu6BxJWUxolQy4kfgWU6yojB8hxWXdRqogK+FAGMQc
	EDUBRq3vJXB5Lx+e4Clxn9mGoxK/jXase9/1DueTjAdvk1HkbtbGLKlDcsCjGABYmeL1RRCxddC5H
	SAHm5Fdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxNf-00000000KQ2-2FUH;
	Fri, 11 Dec 2026 09:57:35 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxNY-00000000KOT-11d6;
	Fri, 11 Dec 2026 09:57:29 +0000
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 24BEF407A6;
	Fri, 11 Dec 2026 20:57:22 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796983042;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=jBGJtWZGThhsaBRy6aPJCn+aL8V1IVzlF2lXGgpGHyg=;
	b=rnTh8M//5FHm3WDLSBkX2hth9OrwQMTARzkc5xq7Gw9a71ScmPWwo6+4ubv0Es1uydF/Uq
	f0OSJcGUNRH70dlIpA5W+bpWbHtJ49TgyIApb6REOyRzPY3UAy8S2y0aAPIJuztlnDqI85
	6xqaEJa04oOiYWVtUL5dXLUTFrxjW9eGSq68sDcEhxR3eMaWlFImj81sQ/0fw9nWvazZOm
	bywDt2G2+aNGvw4Q4anAeQ4nqbclPXPYcyCC3Qc20P5jP//zNclhDwd4BbZS7YIzO4rLuL
	3KxZmU5B/5BftB1rCNGZJ8+qUUoaSeyVBLgFYODKaTuA6QNUOocix2WJF8gm7g==
Message-ID: <fb8593014bf0788ca6d27fe056a1583a4e5bd12f.camel@d-silva.org>
Subject: Re: [PATCH v2 2/9] phy: allwinner: Add Allwinner A733 Cadence Combo
 PHY driver
From: Alastair D'Silva <alastair@d-silva.org>
To: Jernej =?UTF-8?Q?=C5=A0krabec?= <jernej.skrabec@gmail.com>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof
 =?UTF-8?Q?Wilczy=C5=84ski?=	 <kwilczynski@kernel.org>, Manivannan
 Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Vinod
 Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,  Samuel Holland
 <samuel@sholland.org>, Lee Jones <lee@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Liam Girdwood
 <lgirdwood@gmail.com>,  Mark Brown <broonie@kernel.org>, Enzo Adriano
 <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 20:57:21 +1100
In-Reply-To: <OA4p68yPQAmPSl3Nd8Jg0Q@gmail.com>
References: <20261130052450.177136-1-alastair@d-silva.org>
	 <20261130052450.177136-3-alastair@d-silva.org>
	 <OA4p68yPQAmPSl3Nd8Jg0Q@gmail.com>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_015728_453609_7ED5B878 
X-CRM114-Status: UNSURE (   8.75  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyMDI2LTEyLTEwIGF0IDIwOjI3ICswMTAwLCBKZXJuZWogxaBrcmFiZWMgd3JvdGU6
Cj4gSGkgQWxhc3RhaXIsCj4gCj4gRG5lIHBvbmVkZWxqZWssIDMwLiBub3ZlbWJlciAyMDI2IG9i
IDA2OjI0OjQzIFNyZWRuamVldnJvcHNraSBzdGFuZGFyZG5pIMSNYXMgamUgQWxhc3RhaXIgRCdT
aWx2YQo+IG5hcGlzYWwoYSk6Cj4gPiBBZGQgYSBnZW5lcmljIFBIWSBkcml2ZXIgZm9yIHRoZSBB
bGx3aW5uZXIgQTczMyAoc3VuNjBpKSBDYWRlbmNlIENvbWJvCj4gPiBQSFkgaW4gUENJZSBHZW4z
IG1vZGUuCj4gCj4gdGhhbmtzIGZvciB3b3JraW5nIG9uIHRoaXMuIEJlZm9yZSBnb2luZyBpbnRv
IGRldGFpbHMsIHR3byBhcmNoaXRlY3R1cmFsCj4gcG9pbnRzLiBUaGV5IGFsc28gYXBwbHkgdG8g
dGhlIGNvbWJvcGh5MCBwYXJ0IG9mIHlvdXIgVVNCMyBzZXJpZXMuCj4gCgpIaSBKZXJuZWosCgpU
aGFua3MgZm9yIHRoZSBkZXRhaWxlZCByZXZpZXcgYW5kIGZvciBzaGFyaW5nIHlvdXIgYTczMy1z
ZXJkZXMgYnJhbmNoLgoKUmV1c2luZyBwaHktY2FkZW5jZS10b3JyZW50LmMgd2l0aCBhIHNpbmds
ZSBhbGx3aW5uZXIsc3VuNjBpLWE3MzMtc2VyZGVzCmdsdWUgZHJpdmVyIG1ha2VzIG11Y2ggbW9y
ZSBzZW5zZSwgYW5kIHJlc29sdmVzIFJvYidzIHN5c2NvbiBmZWVkYmFjay4KCk9uIHlvdXIgdHdv
IG9wZW4gcXVlc3Rpb25zOgotIFBvd2VyIGRvbWFpbjogSW4gbXkgdGVzdGluZyBvbiBPcmFuZ2Ug
UGkgNCBQcm8sIHBsYWNpbmcgUERfUENJRSBvbgogIGNvbWIxIGFuZCBwY2llIChhbmQgbm9uZSBv
biBzZXJkZXMpIHdvcmtzIG9uIGJvdGggY29sZCBhbmQgd2FybSBib290LgotIFVTQjMgUElQRSBy
b3V0aW5nOiAweDYxMDAvMHg2MTA0IGFyZSBpbmRlZWQgdXNlZCBieSBjb21iMCBpbiBvdXIgVVNC
MwogIGJyaW5ndXAsIHNvIGtlZXBpbmcgYm90aCBQSFlzIHVuZGVyIG9uZSBTZXJEZXMgbm9kZSBh
dm9pZHMgbG9jawogIHNwbGl0dGluZy4KCkkgcGxhbiB0byByZXdvcmsgdGhpcyBzZXJpZXMgb250
byB5b3VyIFRvcnJlbnQvU2VyRGVzIHN0cnVjdHVyZSBhcyBhbiBSRkMKdjMgYWdhaW5zdCBjdXJy
ZW50IG1haW5saW5lIHBoeS1jYWRlbmNlLXRvcnJlbnQsIGFuZCByZWJhc2Ugb25jZQpwaHktY2Fk
ZW5jZS10b3JyZW50LW5nIGxhbmRzLgoKQ2hlZXJzLAoKLS0gCkFsYXN0YWlyIEQnU2lsdmEKCi0t
IApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
