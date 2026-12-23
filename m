Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE00606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 14:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BUa9IZmb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khF3tMLl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+3CCuhvybmx2kHJ9UjQARxn9YKxF9HxdALaO6IwaJJk=; b=BUa9IZmbAW2p8Mr1wq0xt6SMHC
	HZbO6S65SRHD0rRt8pEGSHT14SCzs5F+NUsqLAFUBJIfUB/IS8dCjLF2bNlVPYg3VBlz+MjpOPx8e
	oCZ2Q2McTF8jN925/n/yHMUazqEzRRMflrQrNS1Iaw3ikIhtr/tAMv6sb3aW7kGG8KhRi7ggmgg1q
	0zEAKdYV4XPCeqMIKSQtFqecz2/xek7nuJg+IR9JRfmpp/c0yv0M/6vG49TWYIyK/nFZaw9ks8tBf
	xoFRgh6+QEhmWYUlhdRNKhSaNcVTXxkIeTrUWGlsBQ5zdErwzrmJPaOygS1cL7Gu4WAR6Ppnd1jro
	4TvZ2pbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNGb-0000000Dd1O-0mv4;
	Wed, 23 Dec 2026 14:24:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNGZ-0000000Dd0m-2NqP;
	Wed, 23 Dec 2026 14:24:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B162060CF3;
	Wed, 23 Dec 2026 14:24:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C0F41F000DA;
	Wed, 23 Dec 2026 14:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035870;
	bh=fryjRJVYJMPZ56xzMXswzSYcxJQvIR00Iv9kR5yUZ3Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=khF3tMLlg/d+tldnpwZ+iM1BlXQFVz4O2rLo23y5imvKzLjxJXNZnVpBCEgPdbssv
	 Oj9fjHf9FhPr0U2MG7T5SzgVqXmTzrQzTVbFZRV1FZjYKLRwZjxn3ZYLvtzJN2UCPx
	 API3baOIdaJ1gofFvvXI28iLLYML0gcjGMyyBoqUcBLJP5Bld1dNpPNu4GUPLW7RbV
	 5XT7MFDfMYkYqyvy0d8sWswC5RaipX+3xDGre38mzum++nGbj8ACeFjVhrxUc+oQZc
	 B0RqgttxMDH4FKXWcXoQkTtqYyCtdtWHJs4Yi6H0jxMtkD6WWIrN1cCSaU+McGR/xA
	 TeIco4EGxak1A==
Date: Wed, 23 Dec 2026 19:54:03 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: "YCLU4@nuvoton.com" <YCLU4@nuvoton.com>
Cc: Joey Lu <a0987203069@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	"YCHuang3@nuvoton.com" <YCHuang3@nuvoton.com>, "SCHung@nuvoton.com" <SCHung@nuvoton.com>, 
	Hui-Ping Chen <hpchen0nvt@gmail.com>, "linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to
 dual-port with OTG support
Message-ID: <ayvZeBAuP8YbTeUm@debian>
References: <20261111073137.381966-1-a0987203069@gmail.com>
 <20261111073137.381966-5-a0987203069@gmail.com>
 <179578192017.13164.17032072234431650540.b4-reply@b4>
 <fc0f61f4-cad1-464b-9bea-b520e9cf7e2c@gmail.com>
 <SE1PPF99493944556A6A1577A88D5F10FD5F54E2@SE1PPF994939445.apcprd03.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <SE1PPF99493944556A6A1577A88D5F10FD5F54E2@SE1PPF994939445.apcprd03.prod.outlook.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDc6NDQ6MTFBTSArMDAwMCwgWUNMVTRAbnV2b3Rvbi5j
