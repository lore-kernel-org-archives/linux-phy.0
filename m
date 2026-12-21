Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278DA606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 08:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wrw0LO6w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7Fg+QXJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/EQQravfwRGDj3vht39nu7Ty7Eob+ITI28HoSGGB0k4=; b=Wrw0LO6wq4YBAAcshMIjufHtJu
	UghlQkAVP+Gfc4Tka0CjAgfPwAoQrgBQDMADvdTluFNLHktmQxR4XEHQgVrnKuWY5wMTUY2VOtqg1
	sK3fCxlaD/esfKec0Gl9VMNHYBHVsAD5VAIWZ8kEBkpXZe3yK7qRH9t1nkNpYATzFAKlvQjoIfVOA
	jg5JC8dIbr4doxGWTqL/Dlqz2NWKCeyhd7lQwbiofaLzHI5JyHUxDS4V3wtTcp2guqSLJag2trvBS
	hU0a7iveqNCa2SN2Qc9J8EzkM3DL8S+QtsU9cBgX26F1IukBhIyjJBaDO4xJsoxzNKurSifXS2Hip
	r3G6PkxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYPo-00000007Q2e-3itf;
	Mon, 21 Dec 2026 08:06:40 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYPn-00000007Q2W-2ma9
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 08:06:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E719422BA;
	Mon, 21 Dec 2026 08:06:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EED11F000D9;
	Mon, 21 Dec 2026 08:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840399;
	bh=cUyEehmkxf8PU3zj31lyWAEPHUXBA9/p72EziAAMzqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N7Fg+QXJH1hV0Tlqwvs5yCvK+/akuLLjxKv3YSRYl2fnZxV6KJNfkAsbp2FIsOeaS
	 UiUEjsLdR3mYwPLHO1XyTjLlujeJLUEAS3yTh8V0GEwtbgR3oNecGpKfK+aC3agzYv
	 ffMImZocRelEJ8Y7lX7vkzv5qKtqdTcfhM2ODK+j15hCbAnLrJQsfe1okva8JONG5N
	 XHAfvVQH492zRCR9K5LPuUtEx/t0U8DZmbInbTE5WMkzBgb7GukNi8zOX+uNzopNRD
	 B7cJNFPa2gbkdUqWHIBNd3cCGIDqtOmRuoEJCa+p0p6LNbXce8HvSa44fkotcAKirB
	 5RhRIR+OwN5hw==
