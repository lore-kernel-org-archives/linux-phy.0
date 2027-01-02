Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5F6606A31F
	for <linux-phy@archiver.kernel.org>; Sat,  2 Jan 2027 10:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rXVPdwhW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LA1zxdjX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HuK7eooSj6hfKEpYxTvHwGNtuSF+9T+zuVg9cWdL1+Y=; b=rXVPdwhWde+1dcKXR88SNh7jX2
	KQebN7gzBWJCNECrr0jHL2ew74x6ef/ZtkI08JK0VgfHaLbWY1iR3YZgvEnZVMABSkI2IBT85DZ76
	wGYBLFr/09qILoJg0QqgI029xGFbOr05Pf2jMf2jLznu21Jt/wdIF0XBsV4y1TOwUPAo9AAXeGojd
	KvSIvSIi5a7gMGGQt8ACfknFscR7C2padK8VSy/uBrl7231g+EQFDDVe9PxlkUsJj9D3C8b1PV514
	/odMDRwliddxOS098E+6yviY0FABloonKxxvU2px/j7vR0DDbDuBqbsHIiqKy9J/NyH8rpeeBiR0J
	eECxADKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvw2-00000002Klc-0l7t;
	Sat, 02 Jan 2027 10:02:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvw0-00000002Kkz-2YdT
	for linux-phy@lists.infradead.org;
	Sat, 02 Jan 2027 10:02:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10911601D5;
	Sat,  2 Jan 2027 10:02:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413F31F000C4;
	Sat,  2 Jan 2027 10:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884119;
	bh=3ar45w+VEtlBZEjctg0Ly98zVpfMOuJO4i2QoFnWjf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LA1zxdjX4uf/+09/bmjKiyq4kDEso3PIHwUloJ9iCESCZqxbjVj95djcCIGYt62ck
	 FRcEfHumNJ10F0sKGvWEAQR1yhp76fDou7aRqORIG9H8BSAoEkRx9CvZeaoxyEOpRw
	 OB3XeRlKrmjq32Du09Wyk5n0EhVrx6dKx3bJIPZMwt29OLaG1PYqud0hNO+xh6VIuT
	 lDemdczGRQ1/+bvXtnQdg8NeU22zrlfLTl4w6obsP/0m/+V3s4cNAZo3YdVxStv/3O
	 CDpMNO7xqaE5TKncakX36EmeFrJmDwml8kAi8TnPa1lh8fJZJcgCj8ZgFbIL2AxvX8
	 qeKReYo04Unug==
Message-ID: <sashiko-outbox-295295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] ARM: dts: zte: Declare nodes to enable the
 board's dwc2 controller
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20270102-zx29usb-v3-5-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
 <20270102-zx29usb-v3-5-2faf7ef5fd8f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:01:58 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gQVJNOiBkdHM6IHp0ZTog
