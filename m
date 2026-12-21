Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE53606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 22:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V98FeMy3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHnRm4KC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ai9CDABywK1X/2mbgvA3fcaycuaIwcU2Ub1akD4PEbU=; b=V98FeMy3Wfwn+sEJEqivrcqP+R
	7BnsVcqgXuzknrpTP4ZWKFIG6zDD7cTtqujEqSIs5tkqShcYM3n6uO8ODNf8p0xz4PfyXn6YvrM5U
	9FAkY53H3AMnUh2tDVbGGzE8VPQGXJoLNudyeSYXewp3fhfhJb0zfOHiKSG97rC7uoAHZYAm7ENRi
	wNrqSTJgtBZac9hF2WFl2AKjhIJvzWi7mmLh1YT0UgqA1LuJ8f+pLoxMkUJrfBY1W1Zk/POO0HqPt
	rrZwkr+tFIqir+KU1NercoXuRpSnnNZrbLQYFlRsgqwY5tcFaOTazCwe9T81hnOjf7P6AvKaqY5T9
	iwu/Eg0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflR9-00000009HM3-1M0H;
	Mon, 21 Dec 2026 22:00:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflR7-00000009HLi-0z9T
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 22:00:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 716374033C;
	Mon, 21 Dec 2026 22:00:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2751F000DC;
	Mon, 21 Dec 2026 22:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890451;
	bh=XPxIbcjJ3Tcjs6iq6RMAlVhZeyK6uK6yVyiL5kGEPsI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SHnRm4KCY+fYyxXMOcfeVVSp2wUiD0MwCSYM1QncOxYdnCoyPd5LxRglCBNe8i68j
	 9t5ThrYC1XXcQKesdqr0R85YBUA/o+R0VptPfYXdV5Ghvv598svc3C0i3jdbGZ30WD
	 ewuuZZfQ63CL9SlB+hp8nVfXUWf5CaxGln/T6y8mHBRmy7lQFHU83A+9rwyO0/mg8G
	 1CqKdw4a8Alv7SdqJkUxQkNvx+korKfQnHd1M72ebSNPS5u9G6KFssXH0rgqYvdlc6
	 N/Dw6tvc/bB5bPzJX+IHalHwf4w5zfPua5YKBH09ykWsI72yfMpxCkCl85h56lWDEl
	 V3aeM3L5Y3WMA==