Message-ID: <sashiko-outbox-281183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
To: "Jichao Zhu" <jichao.zhu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-3-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-3-f018169fd1ae@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:06:38 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBxY29tOiBTQTg3
OTdQIDVHQkFTRS1SIGZhaWxzIC1FQlVTWSB3aGVuIHBvd2VyX29uKCkKICBwcmVjZWRlcyBzZXRf
bW9kZSgpCi0tCgpjb21taXQgMjAwZTcxODQ5MTJkOWM3MzEwNDg4YTdiZDg1Y2YyNDFhYjIxMjBi
NQpBdXRob3I6IEppY2hhbyBaaHUgPGppY2hhby56aHVAb3NzLnF1YWxjb21tLmNvbT4KCnBoeTog
cWNvbTogc2dtaWktZXRoLXNjbWk6IGFkZCBTQTg3OTdQIHN1cHBvcnQKClRoaXMgY29tbWl0IGFk
ZHMgU0E4Nzk3UCBzdXBwb3J0IHRvIHRoZSBRdWFsY29tbSBTR01JSSBTQ01JIFBIWSBkcml2ZXIK
d2l0aCB0d28gU2VyRGVzIHBlcmZvcm1hbmNlIGRvbWFpbnMgKCJzZXJkZXMiIGFuZCAic2VyZGVz
LTVnIiksIHJlamVjdHMKZG9tYWluIGNoYW5nZXMgd2hpbGUgcG93ZXJlZCBvbiwgYW5kIGFkZHMg
YSBzZXRfc3BlZWQoKSBvcCBmb3IgVVNYR01JSQpiYW5kd2lkdGggc2NhbGluZy4KCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXNnbWlpLWV0aC1zY21pLmMgYi9k
cml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1zZ21paS1ldGgtc2NtaS5jCj4gaW5kZXggYmQ0
ZWQwZjg5NmM2MS4uZDEyNjNhMmFkODllYiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9xdWFs
Y29tbS9waHktcWNvbS1zZ21paS1ldGgtc2NtaS5jCj4gKysrIGIvZHJpdmVycy9waHkvcXVhbGNv
bW0vcGh5LXFjb20tc2dtaWktZXRoLXNjbWkuYwoKWyAuLi4gXQoKPiBAQCAtMTY1LDE1ICsxODgs
NjEgQEAgc3RhdGljIGludCBxY29tX2R3bWFjX3NnbWlpX3BoeV9zY21pX3NldF9tb2RlKHN0cnVj
dCBwaHkgKnBoeSwgZW51bSBwaHlfbW9kZSBtb2QKPiAgCWlmICghbSkKPiAgCQlyZXR1cm4gLUVJ
TlZBTDsKPiAgCj4gKwkvKgo+ICsJICogVGhlIFNlckRlcyBpcyBjb25uZWN0ZWQgdG8gYSBmaXhl
ZC1saW5rIHN3aXRjaCBwb3J0IG9yIHRvIGEgUEhZCj4gKwkgKiB1c2luZyBhIHNpbmdsZSBob3N0
IGludGVyZmFjZSwgc28gdGhlIG1vZGUgbmV2ZXIgaGFzIHRvIG1vdmUgdG8KPiArCSAqIHRoZSBv
dGhlciBkb21haW4gd2hpbGUgcG93ZXJlZCBvbi4gQ2hhbmdpbmcgdGhlIG1vZGUgd2l0aGluIHRo
ZQo+ICsJICogc2FtZSBkb21haW4gaXMgc3RpbGwgYWxsb3dlZC4KPiArCSAqLwo+ICsJaWYgKG0t
PnBkX2lkeCAhPSBwcml2LT5hY3RpdmVfcGRfaWR4ICYmIHBoeS0+cG93ZXJfY291bnQpIHsKPiAr
CQlkZXZfZXJyKGRldiwgImNhbm5vdCBjaGFuZ2UgcGVyZm9ybWFuY2UgZG9tYWluIHdoaWxlIHBv
d2VyZWQgb25cbiIpOwo+ICsJCXJldHVybiAtRUJVU1k7Cj4gKwl9CgpbU2V2ZXJpdHk6IE1lZGl1
bV0KQ2FuIHRoaXMgZ3VhcmQgcmVqZWN0IHRoZSBpbml0aWFsIFBIWV9JTlRFUkZBQ0VfTU9ERV81
R0JBU0VSIGNvbmZpZ3VyYXRpb24Kd2l0aCAtRUJVU1kgd2hlbiBwaHlfcG93ZXJfb24oKSBpcyBj
YWxsZWQgYmVmb3JlIHBoeV9zZXRfbW9kZV9leHQoKT8KCnFjb21fZHdtYWNfc2dtaWlfcGh5X3Nj
bWlfcHJvYmUoKSBpbml0aWFsaXplcyBwcml2LT5hY3RpdmVfcGRfaWR4IHRvIDAKKFBEX0lEWF9T
RVJERVMpIGFuZCBwcml2LT5wZXJmX3N0YXRlIHRvIFNQRUVEXzEwMDAuICBUaGUgR2VuZXJpYyBQ
SFkgQVBJCihEb2N1bWVudGF0aW9uL2RyaXZlci1hcGkvcGh5L3BoeS5yc3QpIGFuZCBxY29tX2V0
aHFvc19zZXJkZXNfcG93ZXJ1cCgpCmFsbG93IHBoeV9wb3dlcl9vbigpIHRvIHJ1biBiZWZvcmUg
cGh5X3NldF9tb2RlX2V4dCgpLgoKV2hlbiBwaHlfcG93ZXJfb24oKSBydW5zIGZpcnN0IG9uIFNB
ODc5N1AsIGl0IHZvdGVzIFNQRUVEXzEwMDAgb24gZG9tYWluIDAKYW5kIGluY3JlbWVudHMgcGh5
LT5wb3dlcl9jb3VudC4gIFRoZSBmaXJzdCBwaHlfc2V0X21vZGVfZXh0KCkgZm9yClBIWV9JTlRF
UkZBQ0VfTU9ERV81R0JBU0VSIChQRF9JRFhfNUdfU0VSREVTKSB0aGVuIGZhaWxzIHdpdGggLUVC
VVNZLApicmVha2luZyA1R0JBU0UtUiBicmluZ3VwLgoKRm9yIDEwR0JBU0UtUiBhbmQgVVNYR01J
SSwgY2FsbGluZyBwaHlfcG93ZXJfb24oKSBmaXJzdCBhbHNvIHZvdGVzIHRoZQpTQTgyNTVQIFNQ
RUVEXzEwMDAgbGV2ZWwgb24gZG9tYWluIDAgYmVmb3JlIGFueSBtb2RlIGlzIHNldC4gIERlZmVy
cmluZwp0aGUgcGVyZm9ybWFuY2Ugc3RhdGUgdm90ZSB1bnRpbCBzZXRfbW9kZSgpIHJ1bnMgd2hl
biBubyBtb2RlIGhhcyBiZWVuCmNvbmZpZ3VyZWQgeWV0IHdvdWxkIGF2b2lkIGJvdGggcHJvYmxl
bXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjYxMjIxLXFjb20tc2dtaWktc2NtaS1zYTg3OTdwLXYyLTAtZjAxODE2OWZkMWFlQG9z
cy5xdWFsY29tbS5jb20/cGFydD0zCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1w
aHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1waHkK
