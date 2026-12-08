Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B034D606A33C
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 05:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L4J9dVkQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYVxd7iU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lrwJB3dcQtusS4stRX04G/H1AiPdSnMjuVYvdccvY90=; b=L4J9dVkQOwa/g8N3Scf0JepAwc
	PgUHrF25zx7hhoysUG8aOc0a6f3KlG8lMl82ITdwvrqtZTxnbia3M2NlaaXr/Fu9WT7E13MzOKw7L
	6hpj438Qgj/6TPa445MV6Yk4cblEZZEkLRCFXzv+mQeQjS4rQaA2swoG2NfSAnp7cmNp2zruE7roC
	lpA7g5jq8YWHxTKXPITwmaaisffufuWWtrlzFZ1uQhb6mVtwIjbfivOtYrttuUKgygJ0KWHjgqIpc
	CdFUIq8v5fUo6zT1XwjmjSimZPqmQhw9bORd1TUm3RcSTadGkwXIuB77yI5ShRiVttjQQEiBPyakB
	q6lCrBNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanSi-00000008DHn-1r0S;
	Tue, 08 Dec 2026 05:10:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanSh-00000008DHf-0Fvl
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 05:09:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CD1F14177A;
	Tue,  8 Dec 2026 05:09:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591BD1F00936;
	Tue,  8 Dec 2026 05:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706598;
	bh=4IF40trvIdYxtmdCMv1D/dH89blxM/v8twTjepYllI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SYVxd7iU4ANaEqI0xHl9NxBKOWuE9VM1rNKipE1+nhv1lOdbMgpsTnyAhj+vQ5/2p
	 8tX0j8syx48N73qCUh18nP/zsfX9kv+Q0YZjIuqOltlO4BCKvHHxI3p/xukXhtEYql
	 L9s/d1CKPntuM37DaEKdUO+sO90qFAZB5nRtj61OtL+D7t2mxWhVrBVPHmDGVQi9ed
	 0VOnEuq6+uKIWHrH2I7BnWNFzLbqp6r/GibZJS9aVQ7DS0UJZE7JBpA7qM5C7/JN/U
	 znSOie7jKNe/09lZmL2mZVox/QGlq1Ddx1m2zZbSwQqlmlStm6o3Pudvo/LnzC+a0z
	 wjekATNRYCxOw==