Message-ID: <sashiko-outbox-283380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] phy: zte: Add a zx29 USB PHY driver.
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261222-zx29usb-v2-4-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-4-24b72874c3e5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 22:00:50 +0000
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiB6dGU6IGxvY2sg
aW52ZXJzaW9uIGZyb20gc3lzY29uX25vZGVfdG9fcmVnbWFwKCkgaW4KICBwaHlfengyOV9wcm9i
ZSgpCi0tCgpjb21taXQgNDNjYzdlNTJlNzY0Y2U3MWZiODRlODdmZmI3MWViNDA4YjhiZTlhOApB
dXRob3I6IFN0ZWZhbiBEw7ZzaW5nZXIgPHN0ZWZhbmRvZXNpbmdlckBnbWFpbC5jb20+CgpwaHk6
IHp0ZTogQWRkIGEgengyOSBVU0IgUEhZIGRyaXZlci4KClRoaXMgY29tbWl0IGFkZHMgYSBVU0Ig
YW5kIEhTSUMgUEhZIGRyaXZlciBmb3IgdGhlIFpURSB6eDI5NzUyMHYzIFNvQyB0aGF0CmhhbmRs
ZXMgUEhZIHJlc2V0IHNlcXVlbmNpbmcgdGhyb3VnaCB0aGUgdG9wY3JtIHN5c2NvbiByZWdtYXAu
Cgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9waHktengyOS11c2IuYyBiL2RyaXZlcnMvcGh5
L3BoeS16eDI5LXVzYi5jCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAw
MDAwLi43ODhlNDc5NmVjN2FiCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2RyaXZlcnMvcGh5L3Bo
eS16eDI5LXVzYi5jCgpbIC4uLiBdCgo+ICtzdGF0aWMgaW50IHBoeV96eDI5X3Byb2JlKHN0cnVj
dCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4gK3sKPiArCXN0cnVjdCBwaHlfcHJvdmlkZXIgKnBo
eV9wcm92aWRlcjsKPiArCXN0cnVjdCBkZXZpY2UgKmRldiA9ICZwZGV2LT5kZXY7Cj4gKwlzdHJ1
Y3QgcGh5X3p4MjlfZHJ2X3ByaXYgKnByaXY7Cj4gKwl1bnNpZ25lZCBpbnQgaTsKPiArCj4gKwlw
bGF0Zm9ybV9kZXZpY2Vfc2V0X29mX25vZGVfZnJvbV9kZXYocGRldiwgZGV2LT5wYXJlbnQpOwo+
ICsJcHJpdiA9IGRldm1fa3phbGxvYyhkZXYsIHNpemVvZigqcHJpdiksIEdGUF9LRVJORUwpOwo+
ICsJaWYgKCFwcml2KQo+ICsJCXJldHVybiAtRU5PTUVNOwo+ICsJcGxhdGZvcm1fc2V0X2RydmRh
dGEocGRldiwgcHJpdik7Cj4gKwo+ICsJcHJpdi0+cmVnbWFwID0gc3lzY29uX25vZGVfdG9fcmVn
bWFwKGRldi0+b2Zfbm9kZSk7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHN5c2Nvbl9ub2RlX3Rv
X3JlZ21hcCgpIGNhdXNlIGFuIEFCQkEgZGVhZGxvY2sgYmV0d2VlbiB0aGUgc2hhcmVkIHRvcGNy
bQpyZWdtYXAgc3BpbmxvY2sgYW5kIHRoZSBjb21tb24gY2xvY2sgZnJhbWV3b3JrIGVuYWJsZV9s
b2NrPwoKSWYgcGh5LXp4MjktdXNiIHByb2JlcyBiZWZvcmUgdG9wY2xrIGFuZCB0b3ByZXNldCAo
Zm9yIGV4YW1wbGUgd2hlbgpidWlsdC1pbiB3aGlsZSB0b3BjbGsgaXMgYSBtb2R1bGUpLCBpdCBy
ZWdpc3RlcnMgdGhlIHRvcGNybSBzeXNjb24gZmlyc3QuCnN5c2Nvbl9ub2RlX3RvX3JlZ21hcCgp
IHBhc3NlcyBjaGVja19yZXMgPSB0cnVlIHRvIG9mX3N5c2Nvbl9yZWdpc3RlcigpLAp3aGljaCBh
dHRhY2hlcyB0b3Bjcm0ncyBmaXJzdCBjbG9jayAob3NjMjZtKSB0byB0aGUgc2hhcmVkIE1NSU8g
cmVnbWFwLgoKRXZlcnkgcmVnbWFwIGFjY2VzcyBvbiB0b3Bjcm0gdGhlbiBjYWxscyBjbGtfZW5h
YmxlKCkgd2hpbGUgaG9sZGluZwptYXAtPnNwaW5sb2NrLCB3aGVyZWFzIHRvcGNsaydzIGdhdGUg
YW5kIFBMTCBjYWxsYmFja3MgYWNjZXNzIHRoZSBzYW1lCnJlZ21hcCB3aGlsZSBhbHJlYWR5IGhv
bGRpbmcgZW5hYmxlX2xvY2s6CgpDUFUwICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgQ1BV
MQotLS0tICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLS0tLQpsb2NrKCZtYXAtPnNwaW5s
b2NrKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbG9jaygmZW5hYmxlX2xvY2sp
CmxvY2soJmVuYWJsZV9sb2NrKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbG9j
aygmbWFwLT5zcGlubG9jaykKCiAqKiogREVBRExPQ0sgKioqCgpDUFUwOiBwaHlfengyOV9pbml0
KCkgLT4gcmVnbWFwX2NsZWFyX2JpdHMoKSAtPiByZWdtYXBfbW1pb193cml0ZSgpCiAgICAgIC0+
IGNsa19lbmFibGUoKQpDUFUxOiBjbGtfY29yZV9lbmFibGUoKSAtPiB6dGVfY2xrX3JlZ21hcF9n
YXRlX2VuYWJsZSgpIC0+IHJlZ21hcF9zZXRfYml0cygpCgpUaGlzIHRyaWdnZXJzIGEgbG9ja2Rl
cCBjaXJjdWxhci1sb2NraW5nIHNwbGF0IHVuZGVyIENPTkZJR19QUk9WRV9MT0NLSU5HCmFuZCBj
YW4gZGVhZGxvY2sgdW5kZXIgQ09ORklHX1BSRUVNUFRfUlQgb3IgU01QLiAgVXNpbmcKZGV2aWNl
X25vZGVfdG9fcmVnbWFwKGRldi0+b2Zfbm9kZSkgaGVyZSwgbWF0Y2hpbmcgdGhlIHNpYmxpbmcg
dG9wY2xrIGFuZAp0b3ByZXNldCBkcml2ZXJzLCBhdm9pZHMgYXR0YWNoaW5nIG9zYzI2bSB0byB0
aGUgc2hhcmVkIHJlZ21hcC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjItengyOXVzYi12Mi0wLTI0YjcyODc0YzNlNUBnbWFp
bC5jb20/cGFydD00CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1waHkK
