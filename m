Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E87606A325
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kx9T66UK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ndiGsieR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DSTt7+a9afi2m58B6/DTkDnbJb7nygZGTH8jvpiF49g=; b=Kx9T66UK6vAfJxxx9SdfQnq4Fv
	n0I/cMD/Qm9yfm/nwcLVhRPrGYsfI1rrgtHz1o8v71HGK8OM+g7igW/8nQs1J7NZl1cyO8XnbKRcv
	3gFJqcXvyJEgsRDzJw4qYxZ0BfTWrlduNV4+W/U7sWZp7OaExRYytaKagKi/qFvrqm/vAnTmx94oP
	ujjji//Ps7XF3Fu6+C+6nZTjdNj74D2hLPnP5gJm4oI26Ecra2SNpoIFkkKGhUMyPto4yBOKscvxy
	Uo/+QZ5jJw9VFzRYC5dfTV5/JoUpFlJOInsKAEpedeXZYk7AKQf+tX+SpL8Lm9kR9WouhqSA/qByK
	eYu8lObA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxhD-00000000Ohj-1y8U;
	Fri, 11 Dec 2026 10:17:47 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxh9-00000000OgY-3hFU;
	Fri, 11 Dec 2026 10:17:45 +0000
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 50B064015B;
	Fri, 11 Dec 2026 21:17:38 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796984258;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=APSi5G7ZXjrleO3Q5Sjb4lKLyPPmuj1RI3LMdwJTplM=;
	b=ndiGsieRlLiQP0edi/6kLDcRCo8mGmxUXm2f7PU/xkhkMHnS3keWsgGu+mAlP+T9G80azK
	EE1wyjVjYeGqzT84UU+v6jQGyo3Q5+zt7ZL0XorcjSjknk5sXzINWko7CkyZAlX+SzbFji
	iMLanbIukQ/Tx3wH43a/TQhKOjKyvxF2pRf1Uvpe1HkXNUKa7Q0aqRWhDmK/ty53ZEL8Ex
	g1xtrwBY0d2+Dbpa90psnSkriWe2ea972fpLSZw25VA65lgLRfZpixYj/xkI/Z0+DASUTa
	lytaH82aw3tpbGbxxtAZBiz0fzT7Z648iUpuls41x93b3/xu09fOetlqulDRUw==
Message-ID: <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0
 host nodes
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,  Manivannan Sadhasivam	 <mani@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman	
 <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland	 <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Andre Przywara	 <andre.przywara@arm.com>, Daniel Golle
 <daniel@makrotopia.org>, Enzo Adriano	 <enzo.adriano.code@gmail.com>,
 linux-phy@lists.infradead.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-sunxi@lists.linux.dev,
 linux-usb@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 21:17:38 +1100
In-Reply-To: <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261130011623.3475209-1-alastair@d-silva.org>
	 <20261130011623.3475209-6-alastair@d-silva.org>
	 <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_021744_069406_B83946D7 
X-CRM114-Status: GOOD (  14.98  )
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

