Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA8A606A32F
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 11:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GJgwQSnI;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=Rfuus9W0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2Ntkinhy7Wwuz5jWaCpykUHV2ezesudkY9O7eCNDizg=; b=GJgwQSnIdQ1eV4PetnkSni8cjz
	e2uYkE1a0PTuhVwwCiGc0XYt0DlIglRm+VLVD+fpTCT9GmiA4rRo9LKsVckcpcbWd7HVOkbWRbaC5
	1bfcrACMyUJ1Wkn5xJljSslTnz/Q9YrQdVbwDW9JWWkPZJ5vVNmExuunK+EXzSUPGHQAw+itjtVI3
	2mbCIasSgrFL73gv/UA5VTmPE1AjzMfue/VZyLI5SWT5jF/bs0o6GiMH2rDgeVGckJisurFTjV6Tl
	mG/g/rE6PRYeZNM5paxjMuDkFAAbAcBcOwE41LADcnpAXcjWxFuYKUr3bIhQs2AiP9CjhNUXVZpdT
	g1TPzZAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLjh-00000007W5r-2xpK;
	Tue, 01 Dec 2026 11:09:26 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLjc-00000007W4I-1neU
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 11:09:24 +0000
Received: from francesco-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch [83.173.201.248])
	by mail11.truemail.it (Postfix) with ESMTPA id 1148C1FB26;
	Tue,  1 Dec 2026 12:09:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796123353;
	bh=fvNChe0O9dnhxErJpCZs6HdRDrPjOfNrrHrMJsDC3Iw=; h=From:To:Subject;
	b=Rfuus9W0ATXgdFgf0nAgmSFneNunCYMEb0Gj2izwWlOpFl923UTuBcVD8eOMpjkrR
	 YIaikxQSxQQgUXp/v6iybjnkzrGp9LqlYwTl1JlTFEWYwQgFqFoviJXh9c2qk8IerI
	 5RY0ahw8I6jr6UKLFbWV1dBrGPt18DF0Ios8Cl1X0li41tn17bXKNFC51WdXjWesHx
	 O8NDpOxepoRb3N5VCYfzTrn/jPott5KLUcr/19TCXPJm2XmPmjk90KLAJvkbRIP+38
	 thiYsuHgTcJSERg0r3zF5YN4lI+lWiEVXFHtUqE2yb89qjRbSTDCTyiY2MUDi74GAW
	 0F/VbnhM0n56A==
Date: Tue, 1 Dec 2026 12:09:09 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Leonardo Costa <leoreis.costa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Chintan Vankar <c-vankar@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Nora Schiffer <nora.schiffer@ew.tq-group.com>,
	Matheus Barbosa <matheus.barbosa@toradex.com>,
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
Subject: Re: [PATCH net-next 0/5] net: ethernet: ti: am65-cpsw: Add
 10GBASE-R/XFI support for J784S4
