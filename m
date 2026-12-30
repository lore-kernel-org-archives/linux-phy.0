Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4725606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 30 Dec 2026 09:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BcHLLNOb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/ZuJC/e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/UhRsYmgPrmwZtoovmHWFhkHVTFpJjHLhbJW182Zaf0=; b=BcHLLNOblZwhjT4UN2LpL2YpDZ
	ZKBnfr3uXI8zMt7dnrk2xGDsWrQZkA8Oza1/VbC9REoX1e2Uk0KMkaWrglwmhlrxq7MeE/IekhItc
	dxxzVXMyE1j0ZIWJUfD86GKlfWfPa5+WMt8Jg4a+3gaygZUVRE+UhxcE+gmJnzDjHS79LXFRXp0z5
	9rw48n/7e1nM6Zjm8qcqD7YFD+ZTq2+RfuOk0831ZN8yxzZ14MvdWH8KlVa34E+DKrOOj/NDhJR/g
	IjYKN36EgXiPMbqH2zXxSlQRkOYqrYR3R7l4ATieJT7JZhelfFp1/se6yTNyYIY7+vdOgbwf3IT6r
	c7Q9VQ2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipg5-00000005JpV-2UJM;
	Wed, 30 Dec 2026 09:09:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipg4-00000005JpP-2EpT
	for linux-phy@lists.infradead.org;
	Wed, 30 Dec 2026 09:09:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A6F641383;
	Wed, 30 Dec 2026 09:09:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A062F1F000DA;
	Wed, 30 Dec 2026 09:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621740;
	bh=JC5N86ztWajMDiWe+IASR6NHL75ZefN9oRN6raPfRNU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/ZuJC/euFvoZJDWjuVCRVeZfpcJTqbexc8bdfu9PUxEw/598E0rxCPXphHPp75lB
	 g4nF5IhANiOgiDmVQNmp9CHuv2Y/6LFYbxOE9JEz+wPZV7FpmyEBFR8MDug/VBDRAq
	 4pBkZcTh7SUGRpWKlLqet6ETpOhMCzQfDDSZoIfxcBJDkfFrJLLg28/2MtrRjdjeWN
	 D0yMW1QkbzfZ0dY/WhFWeAaTXmt0l3k0IwvMEaMRLepDkc3yNZrnJxXtAhDSmIqF0F
	 T6MIMzGuZowB7zu6jvrmVpEUzdXJh1NCL9nJve+2w8yQxpFiDe1XMJ+yz/FILZfgaC
	 zVBY6WSMnWYRg==
Message-ID: <sashiko-outbox-292549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] phy: rockchip: usbdp: Support DP lane polarity
 inversion
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261230090012.347079-3-damon.ding@rock-chips.com>
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
 <20261230090012.347079-3-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:08:59 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiByb2NrY2hpcDogdXNi
