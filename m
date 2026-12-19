Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D788A606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 06:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=shMp5jJB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOTTFQ77
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fPl/iH4Ch0Br4lFJ9iEXVH3by7nelM80/VztxbXiop0=; b=shMp5jJBoG3IG1iFpk9Hg97uld
	hZ3yC9Z3N47FWMuhiA+66RCHZDBZiTKThx3/o/V0OrBioLg/0aNXvjvpaKlv4wAo6kdYU31/yDVm5
	Dbr1j3zIRdHJpvOA1I8hJxtjjpNn8ykJ9vEHRz0mUR3gvgb6Bkxss6e80DBrCPx8msKV0g8VV/6tB
	jgJYMKNEz4Rfi3rJ8GiqljeLsqFZvMscyKSa0gaD89QcsQwjH9gHw8Z4cV9Ttyud+6nbB22rdWlSw
	f4YJcPYd2QW6tCL4is0SlgN3BB0fal2BMLRr4UiQHM+Aa2M/8Rbb9E5hMlAoPz1Knem3fbThiHA5D
	zGvlmCxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeo4j-00000004ETQ-2IqE;
	Sat, 19 Dec 2026 06:37:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeo4h-00000004ETE-3Zzq
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 06:37:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F0B560D29;
	Sat, 19 Dec 2026 06:37:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C069F1F000D9;
	Sat, 19 Dec 2026 06:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662267;
	bh=cgukV41hzAfoGm/xUsjgKwmAaI8TbpO+nIapNBYtk+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GOTTFQ77KkShqhSLSbrX8ts5aE5K5Z9oBo0QVbui58IPpbzEnB4DyZUu4gxj1Bkm2
	 /ZqtdcrPW55zZcww+ByoUeOo6bT23XIA55HTdEkvjMJWlUSFOjLk5cIy9SaweJK9nf
	 M1M+v+Fny4CP77RRAFliwhABqGyENffEuvNg8xQ8UjXp8HNOToOvbqf4YI2gGbeW26
	 VGg+jSDSRVcyiQQGEMtSmrDphdrdvdsOLkOajketqIhNsYSn4F8S5cnSgjlLcJe9EA
	 B15z9NzY5thnCVjXZS5yZ3y7383C3XpVyACJQ2hRs4IYXz+5EXqErsB+wWOTEy22Vk
	 yoBvNB1WPLVjg==
Message-ID: <sashiko-outbox-279120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] usb: dwc3: gadget: Serialize SUSPHY in exit against
 the soft connect
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261219062115.3928958-14-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
 <20261219062115.3928958-14-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 06:37:46 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gdXNiOiBkd2MzOiBkd2Mz
