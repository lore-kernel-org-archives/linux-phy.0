Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245FD606A329
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 17:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VeqvdD8N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RS9dTGfG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RwsVyG9AJNCE5Eg0IHc9lUFgM28wyIOHwdveFQFcxFE=; b=VeqvdD8NQxZEsjy0DLfYV0+YLy
	TUWNKq1twQ8jEQhyImmpAalgcRgMRVSEH3v9w1soaDsHf6C/A2r7o4e82ExAyqI4rW15NwsG8qVPA
	oN+OD4U0iKWxtqEUkLSZ+2uIWBZhU3Q/ctEA5IrfixtyIMDhaMuq1zcNRLaKCzN9WoCmuONeI1zaL
	7Gz+EMucQR6YWphjHnO75fK4cbw693EiDmVBB8eYPetCQHPHK3sT0eF4wg84DI8S3wswy8ibNFvxo
	xwgbE/nsDu4gDjg6tda7JWlk8aFq7FTKUCR+++IsQL06a15zmpkqWz+zNmuCz1sjZq+78DMajYWpI
	7arQGKZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmye-00000005PLv-3fGN;
	Sun, 13 Dec 2026 17:03:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmyd-00000005PLn-1utq
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 17:03:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CEE7E60A59;
	Sun, 13 Dec 2026 17:03:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 299351F01562;
	Sun, 13 Dec 2026 17:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181390;
	bh=jCzGwVvQGpf2lsQomqgvWfjKRBGeuOw2yA1BilP3aLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RS9dTGfGgSslFcXSiCgvrraMMKjS0zk70HEyykjIOOouABFHyp33lqgCYKCpQAfZm
	 8Ea9MBFNMJI7x5vTBguO6w5vGk9ciX25dHUqHfoNRSWeeMkWgDJF6N1Nz8CsRoSc1r
	 CUNPmkVr5EIZHWXOPFhko2NIeYAAETtUjRQ4dYF00Iv1GDafeh+6Mg6UqYBXjMVqQD
	 1a1yU3KdIHY0JvtWwbRGqGBYIyDc5Mt+omnHzt+gWDi6OzyQ+ZnK3YreygNxqFXCdH
	 ovHGynszAIAEHk0r0KWgWqU/rAvbgkbPg++EadsWu2riRfFxoGtBeOnC5Y3xvao9mh
	 dF6tHRG9JfgBQ==