aW52ZXJ0ZWQgb3RnIGFuZCB1dG1pIGNsb2NrcyBpbiB1c2JAMTUwMDAwMAotLQoKY29tbWl0IGFi
NWJkNTExOWY1MWRjOTUyNDNhODM4ZTQ2ZTEyZmQ2NzdhY2QyMDkKQXV0aG9yOiBTdGVmYW4gRMO2
c2luZ2VyIDxzdGVmYW5kb2VzaW5nZXJAZ21haWwuY29tPgoKQVJNOiBkdHM6IHp0ZTogRGVjbGFy
ZSBub2RlcyB0byBlbmFibGUgdGhlIGJvYXJkJ3MgZHdjMiBjb250cm9sbGVyCgpUaGlzIGNvbW1p
dCBhZGRzIHRoZSBzb2NzeXMgc3lzY29uIGFuZCBkd2MyIFVTQiBjb250cm9sbGVyIG5vZGVzIHRv
IHRoZQp6eDI5NzUyMHYzIFNvQyBkZXZpY2UgdHJlZSwgYW5kIGVuYWJsZXMgVVNCIG9uIHRoZSBE
LUxpbmsgRFdSLTkzMk0gYm9hcmQuCgo+IGRpZmYgLS1naXQgYS9hcmNoL2FybS9ib290L2R0cy96
dGUvengyOTc1MjB2My5kdHNpIGIvYXJjaC9hcm0vYm9vdC9kdHMvenRlL3p4Mjk3NTIwdjMuZHRz
aQo+IGluZGV4IGViYWMzY2QxMzdkZjQuLjE2YzZlMGRmYjA2MjMgMTAwNjQ0Cj4gLS0tIGEvYXJj
aC9hcm0vYm9vdC9kdHMvenRlL3p4Mjk3NTIwdjMuZHRzaQo+ICsrKyBiL2FyY2gvYXJtL2Jvb3Qv
ZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kKClsgLi4uIF0KCj4gQEAgLTE3Niw1ICsxODUsMjEgQEAg
dWFydDI6IHNlcmlhbEAxNDBkMDAwIHsKPiAgCj4gIAkJCXN0YXR1cyA9ICJkaXNhYmxlZCI7Cj4g
IAkJfTsKPiArCj4gKwkJdXNiOiB1c2JAMTUwMDAwMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAienRl
LHp4Mjk3NTIwdjMtdXNiIiwgInNucHMsZHdjMiI7Cj4gKwkJCXJlZyA9IDwweDAxNTAwMDAwIDB4
NDAwMDA+Owo+ICsJCQlpbnRlcnJ1cHRzID0gPEdJQ19TUEkgNDEgSVJRX1RZUEVfTEVWRUxfSElH
SD47Cj4gKwkJCWNsb2NrcyA9IDwmdG9wY3JtIFpYMjk3NTIwVjNfVVNCX1dDTEs+LCA8JnRvcGNy
bSBaWDI5NzUyMFYzX1VTQl9QQ0xLPjsKPiArCQkJY2xvY2stbmFtZXMgPSAib3RnIiwgInV0bWki
OwoKW1NldmVyaXR5OiBNZWRpdW1dCkFyZSB0aGUgIm90ZyIgYW5kICJ1dG1pIiBjbG9ja3Mgc3dh
cHBlZCBoZXJlPwoKSW4gZHJpdmVycy9jbGsvenRlL2Nsay16eDI5NzUyMHYzLmMsIFpYX0NMS19V
U0JfUENMSyBpcyB0aGUgQUhCIGJ1cyBjbG9jawpmb3IgVVNCIHJlZ2lzdGVyIGFjY2Vzcywgd2hp
bGUgWlhfQ0xLX1VTQl9XQ0xLIGlzIHRoZSAyNCBNSHogZnVuY3Rpb25hbApjbG9jay4gIFRoZSBk
d2MyIGJpbmRpbmcgYW5kIGRyaXZlciBleHBlY3QgIm90ZyIgdG8gYmUgdGhlIGJ1cyBjbG9jayBh
bmQKInV0bWkiIHRvIGJlIHRoZSBmdW5jdGlvbmFsIGNsb2NrLgoKUGF0aHMgbGlrZSBkd2MyX2Ry
ZF9yb2xlX3N3X3NldCgpIGVuYWJsZSBvbmx5IHRoZSAib3RnIiBjbG9jayBiZWZvcmUKYWNjZXNz
aW5nIHJlZ2lzdGVycyB3aGVuIGxsX2h3X2VuYWJsZWQgaXMgZmFsc2UsIHdoaWNoIHdvdWxkIGxl
YXZlIHRoZSBBSEIKYnVzIGNsb2NrIGdhdGVkLiAgTGlzdGluZyBaWDI5NzUyMFYzX1VTQl9QQ0xL
IGFzICJvdGciIGFuZApaWDI5NzUyMFYzX1VTQl9XQ0xLIGFzICJ1dG1pIiB3b3VsZCBtYXRjaCBk
d2MyJ3MgZXhwZWN0YXRpb25zLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9wYXRjaHNldC8yMDI3MDEwMi16eDI5dXNiLXYzLTAtMmZhZjdlZjVmZDhmQGdt
YWlsLmNvbT9wYXJ0PTUKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXBoeQo=