ZHA6IGN1c3RvbSBEVCBwb2xhcml0eSBwcm9wZXJ0eSBpbgogIHJrX3VkcGh5X3BhcnNlX2R0KCkK
LS0KCmNvbW1pdCAxYWQwNTQyNzkyM2JjOTFhMmE0NGQ4ODU2ZmM2NTg5MWNlZWNjMGU0CkF1dGhv
cjogRGFtb24gRGluZyA8ZGFtb24uZGluZ0Byb2NrLWNoaXBzLmNvbT4KCnBoeTogcm9ja2NoaXA6
IHVzYmRwOiBTdXBwb3J0IERQIGxhbmUgcG9sYXJpdHkgaW52ZXJzaW9uCgpUaGlzIGNvbW1pdCBh
ZGRzIHBhcnNpbmcgb2YgYSByb2NrY2hpcCxkcC1sYW5lLXBvbGFyaXR5LWludmVyc2UgZGV2aWNl
IHRyZWUKcHJvcGVydHkgaW4gdGhlIFJvY2tjaGlwIFVTQkRQIFBIWSBkcml2ZXIgYW5kIHByb2dy
YW1zIENNTl9EUF9UWF9MQU5FX0lOVl9FTgp3aGVuIGNvbmZpZ3VyaW5nIHRoZSBEUCBQSFkuCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtdXNiZHAuYyBi
L2RyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC11c2JkcC5jCj4gaW5kZXggZTc0OGFj
ZGQyZDMxMy4uYTM2MjBhNmQ1MzU5ZCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9yb2NrY2hp
cC9waHktcm9ja2NoaXAtdXNiZHAuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1y
b2NrY2hpcC11c2JkcC5jCgpbIC4uLiBdCgo+IEBAIC05NzQsNiArOTc2LDkgQEAgc3RhdGljIGlu
dCBya191ZHBoeV9wYXJzZV9kdChzdHJ1Y3QgcmtfdWRwaHkgKnVkcGh5KQo+ICAJaWYgKHJldCkK
PiAgCQlyZXR1cm4gcmV0Owo+ICAKPiArCXVkcGh5LT5kcF9sYW5lX3BvbF9pbnYgPSBkZXZpY2Vf
cHJvcGVydHlfcmVhZF9ib29sKGRldiwKPiArCQkJCQkJCSAgInJvY2tjaGlwLGRwLWxhbmUtcG9s
YXJpdHktaW52ZXJzZSIpOwo+ICsKPiAgCXVkcGh5LT5zYnUxX2RjX2dwaW8gPSBkZXZtX2dwaW9k
X2dldF9vcHRpb25hbChkZXYsICJzYnUxLWRjIiwgR1BJT0RfT1VUX0xPVyk7Cj4gIAlpZiAoSVNf
RVJSKHVkcGh5LT5zYnUxX2RjX2dwaW8pKQo+ICAJCXJldHVybiBQVFJfRVJSKHVkcGh5LT5zYnUx
X2RjX2dwaW8pOwoKW1NldmVyaXR5OiBMb3ddCkNhbiB0aGlzIHVzZSB0aGUgZ2VuZXJpYyB0eC1w
b2xhcml0eSBwcm9wZXJ0eSBhbmQKcGh5X2dldF9tYW51YWxfdHhfcG9sYXJpdHkoKSBpbnN0ZWFk
IG9mIGFkZGluZyBhIG5ldwpyb2NrY2hpcCxkcC1sYW5lLXBvbGFyaXR5LWludmVyc2UgcHJvcGVy
dHk/CgpEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3BoeS1jb21tb24tcHJv
cHMueWFtbCBhbHJlYWR5IGRlZmluZXMKdHgtcG9sYXJpdHkgd2l0aCBQSFlfUE9MX05PUk1BTCBh
bmQgUEhZX1BPTF9JTlZFUlQsIGFuZCBpbmNsdWRlcyAiZHAiIGluIGl0cwpwcm90b2NvbC1uYW1l
cyBlbnVtIGZvciBtdWx0aS1wcm90b2NvbCBQSFlzLiAgcGh5X2dldF9tYW51YWxfdHhfcG9sYXJp
dHkoKQoodmlhIFBIWV9DT01NT05fUFJPUFMpIHBhcnNlcyBhbmQgdmFsaWRhdGVzIGl0IGZvciAi
ZHAiLgoKQWRkaW5nIGEgdmVuZG9yLXNwZWNpZmljIGJvb2xlYW4gZHVwbGljYXRlcyB0aGUgZ2Vu
ZXJpYyBQSFkgYmluZGluZyBhbmQKbG9ja3MgaW4gcGVybWFuZW50IERUIEFCSS4gIFJlZmVyZW5j
aW5nIHBoeS1jb21tb24tcHJvcHMueWFtbCMgaW4gdGhlCmJpbmRpbmcgYW5kIGNhbGxpbmcgcGh5
X2dldF9tYW51YWxfdHhfcG9sYXJpdHkoKSBoZXJlIGF2b2lkcyB0aGF0LgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIzMDA5MDAx
Mi4zNDcwNzktMS1kYW1vbi5kaW5nQHJvY2stY2hpcHMuY29tP3BhcnQ9MgoKLS0gCmxpbnV4LXBo
eSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
