Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39ED1606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 13:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SAD4sY+r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1nRzY7x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WC/DIoqgQeBwyqeP1vXeptVGRkfS+HpgupodpIKY1JU=; b=SAD4sY+ruAv4xlWJZ/qQiINt2V
	iWmtagKM/jnvTsiVdG2os1C85SPb1FD+0JmRAq/Sc6VjH28zgUOKAOdv7QlUneRWYef7F5Jp8800O
	k0GwKANd9PgeaurBx1JGgsVS8VuXhcFzKI3CLMLG9iizD3H09J5vbm26U+S3+qOfsiSJjqs4f2wik
	uKkOo3jVSeR5/r5fv1KC+SL1Fmr/j9mVykohnxJ3jH5om92Jxd/vKu0cKHXtNp1z6aXocoobX7Ade
	Iy3D9wP1p04IPd9t+RXZ1RA+reMvt4eLq3FkUAwJ03wwlYbU4+FzI2iUq4susDrcqMm4Ev1R46r9m
	hBZlCH9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiga-0000000FBqJ-3yy2;
	Thu, 24 Dec 2026 13:16:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgigZ-0000000FBq5-0rlp
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 13:16:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5AF7C60E64;
	Thu, 24 Dec 2026 13:16:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACAA71F000D9;
	Thu, 24 Dec 2026 13:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118206;
	bh=Ju51NSURs/DM5j6ba/63Y03lKaDGgIiKCgvpGWAibcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R1nRzY7xvlD/Js5gTN1UAsd5o8EQ0FTTY79rzn833cwJvGHvFKw6tCOJ7NvxnGhBu
	 pf7SkYaVdQq+EL6vXw9+97SYvfmD0HN+zonke1ZNxsfjq0EEp6Vxc2SETNLdZM38ft
	 q3uouqEc7LyR+3nNptCTrD3FSxC0oqUdC/XIgld6TpUSZ1I6AnbaQy8ot99OQYjn2k
	 4DHa4dJtmaHkj2J56KF22q8BP2ouXIh2dxVzghG97JXKf5nY7wsY6E1U0R9WEohY3G
	 kLP0qy5qVQDmIdcdUaGmcsyHj8JyyJJxcgg7idf1ebbWAimTs1P3JBEiBNEmeKK01c
	 rXkd7EztL21Ag==