b20gd3JvdGU6Cj4gCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0KPiBGcm9tOiBKb2V5IEx1
IDxhMDk4NzIwMzA2OUBnbWFpbC5jb20+Cj4gU2VudDogTW9uZGF5LCBOb3ZlbWJlciAzMCwgMjAy
NiAxMDowMiBBTQo+IFRvOiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbmlAa2VybmVsLm9yZz4K
PiBDYzogVmlub2QgS291bCA8dmtvdWxAa2VybmVsLm9yZz47IE5laWwgQXJtc3Ryb25nIDxuZWls
LmFybXN0cm9uZ0BsaW5hcm8ub3JnPjsgUm9iIEhlcnJpbmcgPHJvYmhAa2VybmVsLm9yZz47IEty
enlzenRvZiBLb3psb3dza2kgPGtyemsrZHRAa2VybmVsLm9yZz47IENvbm9yIERvb2xleSA8Y29u
b3IrZHRAa2VybmVsLm9yZz47IEFybmQgQmVyZ21hbm4gPGFybmRAYXJuZGIuZGU+OyBDYXRhbGlu
IE1hcmluYXMgPGNhdGFsaW4ubWFyaW5hc0Bhcm0uY29tPjsgTVMxMCBZQ0h1YW5nMyA8WUNIdWFu
ZzNAbnV2b3Rvbi5jb20+OyBNUzEwIFNDSHVuZyA8U0NIdW5nQG51dm90b24uY29tPjsgSHVpLVBp
bmcgQ2hlbiA8aHBjaGVuMG52dEBnbWFpbC5jb20+OyBNUzEwIFlDTHU0IDxZQ0xVNEBudXZvdG9u
LmNvbT47IGxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnOyBkZXZpY2V0cmVlQHZnZXIua2Vy
bmVsLm9yZzsgbGludXgtYXJtLWtlcm5lbEBsaXN0cy5pbmZyYWRlYWQub3JnOyBsaW51eC1rZXJu
ZWxAdmdlci5rZXJuZWwub3JnCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2OSA0LzRdIHBoeTogbnV2
b3RvbjogcGh5LW1hMzVkMS11c2IyOiBleHRlbmQgdG8gZHVhbC1wb3J0IHdpdGggT1RHIHN1cHBv
cnQKPiAKPiBDQVVUSU9OIC0gRXh0ZXJuYWwgRW1haWw6IERvIG5vdCBjbGljayBsaW5rcyBvciBv
cGVuIGF0dGFjaG1lbnRzIHVubGVzcyB5b3UgYWNrbm93bGVkZ2UgdGhlIHNlbmRlciBhbmQgY29u
dGVudC4KPiAKPiAKPiBPbiAxMS8yNy8yMDI2IDg6MTggUE0sIE1hbml2YW5uYW4gU2FkaGFzaXZh
bSB3cm90ZToKPiA+IE9uIDIwMjYtMTEtMTEgMTU6MzEgKzA4MDAsIEpvZXkgTHUgd3JvdGU6Cj4g
Pj4gUEhZMCBhbmQgUEhZMSB1c2UgdGhlIHNhbWUgcG93ZXItb24vcmVzZXQgc2VxdWVuY2UgaW4g
VVNCUE1JU0NSLCB3aXRoCj4gPj4gUEhZMSBjb250cm9sIGJpdHMgc2hpZnRlZCAxNiBwb3NpdGlv
bnMgcmVsYXRpdmUgdG8gUEhZMC4gIEEgc2VwYXJhdGUKPiA+PiBkcml2ZXIgZm9yIFBIWTEgd291
bGQgZHVwbGljYXRlIHRoaXMgbG9naWMsIHNvIHRoZSBleGlzdGluZyBkcml2ZXIgaXMKPiA+PiBl
eHRlbmRlZCB0byBtYW5hZ2UgYm90aCBwb3J0cy4KPiA+Pgo+IAo+IC0tLS0tLS0tLS0tLS0tODwt
LS0tLS0tLS0tLS0tLS0tLQo+IAo+ID4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9udXZvdG9u
L3BoeS1tYTM1ZDEtdXNiMi5jCj4gPj4gYi9kcml2ZXJzL3BoeS9udXZvdG9uL3BoeS1tYTM1ZDEt
dXNiMi5jCj4gPj4gaW5kZXggMGI5OTc2ZmIxNWMxLi5iYzcwNjM1NmM0MzQgMTAwNjQ0Cj4gPj4g
LS0tIGEvZHJpdmVycy9waHkvbnV2b3Rvbi9waHktbWEzNWQxLXVzYjIuYwo+ID4+ICsrKyBiL2Ry
aXZlcnMvcGh5L251dm90b24vcGh5LW1hMzVkMS11c2IyLmMKPiA+PiBAQCAtMSw2ICsxLDEyIEBA
Cj4gPj4gICAvLyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMAo+ID4+ICAgLyoKPiA+
PiAtICogQ29weXJpZ2h0IChDKSAyMDI0IE51dm90b24gVGVjaG5vbG9neSBDb3JwLgo+ID4+ICsg
KiBOdXZvdG9uIE1BMzVEMSBVU0IgMi4wIFBIWSBkcml2ZXIKPiA+PiArICoKPiA+PiArICogU3Vw
cG9ydHMgUEhZMCAoVVNCMCBPVEcgcG9ydCwgc2hhcmVkIGJldHdlZW4gRFdDMiBnYWRnZXQgYW5k
Cj4gPj4gKyBFSENJMC9PSENJMCkKPiA+PiArICogYW5kIFBIWTEgKFVTQjEgaG9zdC1vbmx5IHBv
cnQsIHVzZWQgYnkgRUhDSTEvT0hDSTEpLiBUaGUgaGFyZHdhcmUKPiA+PiArIG11eCBvbgo+ID4+
ICsgKiBQSFkwIHN3aXRjaGVzIGF1dG9tYXRpY2FsbHkgdmlhIHRoZSBVU0IgSUQgcGluLgo+ID4+
ICsgKgo+ID4+ICsgKiBDb3B5cmlnaHQgKEMpIDIwMjQtMjAyNiBOdXZvdG9uIFRlY2hub2xvZ3kg
Q29ycC4KPiA+IEFyZSB5b3UgYWZmaWxpYXRlZCB3aXRoIE51dm90b24/IFlvdXIgZW1haWwgZG9l
c24ndCBzYXkgc28uIFNvIHlvdSBkbwo+ID4gbm90IGhhdmUgdGhlIGF1dGhvcml0eSB0byBjaGFu
Z2UgdGhlIGNvcHlyaWdodCAobm90IGV2ZW4gZXh0ZW5kIGl0KS4KPiBTb3JyeSBhYm91dCB0aGF0
LiBJJ2xsIHJlc3RvcmUgdGhlIG9yaWdpbmFsIGxpbmUgYW5kIGtlZXAgaXQgdW5jaGFuZ2VkLgo+
IAo+IEhpIE1hbmksCj4gWWVzLCBJJ20gYSBOdXZvdG9uIGVtcGxveWVlLCBhbmQgdGhpcyByZXBs
eSBpcyBzZW50IGZyb20gbXkgY29tcGFueSBhZGRyZXNzIHRvIHNob3cgdGhhdC4gSSBzdWJtaXR0
ZWQgdGhlIGVhcmxpZXIgdmVyc2lvbnMgZnJvbSBteSBwZXJzb25hbCBtYWlsIG9ubHkgYmVjYXVz
ZSB0aGUgY29tcGFueSBtYWlsIHNldHVwIGdvZXMgdGhyb3VnaCBhIHByb3h5LCB3aGljaCBpcyB1
bnJlbGlhYmxlIGZvciBzZW5kaW5nIHBhdGNoZXMuCj4gSSdsbCByZXN0b3JlIHRoZSBvcmlnaW5h
bCAiQ29weXJpZ2h0IChDKSAyMDI0IE51dm90b24gVGVjaG5vbG9neSBDb3JwLiIgbGluZSBpbiB2
MTAgYW5kIGxlYXZlIHRoZSBjb3B5cmlnaHQgdW50b3VjaGVkLgoKVGhhbmtzIQoKLSBNYW5pCgot
LSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoK
LS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
