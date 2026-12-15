Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A55606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U0jg8G0R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SoPJy0gI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hF8fDr/RRGvZnWopDioQ+zsEWzBkjrO0m4zpvsKsTKQ=; b=U0jg8G0R/VZUO8GhkYz+ndz9MH
	ksI+qgFEguS3c+z3OKQj80p6LrJ3W6Whx6OoitmXPCtnmZyhos1/oNfeaBK017EQi5S1OBoWlqj7R
	enOLmnFGf5Z3jk9A7l3SuusrfT/v6epHSuqrS+5GGWKgfuy+c1liSQFsL8rrZgXFlV2Xa63ljq4bH
	0hYhNf22uA2HZRwSXY+Mvd0mH7Cd0I0hsCzPLJAO74wYfBspWTW5Uz/d9wL7MWVF4l8Z4L7eWjhWh
	l4zVVWeZIKNBJZh1Di0uhdqf+UDVpqQ0OLn2FdTM2ot4l0h0BwKlJ94ogFcF3QUr8/A86TgtCl/27
	hlCLz+IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWDY-0000000BG4c-2BXR;
	Tue, 15 Dec 2026 17:21:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWDX-0000000BG4S-0tw6
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:21:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 55887600F1;
	Tue, 15 Dec 2026 17:21:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7A591F00936;
	Tue, 15 Dec 2026 17:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355294;
	bh=ZABxwvk76BoGciU8ILVF4kYVH2QVCECuKq6qXsbNVnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SoPJy0gIpWfWlDq+2cy449Fm3AfG/9mhSMT9uBGParua0AcqTqSD3vjFjjiDvsv9Y
	 k/rinkCGf/DNGrfQj7rW0t4YBFFkS4+kCNCZIkqNMhUQ8sNeAZxE5B8AafjcNM3F9s
	 SJ8RlSy9IURU19388FuC3thkkwkQQquzKEqPkEP/aXbtGxb7H6xkleBT3Ills0PiK+
	 KAFOESSxZl9gzv1l9VfRZ+kH0wfKljUS3ecx+oKWxoQtgVtB0NSwAbTyYTzS4tyiod
	 evxvNfFDCW1ONcTZxljPmLsyWUd2tRpb8qjeAp0QkDWaHqd6RQUH2nf6eLGJzfgL5u
	 0tKj7kMZ7sO+g==
