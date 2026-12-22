Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73B2606A334
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 20:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3nWg3oMH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrcmeZA5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Alo5120CrRk72RJFMBr4gDLC37p/mKiL2ljox3dOJzU=; b=3nWg3oMHz7weg1keuegm4ZLEog
	2yerIFrZIAkXwz7NO/aaaWZSZLLK/168aPgi0E3uWmSlQrO7mEkyk8XBb8jnTqoG4al1tOogldsZ0
	BGrjOh9T9tvJD8EMMXepc52zYKZAb9/DG/R/TxunnWglClk8XCYD5N8cRqbWZ2C0CtfHtmMux8YEH
	tNnwHjGDqWYlvBiwGrQji5T+MueaFfgYqAy/LXWPRxvPCTWTo9OUYFWWeAD6bAzMOBpqXCtvE31AB
	2ek1Ga5fpXk0i04eMUsDxiwYB96Ljk4PE9blVumR/WOGi4j8dqFW6hDthYMDXeOsRcX7GXSOrf5Tc
	OsDJ3jyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Io-0000000BSSJ-1qlY;
	Tue, 22 Dec 2026 20:17:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6In-0000000BSS9-1mDw
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 20:17:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 037C96022E;
	Tue, 22 Dec 2026 20:17:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390181F000D9;
	Tue, 22 Dec 2026 20:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797970659;
	bh=vJPx+eUCUsoAggFZ/OssDrx8i9HSdl3obmrYl96tRsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TrcmeZA5nF1P+mTP0Cwrxd6plUcDv+ZPVGOvjr89w9i2t2SSXlx9MOf4rzhpOWIDo
	 trmQfB6QAO8pO6u/CyOztwQye7wEO4MWiVOTeY9nyv9z5d3xpsVhSuUQEet11SaQjC
	 YXdIWpIscEqTcPI2Ur47s8ETrZwTXKsosHJOiEOesZH0brBIL6J0rvOi2UasO2iDA3
	 xUWvSwnk8PBqf8yLONfqtDRPtJsKX8y5+Xs37DoEJxD1RNcg6yWutMnlnSE2LOjKkI
	 HTEgS6VM20i4vRHNCzKGI4JSfIShvAKhNBO7zi5nOG73F5MNk/Dp3E2ABs0txd/Rpo
	 H8mFfESjJqT8w==
Message-ID: <sashiko-outbox-284917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] phy: phy-google-usb: fix UAF on probe failure
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
 <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:17:37 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBwcm9iZS1mYWls