Message-ID: <sashiko-outbox-255780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during
 host bus suspend
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:09:57 +0000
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogcWNvbTogY29t
Ym86IHFtcF9jb21ib19ydW50aW1lX3Jlc3VtZSgpIGZhaWxzIHRvIGNsZWFyCiAgZ2VucGQgaHdt
b2RlCi0gW01lZGl1bV0gcGh5OiBxY29tOiBjb21ibzogdG9nZ2xlX2dkc2MgZ2F0ZSBvbWl0cyBu
b3JkX3VzYjNkcHBoeV9jZmcKLS0KCmNvbW1pdCAwYjBkZjI1Y2Q1MTgzZDY5M2UzNDBiNzFjNWJm
NGM3N2E4NThkYTQ0CkF1dGhvcjogUHJhc2hhbnRoIEsgPHByYXNoYW50aC5rQG9zcy5xdWFsY29t
bS5jb20+CgpwaHk6IHFjb206IGNvbWJvOiBLZWVwIHRoZSBQSFkgR0RTQyBPTiBkdXJpbmcgaG9z
dCBidXMgc3VzcGVuZAoKVGhpcyBjb21taXQgYWRkcyBhIHRvZ2dsZV9nZHNjIGZsYWcgdG8gc3Ry
dWN0IHFtcF9waHlfY2ZnLCBlbmFibGVzIGl0IGZvcgpHbHltdXIsIGFuZCB1c2VzIGRldl9wbV9n
ZW5wZF9zZXRfaHdtb2RlKCkgaW4gcW1wX2NvbWJvX3J1bnRpbWVfc3VzcGVuZCgpCnRvIGtlZXAg
dGhlIFBIWSBHRFNDIGVuYWJsZWQgYWNyb3NzIHJ1bnRpbWUgc3VzcGVuZCB3aGlsZSBpbml0aWFs
aXplZC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1j
b21iby5jIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1wLWNvbWJvLmMKPiBpbmRl
eCBjNTYwYWNjY2U1ZWQ2Li5jZGJhNzQ5YzA2NDlhIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5
L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCj4gKysrIGIvZHJpdmVycy9waHkvcXVhbGNv
bW0vcGh5LXFjb20tcW1wLWNvbWJvLmMKClsgLi4uIF0KCj4gQEAgLTM0MzIsNiArMzQzNiw3IEBA
IHN0YXRpYyBjb25zdCBzdHJ1Y3QgcW1wX3BoeV9jZmcgZ2x5bXVyX3VzYjNkcHBoeV9jZmcgPSB7
Cj4gIAkubnVtX3Jlc2V0cwkJPSBBUlJBWV9TSVpFKG1zbTg5OTZfdXNiM3BoeV9yZXNldF9sKSwK
PiAgCS52cmVnX2xpc3QJCT0gcW1wX3BoeV92cmVnX3JlZmdlbiwKPiAgCS5udW1fdnJlZ3MJCT0g
QVJSQVlfU0laRShxbXBfcGh5X3ZyZWdfcmVmZ2VuKSwKPiArCS50b2dnbGVfZ2RzYwkJPSB0cnVl
LAo+ICB9Owo+ICAKPiAgc3RhdGljIGNvbnN0IHN0cnVjdCBxbXBfcGh5X2NmZyBub3JkX3VzYjNk
cHBoeV9jZmcgPSB7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIG5vcmRfdXNiM2RwcGh5X2Nm
ZyBhbHNvIHNldCB0b2dnbGVfZ2RzYywgb3IgY2FuIHRoZSBmbGFnIGJlCmRyb3BwZWQ/CgpDb21t
aXQgImNsazogcWNvbTogbmVnY2Mtbm9yZDogUmVnaXN0ZXIgc2V0X2h3bW9kZV9kZXYgY2FsbGJh
Y2sgZm9yIFVTQgpHRFNDcyIgcmVnaXN0ZXJlZCBnZHNjX3NldF9od19zdGF5X29uIGZvciBOb3Jk
J3MgVVNCIFBIWSBHRFNDcy4gIFdpdGgKdG9nZ2xlX2dkc2MgbGVmdCBmYWxzZSBvbiBub3JkX3Vz
YjNkcHBoeV9jZmcsIHFtcF9jb21ib19ydW50aW1lX3N1c3BlbmQoKQpuZXZlciBlbmFibGVzIGh3
bW9kZSwgc28gdGhvc2UgR0RTQ3MgcG93ZXIgb2ZmIGR1cmluZyBob3N0IGJ1cyBzdXNwZW5kLgoK
QmVjYXVzZSBkZXZfcG1fZ2VucGRfc2V0X2h3bW9kZSgpIGFscmVhZHkgcmV0dXJucyAtRU9QTk9U
U1VQUCB3aGVuCnNldF9od21vZGVfZGV2IGlzIG5vdCBpbXBsZW1lbnRlZCAoYW5kIHRoZSBmYWxz
ZSBjYWxsIGJlbG93IGlzIGFscmVhZHkKdW5ndWFyZGVkKSwgcmVtb3ZpbmcgdG9nZ2xlX2dkc2Mg
d291bGQgbWF0Y2ggdGhlIGNvbW1pdCBtZXNzYWdlIGFuZCBjb3Zlcgpib3RoIHBsYXRmb3Jtcy4K
Cj4gQEAgLTQ3MjMsMTYgKzQ3MjgsMjUgQEAgc3RhdGljIHZvaWQgcW1wX2NvbWJvX2Rpc2FibGVf
YXV0b25vbW91c19tb2RlKHN0cnVjdCBxbXBfY29tYm8gKnFtcCkKPiAgc3RhdGljIGludCBfX21h
eWJlX3VudXNlZCBxbXBfY29tYm9fcnVudGltZV9zdXNwZW5kKHN0cnVjdCBkZXZpY2UgKmRldikK
PiAgewo+ICAJc3RydWN0IHFtcF9jb21ibyAqcW1wID0gZGV2X2dldF9kcnZkYXRhKGRldik7Cj4g
Kwljb25zdCBzdHJ1Y3QgcW1wX3BoeV9jZmcgKmNmZyA9IHFtcC0+Y2ZnOwo+ICAKPiAgCWRldl92
ZGJnKGRldiwgIlN1c3BlbmRpbmcgUU1QIHBoeSwgbW9kZTolZFxuIiwgcW1wLT5waHlfbW9kZSk7
Cj4gIAo+ICAJZ3VhcmQobXV0ZXgpKCZxbXAtPnBoeV9tdXRleCk7Cj4gKwlkZXZfcG1fZ2VucGRf
c2V0X2h3bW9kZShkZXYsIGZhbHNlKTsKPiAgCj4gIAlpZiAoIXFtcC0+aW5pdF9jb3VudCkgewo+
ICAJCWRldl92ZGJnKGRldiwgIlBIWSBub3QgaW5pdGlhbGl6ZWQsIGJhaWxpbmcgb3V0XG4iKTsK
PiAgCQlyZXR1cm4gMDsKPiAgCX0KPiAgCj4gKwkvKgo+ICsJICogS2VlcCB0aGUgUEhZIEdEU0Mg
T04gZHVyaW5nIHN1c3BlbmQsIHNvIHRoYXQgcGh5IGNhbiByZXN1bWUKPiArCSAqIHdpdGhvdXQg
bG9zaW5nIGl0cyBzdGF0ZSBhZnRlciBob3N0IG1vZGUgYnVzIHN1c3BlbmQuCj4gKwkgKi8KPiAr
CWlmIChjZmctPnRvZ2dsZV9nZHNjKQo+ICsJCWRldl9wbV9nZW5wZF9zZXRfaHdtb2RlKGRldiwg
dHJ1ZSk7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIGRldl9wbV9nZW5wZF9zZXRfaHdtb2Rl
KGRldiwgZmFsc2UpIGJlIGNhbGxlZCBpbgpxbXBfY29tYm9fcnVudGltZV9yZXN1bWUoKSBpbnN0
ZWFkIG9mIGF0IHRoZSBzdGFydCBvZgpxbXBfY29tYm9fcnVudGltZV9zdXNwZW5kKCk/CgpMZWF2
aW5nIGh3X21vZGUgc2V0IGFjcm9zcyByZXN1bWUgbGVha3MgdGhlIFBIWSBHRFNDIHBvd2VyZWQg
b24gYWZ0ZXIKZHJpdmVyIHVuYmluZC4gIEJlY2F1c2UgcW1wX2NvbWJvX3Byb2JlKCkgY2FsbHMg
cG1fcnVudGltZV9mb3JiaWQoKSwgdGhlCmRldmljZSByZW1haW5zIGFjdGl2ZSBkdXJpbmcgdW5i
aW5kLCBzbyBnZW5wZF9kZXZfcG1fZGV0YWNoKCkgcnVucyB3aGlsZQpzYy0+aHdfc3RheV9vbiBp
cyBzdGlsbCB0cnVlIGFuZCBnZHNjX2Rpc2FibGUoKSBza2lwcyBwb3dlcmluZyBpdCBvZmYuCgpJ
ZiB0aGUgZHJpdmVyIGlzIGxhdGVyIHJlYm91bmQsIGdlbnBkX2FkZF9kZXZpY2UoKSByZXNldHMg
Y2FjaGVkCmdwZF9kYXRhLT5od19tb2RlIHRvIGZhbHNlIChhcyBnZXRfaHdtb2RlX2RldiBpcyBu
b3QgaW1wbGVtZW50ZWQpIHdoaWxlCnNjLT5od19zdGF5X29uIHJlbWFpbnMgdHJ1ZS4gIEZ1dHVy
ZSBpZGxlIHN1c3BlbmRzIHRoZW4gc2hvcnQtY2lyY3VpdCBpbgpkZXZfcG1fZ2VucGRfc2V0X2h3
bW9kZSgpIGFuZCBmYWlsIHRvIHR1cm4gdGhlIEdEU0Mgb2ZmLgoKQ2xlYXJpbmcgaHdtb2RlIGlu
IHFtcF9jb21ib19ydW50aW1lX3Jlc3VtZSgpIGFsc28gaGFuZGxlcwpnZW5wZF9zdG9wX2Rldigp
IHN1c3BlbmQgcm9sbGJhY2sgYW5kIGF2b2lkcyB0b2dnbGluZyBod21vZGUgZmFsc2UgdGhlbgp0
cnVlIG9uIGNvbnNlY3V0aXZlIGFjdGl2ZSBzdXNwZW5kcy4KCi0tIApTYXNoaWtvIEFJIHJldmll
dyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDgtdXNiLXBjaWUtZ2Rz
Yy1zdXNwZW5kLXYyLTAtOWQ5ZWYyZTQ4NDM0QG9zcy5xdWFsY29tbS5jb20/cGFydD03CgotLSAK
bGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
czovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