Message-ID: <20261201110909.GA305412@francesco-nb>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_030921_374815_D35A01D8 
X-CRM114-Status: GOOD (  19.22  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDg6MDI6NDJBTSAtMDMwMCwgTGVvbmFyZG8gQ29zdGEg
d3JvdGU6Cj4gVGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBzdXBwb3J0IGZvciB0aGUgMTBHQkFTRS1S
IG5ldHdvcmsgcHJvdG9jb2wgb3Zlcgo+IFhGSSBmb3IgdGhlIFRJIEo3ODRTNCBTb0MgZmFtaWx5
LiBUaGUgSjc4NFM0IGhhcyBhIENQU1c5RyB3aXRoIHN1cHBvcnQKPiBmb3IgVVNYR01JSS9YRkkg
b24gcG9ydHMgMSBhbmQgMi4KPiAKPiBUaGUgcGF0Y2hlcyBpbnRyb2R1Y2UgdGhlIGZvbGxvd2lu
ZyBjaGFuZ2VzOgo+IAo+ICAtIFBhdGNoIDE6IE1ha2UgcGh5LWdtaWktc2VsIGFjY2VwdCAxMEdC
QVNFLVIgdXNpbmcgdGhlIHNoYXJlZAo+ICAgIFVTWEdNSUkvWEZJIGVuY29kaW5nLCBhbmQgZW5h
YmxlIGl0IGZvciBKNzg0UzQuCj4gCj4gIC0gUGF0Y2ggMjogQWR2ZXJ0aXNlIGFzeW1tZXRyaWMg
cGF1c2Ugc3VwcG9ydCBmb3IgdGhlIENQU1cgTUFDLCB0aGlzCj4gICAgYXBwbGllcyB0byBhbGwg
Q1BTVyBpbnN0YW5jZXMsIGFuZCBhbGxvd3MgcGh5bGluayB0byBicmluZyB1cCBhIGxpbmsKPiAg
ICB3aGVuIHRoZSBQSFkgaXMgY29ubmVjdGVkIHRvIGEgbG93ZXItc3BlZWQgbGluayBwYXJ0bmVy
Lgo+IAo+ICAtIFBhdGNoZXMgM+KAkzQ6IEFkZCBzdXBwb3J0IGZvciAxMEdCQVNFLVIgb24gdGhl
IENQU1cgZHJpdmVyIGFuZCBhZGQgYQo+ICAgIFBDUyBmb3IgMTBHQkFTRS1SIHBvcnRzLCBzbyB0
aGF0IHBoeWxpbmsgY2FuIGJyaW5nIHVwIGEgbGluayB3aGVuCj4gICAgcnVubmluZyBpbiBpbi1i
YW5kIG1vZGUuIFRoZSBVU1hHTUlJIHBvcnRpb24gb2YgdGhlIGNvZGUgaXMgbGVmdAo+ICAgIHVu
Y2hhbmdlZC4KPiAKPiAgLSBQYXRjaCA1OiBFbmFibGUgMTBHQkFTRS1SIGZvciB0aGUgSjc4NFM0
Lgo+IAo+IFBhdGNoIDEgdG91Y2hlcyB0aGUgVEkgZ21paS1zZWwgUEhZIGRyaXZlciwgd2hpbGUg
dGhlIHJlc3Qgb2YgdGhlIHNlcmllcwo+IGlzIGZvciBuZXRkZXYuIFZpbm9kLCBpZiB5b3UgYWNr
IHRoZSBmaXJzdCBwYXRjaCwgY291bGQgaXQgZ28gdGhyb3VnaAo+IHRoZSBuZXQtbmV4dCB0cmVl
IHRvIHNpbXBsaWZ5IHRoZSBtZXJnZSBwcm9jZXNzPwo+IAo+IFRoaXMgc2VyaWVzIHdhcyB0ZXN0
ZWQgb24gYSBUb3JhZGV4IEFxdWlsYSBBTTY5IG1hdGVkIHdpdGggdGhlIExvdHVzCj4gQ2Fycmll
ciBCb2FyZC4gVGhlIExvdHVzIENhcnJpZXIgQm9hcmQgaGFzIGFuIFNGUCsgY2FnZSB0aGF0IGNv
bm5lY3RzIHRvCj4gdGhlIEo3ODRTNCBDUFNXIHBvcnQgMiwgb24gU0VSREVTMiBsYW5lwqAzLiBB
biBTRlAtMTBHLVQgY29wcGVyIG1vZHVsZQo+IChBUVIxMTNDIFBIWSkgd2FzIHBsdWdnZWQgaW50
byB0aGUgY2FnZSwgYW5kIGNvbm5lY3RlZCB0byBhIDEwR2JpdC9zIGxpbmsKPiBwYXJ0bmVyLgo+
IAo+IFRoZSBEZXZpY2UgVHJlZSBmb3IgdGhlIExvdHVzIENhcnJpZXIgQm9hcmQgd2l0aCB0aGUg
QXF1aWxhIEFNNjkgd2lsbAo+IGZvbGxvdyBpbiBhIGxhdGVyIHBhdGNoIHNlcmllcyB0byB0aGUg
VEkgdHJlZS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBMZW9uYXJkbyBDb3N0YSA8bGVvbmFyZG8uY29z
dGFAdG9yYWRleC5jb20+CgpGb3IgdGhlIHdob2xlIHNlcmllcwoKUmV2aWV3ZWQtYnk6IEZyYW5j
ZXNjbyBEb2xjaW5pIDxmcmFuY2VzY28uZG9sY2luaUB0b3JhZGV4LmNvbT4KCgotLSAKbGludXgt
cGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