dXJlIFVBRiBhbmQgTlVMTCBkZXJlZiBhZnRlciBtb3ZpbmcKICB0eXBlY19zd2l0Y2hfcmVnaXN0
ZXIoKQotLQoKY29tbWl0IDgzM2NmNGQ4YTRmODdlMzhiNDY5MWU4MjYxMGI3N2JiODZiNTYyNzIK
QXV0aG9yOiBBbmRyw6kgRHJhc3ppayA8YW5kcmUuZHJhc3ppa0BsaW5hcm8ub3JnPgoKcGh5OiBw
aHktZ29vZ2xlLXVzYjogZml4IFVBRiBvbiBwcm9iZSBmYWlsdXJlCgpUaGlzIGNvbW1pdCBtb3Zl
cyB0eXBlY19zd2l0Y2hfcmVnaXN0ZXIoKSBhaGVhZCBvZgpkZXZtX29mX3BoeV9wcm92aWRlcl9y
ZWdpc3RlcigpIGluIGdvb2dsZV91c2JfcGh5X3Byb2JlKCksIHJlZ2lzdGVycyBhIGRldm0KY2xl
YW51cCBhY3Rpb24gZm9yIHRoZSBzd2l0Y2gsIGFuZCByZW1vdmVzIGdvb2dsZV91c2JfcGh5X3Jl
bW92ZSgpIGFuZApncGh5LT5zdy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3BoeS1nb29n
bGUtdXNiLmMgYi9kcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jCj4gaW5kZXggYjgyMGIxZTM0
YWQ5Mi4uMTAyMzgyYTliZDEzNCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9waHktZ29vZ2xl
LXVzYi5jCj4gKysrIGIvZHJpdmVycy9waHkvcGh5LWdvb2dsZS11c2IuYwoKWyAuLi4gXQoKPiBA
QCAtNjA2LDYgKzYxMSwyMCBAQCBzdGF0aWMgaW50IGdvb2dsZV91c2JfcGh5X3Byb2JlKHN0cnVj
dCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4gIAlpZiAocmV0KQo+ICAJCXJldHVybiByZXQ7Cj4g
IAo+ICsJc3dfZGVzYy5md25vZGUgPSBkZXZfZndub2RlKGRldik7Cj4gKwlzd19kZXNjLmRydmRh
dGEgPSBncGh5Owo+ICsJc3dfZGVzYy5uYW1lID0gZndub2RlX2dldF9uYW1lKGRldl9md25vZGUo
ZGV2KSk7Cj4gKwlzd19kZXNjLnNldCA9IGdvb2dsZV91c2Jfc2V0X29yaWVudGF0aW9uOwo+ICsK
PiArCXN3ID0gdHlwZWNfc3dpdGNoX3JlZ2lzdGVyKGRldiwgJnN3X2Rlc2MpOwo+ICsJaWYgKElT
X0VSUihzdykpCj4gKwkJcmV0dXJuIGRldl9lcnJfcHJvYmUoZGV2LCBQVFJfRVJSKHN3KSwKPiAr
CQkJCSAgICAgImZhaWxlZCB0byByZWdpc3RlciB0eXBlYyBzd2l0Y2hcbiIpOwo+ICsKPiArCXJl
dCA9IGRldm1fYWRkX2FjdGlvbl9vcl9yZXNldChkZXYsIGdvb2dsZV91c2JfcGh5X3R5cGVjX3N3
aXRjaF91bnJlZ2lzdGVyLCBzdyk7Cj4gKwlpZiAocmV0KQo+ICsJCXJldHVybiByZXQ7Cj4gKwo+
ICAJcGh5X3Byb3ZpZGVyID0gZGV2bV9vZl9waHlfcHJvdmlkZXJfcmVnaXN0ZXIoZGV2LCBnb29n
bGVfdXNiX3BoeV94bGF0ZSk7Cj4gIAlpZiAoSVNfRVJSKHBoeV9wcm92aWRlcikpCj4gIAkJcmV0
dXJuIGRldl9lcnJfcHJvYmUoZGV2LCBQVFJfRVJSKHBoeV9wcm92aWRlciksCgpbU2V2ZXJpdHk6
IE1lZGl1bV0KRG9lcyBtb3ZpbmcgdHlwZWNfc3dpdGNoX3JlZ2lzdGVyKCkgYWhlYWQgb2YgZGV2
bV9vZl9waHlfcHJvdmlkZXJfcmVnaXN0ZXIoKQppbnRyb2R1Y2UgdGhlIHNhbWUgcHJvYmUtZmFp
bHVyZSB1c2UtYWZ0ZXItZnJlZSBvbiBncGh5IGZvciBUeXBlLUMgc3dpdGNoCmNvbnN1bWVycz8K
CnR5cGVjX3N3aXRjaF9yZWdpc3RlcigpIHB1Ymxpc2hlcyBzdyB3aXRoIGRydmRhdGEgc2V0IHRv
IGdwaHkgYmVmb3JlCmRldm1fYWRkX2FjdGlvbl9vcl9yZXNldCgpLCBkZXZtX29mX3BoeV9wcm92
aWRlcl9yZWdpc3RlcigpLCBhbmQKZGV2bV9wbV9ydW50aW1lX2VuYWJsZSgpIHJ1bi4gIE9uIGZh
aWx1cmUsIHR5cGVjX3N3aXRjaF91bnJlZ2lzdGVyKCkgY2FsbHMKZGV2aWNlX3VucmVnaXN0ZXIo
KSB3aXRob3V0IHdhaXRpbmcgZm9yIGV4aXN0aW5nIHN3aXRjaCBjb25zdW1lcnM6CgpDUFUwICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgQ1BVMQpnb29nbGVfdXNiX3BoeV9wcm9iZSgpCiAg
dHlwZWNfc3dpdGNoX3JlZ2lzdGVyKCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IGZ3bm9kZV90eXBlY19zd2l0Y2hfZ2V0KCkKICBkZXZtX29mX3BoeV9wcm92aWRlcl9yZWdpc3Rl
cigpCiAgICBmYWlscwogIGRldmljZV91bmJpbmRfY2xlYW51cCgpCiAgICBkZXZyZXNfcmVsZWFz
ZV9hbGwoKQogICAgICB0eXBlY19zd2l0Y2hfdW5yZWdpc3RlcigpCiAgICAgIGtmcmVlKGdwaHkp
CiAgICBkZXZpY2Vfc2V0X2RyaXZlcihkZXYsIE5VTEwpCiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICB0eXBlY19zd2l0Y2hfc2V0KCkKICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgZ29vZ2xlX3VzYl9zZXRfb3JpZW50YXRpb24oKQogICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGdwaHktPmRldiAgPC0tIHVzZS1hZnRlci1mcmVlCgpBbnkgc3Vi
c2VxdWVudCB0eXBlY19zd2l0Y2hfc2V0KCkgZW50ZXJzIGdvb2dsZV91c2Jfc2V0X29yaWVudGF0
aW9uKCkgd2l0aAphIGZyZWVkIGdwaHkgYW5kIGEgZGVzdHJveWVkIHBoeV9tdXRleC4KCldoZW4g
dGhlIGNvbnN1bWVyIGxhdGVyIGNhbGxzIHR5cGVjX3N3aXRjaF9wdXQoKSwgaXQgZGVyZWZlcmVu
Y2VzCnN3X2Rldi0+ZGV2LnBhcmVudC0+ZHJpdmVyLT5vd25lciBhZnRlciBkZXZpY2VfdW5iaW5k
X2NsZWFudXAoKSBjbGVhcmVkCmRldi0+ZHJpdmVyLCBjYXVzaW5nIGEgTlVMTCBwb2ludGVyIGRl
cmVmZXJlbmNlLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYv
Iy9wYXRjaHNldC8yMDI2MTIyMi1sZ2EtdXNicGh5LXJwbS12MS0wLWU5NGYxZWE4MTdkNUBsaW5h
cm8ub3JnP3BhcnQ9MgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcGh5Cg==