T24gVGh1LCAyMDI2LTEyLTEwIGF0IDA4OjE1IC0wMzAwLCBWaW5pY2l1cyBQZWRyb3NhIHdyb3Rl
Ogo+IEhpIEFsYXN0YWlyLAo+IAo+IE9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDEyOjE2OjE5UE0g
KzExMDAsIEFsYXN0YWlyIEQnU2lsdmEgd3JvdGU6Cj4gPiArIHVzYnBoeTogcGh5QDQxMDA0MDAg
ewo+ID4gKyBjb21wYXRpYmxlID0gImFsbHdpbm5lcixzdW42MGktYTczMy11c2ItcGh5IjsKPiAK
PiBBcyBJIHNhaWQgaW4gbXkgcmVwbHkgdG8gS3J6eXN6dG9mLCBJJ3ZlIHByZXBhcmVkIGEgdjQg
b2YgdGhlCj4gYmluZGluZyB3aXRob3V0IHRoZSBEMSBmYWxsYmFjay4gVGhpcyBjb21wYXRpYmxl
IGlzIGFscmVhZHkgd2hhdCBpdAo+IG5lZWRzLCBzbyBwbGVhc2UgZG9uJ3QgYWRkIHRoZSBmYWxs
YmFjayBJIGFza2VkIGZvciBlYXJsaWVyLiBUaGUKPiB0aHJlZSBjbG9ja3MgYXJlIGZpbmUgYXMg
dGhleSBhcmUuCj4gCj4gSSBjaGVja2VkIHRoZSBBN1ogYW5kIEE3UyBEVEJzIGFnYWluc3QgdGhl
IHJldmlzZWQgVVNCIFBIWSBiaW5kaW5nLAo+IG9uIHRvcCBvZiBFbnpvJ3MgQTczMyB0cmVlIGFu
ZCB5b3VyIDUvOSwgYW5kIGJvdGggcGFzcyBkdGJzX2NoZWNrLgo+IFRoaXMgd2FzIGEgaG9zdCBj
aGVjayBvbmx5Lgo+IAo+IFRoZSBidXMgY2xvY2sgcGFydCBvZiB0aGUgYmluZGluZyBmb2xsb3dz
IHlvdXIgMS85IGFuZCBpcwo+IHVuY2hhbmdlZCwgc28gSSd2ZSBrZXB0IHlvdXIgQ28tZGV2ZWxv
cGVkLWJ5IGFuZCBTaWduZWQtb2ZmLWJ5Lgo+IAo+IFNlcGFyYXRlbHksIGR0YyB3YXJucyBhYm91
dCB0aGUgZm91ciBFSENJL09IQ0kgbm9kZXMgd2hlbiBidWlsZGluZwo+IHRoZSBEVEJzOgo+IAo+
ID4gKyBpbnRlcnJ1cHRzID0gPEdJQ19TUEkgMTU3IElSUV9UWVBFX0xFVkVMX0hJR0ggMD47Cj4g
Cj4gwqDCoMKgIFdhcm5pbmcgKGludGVycnVwdHNfcHJvcGVydHkpOiBzaXplIGlzICgxNiksIGV4
cGVjdGVkIG11bHRpcGxlIG9mIDEyCj4gCj4gVGhleSBoYXZlIGZvdXIgaW50ZXJydXB0IGNlbGxz
LCB3aGlsZSB0aGUgR0lDIGhhcwo+ICNpbnRlcnJ1cHQtY2VsbHMgPSA8Mz4uIENvdWxkIHlvdSBj
aGVjayB0aGVtPwo+IAo+IFRoYW5rcywKPiBWaW5pY2l1cwoKSGkgVmluaWNpdXMsCgpUaGFua3Ms
IEkgaGF2ZSByZWJhc2VkIHYzIG9udG8geW91ciB2NCBQSFkgc2VyaWVzIGFuZCBrZXB0IHRoZQpz
dGFuZGFsb25lICJhbGx3aW5uZXIsc3VuNjBpLWE3MzMtdXNiLXBoeSIgY29tcGF0aWJsZSB3aXRo
IHRoZSB0aHJlZQpjbG9ja3MuCgpPbiB0aGUgaW50ZXJydXB0IGNlbGxzIHdhcm5pbmc6IEVuem8n
cyB2NyBBNzMzIGR0c2kgWzFdIHNldHMKI2ludGVycnVwdC1jZWxscyA9IDw0PiBvbiB0aGUgR0lD
djMgbm9kZSBhbmQgdXNlcyBmb3VyIGNlbGxzCig8R0lDX1NQSSAuLi4gSVJRX1RZUEVfTEVWRUxf
SElHSCAwPikgZm9yIGFsbCBwZXJpcGhlcmFscy4gWW91IG1heSBoYXZlCnRlc3RlZCBhZ2FpbnN0
IGFuIGVhcmxpZXIgcmV2aXNpb24gb2YgRW56bydzIHRyZWUgdGhhdCB1c2VkIHRocmVlIGNlbGxz
LgpCdWlsZGluZyBhbGwgZm91ciBBNzMzIERUQnMgYWdhaW5zdCBFbnpvJ3Mgdjcgd2l0aCBDSEVD
S19EVEJTPXkgcGFzc2VzCndpdGggbm8gd2FybmluZ3MuCgpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcvci8yMDI2MTIwMy1hNzMzLWN1YmllLWE3cy1kdC12Ny0yQGdtYWlsLmNvbQoKCkNoZWVy
cywKCi0tIApBbGFzdGFpciBEJ1NpbHZhCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51
eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1waHkK
