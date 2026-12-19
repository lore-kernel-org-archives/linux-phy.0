Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99317606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 06:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nnzffgf/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InSVwOBL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dNDQ4RYldLnf+/pgtkie9tIE7/6gSK0eiYuWfUQHmPk=; b=nnzffgf/s4IlQmTgubpO+4whUX
	l7g9lGZGlofdpUAlvY9sB44oHZLSbMkP19YKKPV3EWh/dtqnuiUsY8B2tyXhdzbVGmPNLgfsIzvs2
	ZzWpbYnmzQMLC2BfUib2J/sNKoXmIacQTWkegk9EKI0a6Gd7nyApw0D91yBnG+qLiCgDTCTlgzjYs
	3SWlLSfUHbopGia2BgahVPLxncRDfVZdedhDT0mQqeuRbUE+SL6sPGPgVs/iDKBFZfs3ZNvT8SugH
	Rb4hTwepioO6KhHueuMv1z9n7AGxal8GnEa+v6YLjkREoT5Tlew2jIBhkNzIe7yOvUH2NL2muiR5W
	MY2nrFSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenzt-00000004E08-0kIg;
	Sat, 19 Dec 2026 06:32:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenzg-00000004Dzp-0MsE
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 06:32:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E9B64524F;
	Sat, 19 Dec 2026 06:32:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC54C1F000D9;
	Sat, 19 Dec 2026 06:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661955;
	bh=q8Ag+X2YJzCeyHf23CXrmUNHFntNcYR7pRoSdhYEobs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=InSVwOBL76eI586uqvwhQuHMwKuoEKsNqr4CJBzfwEpz+KkILPOtMDwW7xGQo0+iR
	 IEgMROI4GMgSOzeZhl0QmqYf8LZxV4ca2FzrNef+fKE2ch6TBi7vxjvs90i9E11EPJ
	 W+dkSZm4ZNOI01xzpCyk94hIU14LtWUlZgfsXbsssTvIEuOMDM3FNwovdY8freai9y
	 w3NqukM4Cs7EFWeOJ00KEkyCNhESKT97Gc2v0usy4gTVIir8OBHMZxWZe3SmsgM7ib
	 4f8b3NQP8nsU/ovppVEWmjm9Ql9mETFGJkav0VVYRoE5rIJw//fUtSfcUv92C32wrO
	 KGwq6bcrXcyQg==
Message-ID: <sashiko-outbox-279110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/7] usb: xhci: Add platform hooks around the host
 controller reset
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261219062115.3928958-10-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
 <20261219062115.3928958-10-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 06:32:34 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gdXNiOiB4aGNpOiB1bmZs