X2hvc3RfZXhpdCgpIFNVU1BIWSB3cml0ZSByYWNlcyB3aXRoCiAgeGhjaV9yZXNldCgpCi0tCgpj
b21taXQgMGNjMWE3ODUwMGY3MmU0Y2Y0ZGIxNDdhN2I3ZTNiYWFlOGFjZDVhOQpBdXRob3I6IFRo
aW5oIE5ndXllbiA8VGhpbmguTmd1eWVuQHN5bm9wc3lzLmNvbT4KCnVzYjogZHdjMzogZ2FkZ2V0
OiBTZXJpYWxpemUgU1VTUEhZIGluIGV4aXQgYWdhaW5zdCB0aGUgc29mdCBjb25uZWN0CgpUaGlz
IGNvbW1pdCB0YWtlcyBkd2MtPmNvbm5lY3RfbXV0ZXggYXJvdW5kIGR3YzNfZW5hYmxlX3N1c3Bo
eShkd2MsIHRydWUpCmluIGR3YzNfZ2FkZ2V0X2V4aXQoKSBzbyBTVVNQSFkgaXMgbm90IGVuYWJs
ZWQgd2hpbGUgYSBjb25jdXJyZW50IHB1bGx1cCBpcwppbiBzb2Z0IHJlc2V0LgoKPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy91c2IvZHdjMy9nYWRnZXQuYyBiL2RyaXZlcnMvdXNiL2R3YzMvZ2FkZ2V0
LmMKPiBpbmRleCA5MTY0Njk4ZmZmZDhhLi5jOTAyZTc1OWFiNWJmIDEwMDY0NAo+IC0tLSBhL2Ry
aXZlcnMvdXNiL2R3YzMvZ2FkZ2V0LmMKPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2dhZGdldC5j
Cj4gQEAgLTUwMTcsNyArNTAxNywxMiBAQCB2b2lkIGR3YzNfZ2FkZ2V0X2V4aXQoc3RydWN0IGR3
YzMgKmR3YykKPiAgCQlyZXR1cm47Cj4gIAo+ICAJY2FuY2VsX3dvcmtfc3luYygmZHdjLT5lcnJf
cmVjb3Zlcnlfd29yayk7Cj4gKwo+ICsJLyogRG9uJ3Qgc2V0IFNVU1BIWSB3aGlsZSBhIGNvbmN1
cnJlbnQgcHVsbHVwIGlzIGluIHNvZnQgcmVzZXQgKi8KPiArCW11dGV4X2xvY2soJmR3Yy0+Y29u
bmVjdF9tdXRleCk7Cj4gIAlkd2MzX2VuYWJsZV9zdXNwaHkoZHdjLCB0cnVlKTsKPiArCW11dGV4
X3VubG9jaygmZHdjLT5jb25uZWN0X211dGV4KTsKPiArCj4gIAl1c2JfZGVsX2dhZGdldChkd2Mt
PmdhZGdldCk7Cj4gIAlkd2MzX2dhZGdldF9mcmVlX2VuZHBvaW50cyhkd2MpOwo+ICAJdXNiX3B1
dF9nYWRnZXQoZHdjLT5nYWRnZXQpOwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgZHdjM19ob3N0
X2V4aXQoKSBpbiBkcml2ZXJzL3VzYi9kd2MzL2hvc3QuYyBoYXZlIHRoZSBzYW1lIHJhY2UgYWdh
aW5zdAp4aGNpX3Jlc2V0KCk/Cgpkd2MzX2hvc3RfZXhpdCgpIGNhbGxzIGR3YzNfZW5hYmxlX3N1
c3BoeShkd2MsIHRydWUpIGJlZm9yZQpwbGF0Zm9ybV9kZXZpY2VfdW5yZWdpc3Rlcihkd2MtPnho
Y2kpLiAgV2hpbGUgZHdjLT54aGNpIGlzIHN0aWxsCnJlZ2lzdGVyZWQsIGEgY29uY3VycmVudCBj
aGlsZCB4SENJIHJ1bnRpbWUgcmVzdW1lIGNhbiBydW4geGhjaV9yZXNldCgpLAp3aGljaCBpbnZv
a2VzIHRoZSBnbHVlIHNvZnQtcmVzZXQgaG9va3Mgd2l0aG91dCBob2xkaW5nIGR3Yy0+bG9jazoK
CkNQVTAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBDUFUxCmR3YzNfaG9zdF9leGl0KCkg
ICAgICAgICAgICAgICAgICB4aGNpX3Jlc3VtZSgpCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHhoY2lfcmVzZXQoKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHhoY2lfcmVzZXRfcHJlcGFyZSgpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBkd2MzX3NvZnRfcmVzZXRfcHJlcGFyZSgpCiAgZHdjM19lbmFibGVfc3VzcGh5KGR3
YywgdHJ1ZSkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB3cml0ZWwoQ01E
X1JFU0VULCAuLi4pCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgeGhjaV9y
ZXNldF9hc3NlcnRlZCgpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBk
d2MzX3NvZnRfcmVzZXRfYXNzZXJ0ZWQoKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICA8LS0gUEhZIGFjY2VzcyB3aGlsZSBzdXNwZW5kZWQKICBwbGF0Zm9ybV9kZXZp
Y2VfdW5yZWdpc3RlciguLi4pCgpJZiBkd2MzX2hvc3RfZXhpdCgpIGVuYWJsZXMgU1VTUEhZIGJl
dHdlZW4geGhjaV9yZXNldF9wcmVwYXJlKCkgYW5kCnhoY2lfcmVzZXRfZG9uZSgpLCB0aGUgVVNC
MyBQSFkgc3VzcGVuZHMgbWlkLXJlc2V0IGJlZm9yZSB0aGUgZ2x1ZSBob29rcwpmaW5pc2ggYWNj
ZXNzaW5nIFBIWSByZWdpc3RlcnMsIGNhdXNpbmcgdGhlIHNhbWUgZmFicmljIHRpbWVvdXQuCgpD
YWxsaW5nIGR3YzNfZW5hYmxlX3N1c3BoeShkd2MsIHRydWUpIGFmdGVyCnBsYXRmb3JtX2Rldmlj
ZV91bnJlZ2lzdGVyKGR3Yy0+eGhjaSkgd291bGQgYXZvaWQgcmFjaW5nIHdpdGggeGhjaV9yZXNl
dCgpLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIxOTA2MjExNS4zOTI4OTU4LTktcmRiYWJpZXJhQGdvb2dsZS5jb20/cGFydD01
CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