Message-ID: <sashiko-outbox-267021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] phy: mediatek: xsphy: Force the session on ports
 without VBUS and ID
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v2-4-0ed499698d2f@yahoo.com>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-4-0ed499698d2f@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 17:03:09 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBtZWRpYXRlazog
eHNwaHk6IG10a19waHlfc2V0X21vZGUoKSBpZ25vcmVzCiAgUEhZX01PREVfVVNCX0hPU1RfU1MK
LS0KCmNvbW1pdCBkZWNhYmRjZjA1OTE5YWFkZTgxNTc1NzU0YzMyNTg1YWFkMTI2N2NjCkF1dGhv
cjogVmVua2F0IFlhZGxhcGF0aSA8dmVua2F0LnlhZGxhcGF0aUB5YWhvby5jb20+CgpwaHk6IG1l
ZGlhdGVrOiB4c3BoeTogRm9yY2UgdGhlIHNlc3Npb24gb24gcG9ydHMgd2l0aG91dCBWQlVTIGFu
ZCBJRAoKVGhpcyBjb21taXQgYWRkcyBzdXBwb3J0IGZvciB0aGUgbWVkaWF0ZWssZm9yY2UtdmJ1
cyBwcm9wZXJ0eSBvbiBVU0IyCnBvcnRzIHdpdGhvdXQgVkJVUyBhbmQgSUQgaW5wdXRzLCBkZXJp
dmluZyB0aGUgZm9yY2VkIHNlc3Npb24gc2lnbmFscwpmcm9tIHRoZSBQSFkgbW9kZSBhbmQgcmVh
cHBseWluZyB0aGVtIG9uIHBvd2VyLW9uLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvbWVk
aWF0ZWsvcGh5LW10ay14c3BoeS5jIGIvZHJpdmVycy9waHkvbWVkaWF0ZWsvcGh5LW10ay14c3Bo
eS5jCj4gaW5kZXggNGMyZGI0OTdhOGY4MC4uMDlkNWM4ZGYyMDcyMCAxMDA2NDQKPiAtLS0gYS9k
cml2ZXJzL3BoeS9tZWRpYXRlay9waHktbXRrLXhzcGh5LmMKPiArKysgYi9kcml2ZXJzL3BoeS9t
ZWRpYXRlay9waHktbXRrLXhzcGh5LmMKClsgLi4uIF0KCj4gQEAgLTI1Miw5ICsyMzgsNjEgQEAg
c3RhdGljIHZvaWQgdTJfcGh5X2luc3RhbmNlX3NldF9tb2RlKHN0cnVjdCBtdGtfeHNwaHkgKnhz
cGh5LAo+ICAJZGVmYXVsdDoKPiAgCQlyZXR1cm47Cj4gIAl9Cj4gKwlpbnN0LT5tb2RlID0gbW9k
ZTsKPiArCj4gKwkvKgo+ICsJICogV2l0aG91dCBWQlVTIGFuZCBJRCBpbnB1dHMsIHRoZSBtb2Rl
IGlzIHRoZSBvbmx5IHNvdXJjZSBvZiBhIHNlc3Npb246Cj4gKwkgKiByZXBvcnQgYSB2YWxpZCBv
bmUgaW4gaG9zdCBhbmQgZGV2aWNlIG1vZGVzLCBhbmQgYW4gZW5kZWQgb25lIGluIE9URwo+ICsJ
ICogbW9kZSwgd2hpY2ggdGhlIGNvbnRyb2xsZXIgc2VlcyBhcyBWQlVTIGdvaW5nIGF3YXkuCj4g
KwkgKi8KPiArCWlmIChpbnN0LT5mb3JjZV92YnVzKSB7Cj4gKwkJdG1wICY9IH5QMkRfUkdfU0VT
U0lPTjsKPiArCQl0bXAgfD0gUDJEX0ZPUkNFX1NFU1NJT04gfCBQMkRfUkdfSURQVUxMVVA7Cj4g
KwkJaWYgKG1vZGUgPT0gUEhZX01PREVfVVNCX09URykKPiArCQkJdG1wIHw9IFAyRF9SR19TRVNT
RU5EOwo+ICsJCWVsc2UKPiArCQkJdG1wIHw9IFAyRF9SR19WQlVTVkFMSUQgfCBQMkRfUkdfQlZB
TElEIHwgUDJEX1JHX0FWQUxJRDsKPiArCX0KPiAgCXdyaXRlbCh0bXAsIGluc3QtPnBvcnRfYmFz
ZSArIFhTUF9VMlBIWURUTTEpOwo+ICB9Cj4gIAo+ICtzdGF0aWMgdm9pZCB1Ml9waHlfaW5zdGFu
Y2VfcG93ZXJfb24oc3RydWN0IG10a194c3BoeSAqeHNwaHksCj4gKwkJCQkgICAgIHN0cnVjdCB4
c3BoeV9pbnN0YW5jZSAqaW5zdCkKPiArewo+ICsJdm9pZCBfX2lvbWVtICpwYmFzZSA9IGluc3Qt
PnBvcnRfYmFzZTsKPiArCXUzMiBpbmRleCA9IGluc3QtPmluZGV4Owo+ICsKPiArCW10a19waHlf
c2V0X2JpdHMocGJhc2UgKyBYU1BfVVNCUEhZQUNSNiwgUDJBNl9SR19PVEdfVkJVU0NNUF9FTik7
Cj4gKwo+ICsJLyogRm9yY2VkIHNlc3Npb24gc2lnbmFscyBmb2xsb3cgdGhlIG1vZGUsIG5vdCB0
aGUgcG93ZXIgc3RhdGUgKi8KPiArCWlmIChpbnN0LT5mb3JjZV92YnVzKQo+ICsJCXUyX3BoeV9p
bnN0YW5jZV9zZXRfbW9kZSh4c3BoeSwgaW5zdCwgaW5zdC0+bW9kZSk7CgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KQ2FuIGEgc3RhbmRhbG9uZSB4aGNpLW10ayBob3N0IHBvcnQgd2l0aCBtZWRpYXRlayxm
b3JjZS12YnVzIHN0YXkgc3R1Y2sKaW4gUEhZX01PREVfVVNCX09URyB3aXRoIGFuIGVuZGVkIHNl
c3Npb24/Cgp4aGNpX210a19wcm9iZSgpIC0+IHVzYl9hZGRfaGNkKCkgdHJpZXMgUEhZX01PREVf
VVNCX0hPU1RfU1MgZmlyc3QgYW5kCm9ubHkgZmFsbHMgYmFjayB0byBQSFlfTU9ERV9VU0JfSE9T
VCB3aGVuIHNldF9tb2RlIHJldHVybnMgYW4gZXJyb3I6Cgpkcml2ZXJzL3VzYi9jb3JlL2hjZC5j
OnVzYl9hZGRfaGNkKCkgewoJLi4uCglyZXR2YWwgPSB1c2JfcGh5X3Jvb3RodWJfc2V0X21vZGUo
aGNkLT5waHlfcm9vdGh1YiwKCQkJCQkgIFBIWV9NT0RFX1VTQl9IT1NUX1NTKTsKCWlmIChyZXR2
YWwpCgkJcmV0dmFsID0gdXNiX3BoeV9yb290aHViX3NldF9tb2RlKGhjZC0+cGh5X3Jvb3RodWIs
CgkJCQkJCSAgUEhZX01PREVfVVNCX0hPU1QpOwoJLi4uCn0KCnUyX3BoeV9pbnN0YW5jZV9zZXRf
bW9kZSgpIGlnbm9yZXMgUEhZX01PREVfVVNCX0hPU1RfU1MgdmlhIGl0cyBkZWZhdWx0CnJldHVy
biB3aXRob3V0IHVwZGF0aW5nIGluc3QtPm1vZGUsIGFuZCBtdGtfcGh5X3NldF9tb2RlKCkgc3Rp
bGwgcmV0dXJucwowLiAgVGhhdCBzdXBwcmVzc2VzIHRoZSBmYWxsYmFjayB0byBQSFlfTU9ERV9V
U0JfSE9TVCwgc28KdTJfcGh5X2luc3RhbmNlX3Bvd2VyX29uKCkgcmVwbGF5cyB0aGUgaW5pdGlh
bCBQSFlfTU9ERV9VU0JfT1RHIGFuZApmb3JjZXMgUDJEX1JHX1NFU1NFTkQgd2l0aCBWQlVTVkFM
SUQsIEJWQUxJRCBhbmQgQVZBTElEIGNsZWFyZWQsCmJyZWFraW5nIFVTQjIgaG9zdCBtb2RlLgoK
UmV0dXJuaW5nIC1FSU5WQUwgZm9yIHVuaGFuZGxlZCBtb2RlcyBmcm9tIHUyX3BoeV9pbnN0YW5j
ZV9zZXRfbW9kZSgpCmFuZCBwcm9wYWdhdGluZyBpdCBmcm9tIG10a19waHlfc2V0X21vZGUoKSAo
b3IgaGFuZGxpbmcKUEhZX01PREVfVVNCX0hPU1RfU1MgYXMgaG9zdCBtb2RlKSB3b3VsZCBsZXQg
dXNiX2FkZF9oY2QoKSBlc3RhYmxpc2ggYQp2YWxpZCBob3N0IHNlc3Npb24uCgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEzLWFy
aWVzLXVzYi12Mi0wLTBlZDQ5OTY5OGQyZkB5YWhvby5jb20/cGFydD00CgotLSAKbGludXgtcGh5
IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