dXNoZWQgcG9zdGVkIENNRF9SRVNFVCB3cml0ZSBiZWZvcmUKICB4aGNpX3Jlc2V0X2Fzc2VydGVk
KCkKLS0KCmNvbW1pdCAxMDM1YmY4N2UyMjk5ODQ5ODM0ZGZjZmM3ZmFlZDNjMDE3YzM0YjI4CkF1
dGhvcjogVGhpbmggTmd1eWVuIDxUaGluaC5OZ3V5ZW5Ac3lub3BzeXMuY29tPgoKdXNiOiB4aGNp
OiBBZGQgcGxhdGZvcm0gaG9va3MgYXJvdW5kIHRoZSBob3N0IGNvbnRyb2xsZXIgcmVzZXQKClRo
aXMgY29tbWl0IGFkZHMgb3B0aW9uYWwgcmVzZXRfcHJlcGFyZSwgcmVzZXRfYXNzZXJ0ZWQsIGFu
ZCByZXNldF9kb25lCnBsYXRmb3JtIGhvb2tzIGFyb3VuZCBVU0JDTUQuSENSU1QgaW4geGhjaV9y
ZXNldCgpLCBhbmQgd2lyZXMgdGhlbSB1cCBmb3IKeGhjaS1wbGF0IGRyaXZlcnMgdmlhIHhoY2lf
cGxhdF9wcml2LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvaG9zdC94aGNpLmMgYi9kcml2
ZXJzL3VzYi9ob3N0L3hoY2kuYwo+IGluZGV4IDZhMjcxNmRlMGYxYjYuLjNlOTU0Yjk2MWJiZDkg
MTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy91c2IvaG9zdC94aGNpLmMKPiArKysgYi9kcml2ZXJzL3Vz
Yi9ob3N0L3hoY2kuYwo+IEBAIC0xOTgsMTEgKzE5OCwxNSBAQCBpbnQgeGhjaV9yZXNldChzdHJ1
Y3QgeGhjaV9oY2QgKnhoY2ksIHU2NCB0aW1lb3V0X3VzKQo+ICAJCXJldHVybiAtRUJVU1k7Cj4g
IAl9Cj4gIAo+ICsJeGhjaV9yZXNldF9wcmVwYXJlKHhoY2kpOwo+ICsKPiAgCXhoY2lfZGJnX3Ry
YWNlKHhoY2ksIHRyYWNlX3hoY2lfZGJnX2luaXQsICIvLyBSZXNldCB0aGUgSEMiKTsKPiAgCWNv
bW1hbmQgPSByZWFkbCgmeGhjaS0+b3BfcmVncy0+Y29tbWFuZCk7Cj4gIAljb21tYW5kIHw9IENN
RF9SRVNFVDsKPiAgCXdyaXRlbChjb21tYW5kLCAmeGhjaS0+b3BfcmVncy0+Y29tbWFuZCk7Cj4g
IAo+ICsJeGhjaV9yZXNldF9hc3NlcnRlZCh4aGNpKTsKCltTZXZlcml0eTogTWVkaXVtXQpEb2Vz
IHdyaXRlbChjb21tYW5kLCAmeGhjaS0+b3BfcmVncy0+Y29tbWFuZCkgbmVlZCBhIHJlYWRiYWNr
IGZsdXNoIGJlZm9yZQpjYWxsaW5nIHhoY2lfcmVzZXRfYXNzZXJ0ZWQoKT8KCk9uIGJ1c2VzIHdp
dGggcG9zdGVkIHdyaXRlcyAoc3VjaCBhcyBhcm02NCBEZXZpY2UtbkduUkUgbWFwcGluZ3MgdXNl
ZCBieQp4aGNpLXBsYXQsIHdoZXJlIHdyaXRlbCgpIGhhcyBubyBwb3N0LXdyaXRlIGJhcnJpZXIp
LCBkZWxheXMgb3Igd3JpdGVzIHRvIGEKc2VwYXJhdGUgcGh5IG9yIGNsb2NrIGJsb2NrIGluIHJl
c2V0X2Fzc2VydGVkKCkgYXJlIG5vdCBvcmRlcmVkIGFmdGVyCkNNRF9SRVNFVCByZWFjaGVzIHRo
ZSBjb250cm9sbGVyLgoKVGhhdCBjYW4gc2hvcnRlbiB0aGUgcG9zdC1yZXNldCBzZXR0bGUgd2lu
ZG93IG9yIGxldCBwaHkgY2xvY2sgcmVzdG9yYXRpb24Kb3ZlcnRha2UgdGhlIHJlc2V0IHdyaXRl
LCBkZWZlYXRpbmcgaGFyZHdhcmUgd29ya2Fyb3VuZHMgdGhhdCByZWx5IG9uCnJlc2V0X2Fzc2Vy
dGVkKCkgcnVubmluZyBhZnRlciByZXNldCBpcyBhc3NlcnRlZC4KCk9uIG5vbi1JbnRlbCBob3N0
cyAoc2luY2UgWEhDSV9JTlRFTF9IT1NUIG5lZWRzIGEgMSBtcyBkZWxheSBiZWZvcmUgcmVhZGlu
ZwpIQyByZWdpc3RlcnMpLCBhIGR1bW15IHJlYWRsKCZ4aGNpLT5vcF9yZWdzLT5jb21tYW5kKSB3
aGVuIHJlc2V0X2Fzc2VydGVkCmlzIHNldCB3b3VsZCBmbHVzaCB0aGUgcG9zdGVkIHdyaXRlLCBt
YXRjaGluZyB4aGNpX2VuYWJsZV9pbnRlcnJ1cHRlcigpLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxOTA2MjExNS4zOTI4OTU4
LTktcmRiYWJpZXJhQGdvb2dsZS5jb20/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlz
dApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