Message-ID: <sashiko-outbox-287359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add
 supplies
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 13:16:45 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogcmszNTg4LWhkcHR4LXBoeSBjb2xsYXBzZXMgZm91ciBwb3dlciBwaW5zCiAgaW50byB0d28g
c3VwcGxpZXMKLS0KCmNvbW1pdCA0NzBiNjFiNmE0YzlmZjk4YzY3MDM5Y2Q2NGQ3MTdlY2UyODE3
ZWQ4CkF1dGhvcjogQWxleGV5IENoYXJrb3YgPGFsY2hhcmtAZmxpcHBlci5uZXQ+CgpkdC1iaW5k
aW5nczogcGh5OiByb2NrY2hpcCxyazM1ODgtaGRwdHgtcGh5OiBBZGQgc3VwcGxpZXMKClRoaXMg
Y29tbWl0IGFkZHMgYXZkZC0wdjc1LXN1cHBseSBhbmQgdmRkaW8tMXY4LXN1cHBseSBwcm9wZXJ0
aWVzIHRvIHRoZQpSb2NrY2hpcCBSSzM1ODgvUkszNTc2IEhETUkvZURQIFRYIFBIWSBiaW5kaW5n
IGFuZCB1cGRhdGVzIHRoZSBleGFtcGxlIG5vZGUuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3JvY2tjaGlwLHJrMzU4OC1oZHB0eC1waHkueWFt
bCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcm9ja2NoaXAscmszNTg4
LWhkcHR4LXBoeS55YW1sCj4gaW5kZXggN2EzMDdmNDVjZGVjZi4uNzAyMzNlOTIzZDFkZiAxMDA2
NDQKPiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3JvY2tjaGlw
LHJrMzU4OC1oZHB0eC1waHkueWFtbAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy9waHkvcm9ja2NoaXAscmszNTg4LWhkcHR4LXBoeS55YW1sCj4gQEAgLTQ2LDYgKzQ2
LDE3IEBAIHByb3BlcnRpZXM6Cj4gICAgICBtaW5JdGVtczogNAo+ICAgICAgbWF4SXRlbXM6IDcK
PiAgCj4gKyAgYXZkZC0wdjc1LXN1cHBseToKPiArICAgIGRlc2NyaXB0aW9uOgo+ICsgICAgICBT
dXBwbHkgZm9yIHRoZSAwLjc1ViBkaWdpdGFsIGFuZCBhbmFsb2cgcG93ZXIgcGlucyBvZiB0aGUg
UEhZLCBpLmUuCj4gKyAgICAgIFZERF8wVjc1IGFuZCBBVkREXzBWNzUgb24gUkszNTg4LCBBVkRE
RDBWNzUgYW5kIEFWRERDMFY3NSBvbiBSSzM1NzYuCj4gKwo+ICsgIHZkZGlvLTF2OC1zdXBwbHk6
Cj4gKyAgICBkZXNjcmlwdGlvbjoKPiArICAgICAgU3VwcGx5IGZvciB0aGUgMS44ViBjb21tb24g
YW5kIEkvTyBwb3dlciBwaW5zIG9mIHRoZSBQSFksIGkuZS4KPiArICAgICAgVkREX0NNTl8xVjgg
YW5kIFZERF9JT18xVjggb24gUkszNTg4LCBBVkREQ01OMVY4IGFuZCBBVkRESU8xVjggb24KPiAr
ICAgICAgUkszNTc2Lgo+ICsKCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgdGhpcyBiaW5kaW5n
IGV4cG9zZSBmb3VyIHNlcGFyYXRlIHN1cHBseSBwcm9wZXJ0aWVzIGluc3RlYWQgb2YKY29sbGFw
c2luZyB0aGUgZm91ciBwaHlzaWNhbCBwb3dlciBwaW5zIGludG8gYXZkZC0wdjc1LXN1cHBseSBh
bmQKdmRkaW8tMXY4LXN1cHBseT8KCkluLXRyZWUgYm9hcmRzIHN1Y2ggYXMgcmszNTg4LWV2YjEt
djEwLmR0cyBhbHJlYWR5IHByb3ZpZGUgc2VwYXJhdGUgMC43NVYKUE1JQyBMRE8gcmFpbHMgKHZk
ZF8wdjc1X2hkbWlfZWRwX3MwIGFuZCBhdmRkXzB2NzVfczApLiAgSWYgYSBib2FyZCBwb3dlcnMg
YQpwYWlyIG9mIHBpbnMgZnJvbSBzZXBhcmF0ZSBzd2l0Y2hhYmxlIHJlZ3VsYXRvcnMsIHRoaXMg
YmluZGluZyBjYW5ub3QKZGVzY3JpYmUgYm90aCwgbGVhdmluZyB0aGUgdW5yZWZlcmVuY2VkIHJh
aWwgdG8gYmUgZGlzYWJsZWQgYXMgdW51c2VkLgoKQWRkaW5nIHRoZSBvbWl0dGVkIHBpbnMgbGF0
ZXIgd291bGQgY3JlYXRlIERUIEFCSSBhbWJpZ3VpdHksIHNpbmNlIHRoZXNlIHR3bwpwcm9wZXJ0
aWVzIHdvdWxkIG1lYW4gYm90aCBwaW5zIGluIG9sZGVyIERUQnMgYW5kIG9ubHkgb25lIGluIG5l
d2VyIG9uZXMuCkRlZmluaW5nIGZvdXIgc3VwcGx5IHByb3BlcnRpZXMgbWF0Y2hpbmcgdGhlIGZv
dXIgcGh5c2ljYWwgcGlucyBhdm9pZHMgdGhpcywKYW5kIGJvYXJkcyBzaGFyaW5nIGEgcmFpbCBj
YW4gcGFzcyB0aGUgc2FtZSByZWd1bGF0b3IgcGhhbmRsZSB0byBib3RoLgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyNC1yazM1
NzYtaGRtaS1zdXBwbGllcy12MS0wLWRlMjY3MGNmN2ViOUBmbGlwcGVyLm5ldD9wYXJ0PTEKCi0t
IApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