Message-ID: <sashiko-outbox-271149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/14] phy: qcom-ipq806x-usb: disable the clocks if
 SS PHY init fails
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:21:33 +0000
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBxY29tLWlwcTgw
NngtdXNiOiBlcnJfcGh5X3RyYW5zIGdhdGVzIGNsb2NrcyB3aXRob3V0IFBIWQogIHBvd2VyLWRv
d24KLS0KCmNvbW1pdCAzNzk5OGVmMzEzODIxZjM5MWJmZDU2Y2NlOWIzNjZjZGI0OGQ0MTU5CkF1
dGhvcjogRG1pdHJ5IEJhcnlzaGtvdiA8ZG1pdHJ5LmJhcnlzaGtvdkBvc3MucXVhbGNvbW0uY29t
PgoKcGh5OiBxY29tLWlwcTgwNngtdXNiOiBkaXNhYmxlIHRoZSBjbG9ja3MgaWYgU1MgUEhZIGlu
aXQgZmFpbHMKClRoaXMgY29tbWl0IGRpc2FibGVzIHJlZl9jbGsgYW5kIHhvX2NsayBvbiB0aGUg
ZXJyX3BoeV90cmFucyBlcnJvciBwYXRoIGluCnFjb21faXBxODA2eF91c2Jfc3NfcGh5X2luaXQo
KSB3aGVuIFNTIFBIWSBjb250cm9sIHJlZ2lzdGVyIGFjY2VzcyBmYWlscy4KCj4gZGlmZiAtLWdp
dCBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLWlwcTgwNngtdXNiLmMgYi9kcml2ZXJz
L3BoeS9xdWFsY29tbS9waHktcWNvbS1pcHE4MDZ4LXVzYi5jCj4gaW5kZXggZWRlNTNlMWRlMDBi
Mi4uZTkwYTEzODNkNDM1YyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHkt
cWNvbS1pcHE4MDZ4LXVzYi5jCj4gKysrIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20t
aXBxODA2eC11c2IuYwo+IEBAIC00MjIsNyArNDIyLDEyIEBAIHN0YXRpYyBpbnQgcWNvbV9pcHE4
MDZ4X3VzYl9zc19waHlfaW5pdChzdHJ1Y3QgcGh5ICpwaHkpCj4gIAl1c2JfcGh5X3dyaXRlX3Jl
YWRiYWNrKHBoeV9kd2MzLCBTU1VTQl9QSFlfUEFSQU1fQ1RSTF8xLAo+ICAJCQkgICAgICAgUEhZ
X1BBUkFNX0NUUkwxX01BU0ssIGRhdGEpOwo+ICAKPiArCXJldHVybiAwOwo+ICsKPiAgZXJyX3Bo
eV90cmFuczoKPiArCWNsa19kaXNhYmxlX3VucHJlcGFyZShwaHlfZHdjMy0+cmVmX2Nsayk7Cj4g
KwljbGtfZGlzYWJsZV91bnByZXBhcmUocGh5X2R3YzMtPnhvX2Nsayk7Cj4gKwo+ICAJcmV0dXJu
IHJldDsKPiAgfQoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCBlcnJfcGh5X3RyYW5zIHB1dCB0
aGUgU1MgUEhZIGJhY2sgaW50byBsb3ctcG93ZXIgcmV0ZW50aW9uIGJlZm9yZQpkaXNhYmxpbmcg
cmVmX2NsayBhbmQgeG9fY2xrPwoKQmVmb3JlIGFueSBDUiByZWdpc3RlciBhY2Nlc3MgY2FuIGp1
bXAgdG8gZXJyX3BoeV90cmFucywKcWNvbV9pcHE4MDZ4X3VzYl9zc19waHlfaW5pdCgpIGNsZWFy
cyBTU1VTQl9DVFJMX1RFU1RfUE9XRVJET1dOLCBzZXRzClNTVVNCX0NUUkxfUkVGX1VTRV9QQUQg
d2hlbiB4b19jbGsgaXMgcHJlc2VudCwgYW5kIHNldHMKU1NVU0JfQ1RSTF9TU19QSFlfRU4gaW4g
U1NVU0JfUEhZX0NUUkxfUkVHLgoKQmVjYXVzZSBwaHlfaW5pdCgpIGRvZXMgbm90IGNhbGwgcGh5
LT5vcHMtPmV4aXQoKSBvbiBlcnJvciwgZ2F0aW5nIGJvdGgKY2xvY2tzIGRpcmVjdGx5IGxlYXZl
cyB0aGUgU1MgUEhZIGVuYWJsZWQgYW5kIG91dCBvZiByZXRlbnRpb24sIGFuZCBhbnkKbGF0ZXIg
cGh5X2luaXQoKSByZXRyeSB3aWxsIHJ1biB0aGUgcmVzZXQgcHVsc2UgYW5kIHN0YWJpbGl6YXRp
b24gd2FpdAp3aXRoIFNTVVNCX0NUUkxfU1NfUEhZX0VOIHN0aWxsIGFzc2VydGVkLgoKQ2FsbGlu
ZyBxY29tX2lwcTgwNnhfdXNiX3NzX3BoeV9leGl0KCkgb24gZXJyX3BoeV90cmFucyB3b3VsZCBj
bGVhcgpTU1VTQl9DVFJMX1NTX1BIWV9FTiBhbmQgU1NVU0JfQ1RSTF9SRUZfVVNFX1BBRCBhbmQg
c2V0ClNTVVNCX0NUUkxfVEVTVF9QT1dFUkRPV04gYmVmb3JlIGRpc2FibGluZyB0aGUgY2xvY2tz
LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8yMDI2MTIxNS1tc204OTc0LXVzYjMtdjItMC0zNTUzMDlmZDhhZjJAb3NzLnF1YWxjb21tLmNv
bT9wYXJ0PTcKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXBoeQo=
