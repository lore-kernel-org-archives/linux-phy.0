Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7641606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 30 Dec 2026 08:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1N+nGmyZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSB5eBsY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IVVjph1rE9P1BR2hPpspaLZPiCenYdvJEa/68iKW+tA=; b=1N+nGmyZY84JJ0h41qT25vd/Oo
	0Xtes09MiRG8X7OCQpezz8JAQsKK+XTbngprDC7knSsnF1kELpQf5VFd9yehCXHvJlpiM/06rv6dp
	MAIY8ErM77l6dF+zvCs1T/VMTXKVb1HgHBJv5hIBHnzjsxMIcldfkxauwV9+cm5YQsFJ8DgvKhWDQ
	h7ACD3/MRz5qXACm3mZ63gSGXLmWwPp7u0YKIDPmlAZf4T7iJam3sqo3ERB+wbZFk9XHFDwhaxV7H
	RAAaTJvuFoEPcDwGEbcDZZ83B7Q2MhQG7QO/DqIjBED/vMAAOXmrnKCdxCJusPBwjPuodj/4ROKDG
	DoMNozcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiojt-00000005BPD-1eiq;
	Wed, 30 Dec 2026 08:08:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiojs-00000005BOy-3vgF
	for linux-phy@lists.infradead.org;
	Wed, 30 Dec 2026 08:08:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2FD0761878;
	Wed, 30 Dec 2026 08:08:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82B2E1F000D9;
	Wed, 30 Dec 2026 08:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618131;
	bh=k+/ZpuWyB+BnZYAbqhvBpqj4ykAyu4nCbIeqzUrWZwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NSB5eBsYESG+boYcxjVqUVzSQj+V14hX6JlKg+WRkw10KtAYuJNCX+lgWPgmM0DHi
	 T9m9X3ZGbTdKfizINxJMUUK0ovZ1woTFYZz4fl9MeKdMQhR0JE96ImRXmUu+Iyi5og
	 fHJS24vjXU1JziBtRNKDAGjW1VcAwMsuKAb8d9FePh+mhqROABSebWMPk7/LBeru7z
	 5nQ5vrXfw/iahs16pHqhMId52MPD3pdciun/fUMLkOybHZOHXFq45H5i9eTJflZftL
	 nEKxJObEdhmngul22qCrdrzPLygX6WtPDmOq1HzEMBu8nWzo7tG1uqb2F0cLHqf54j
	 5sCaEutkdZaSA==
Message-ID: <sashiko-outbox-292458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Describe PCIe PHY QREF
 supply
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261230-sc8280xp-pcie-qref-v1-2-82fab6b9f286@radxa.com>
References: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
 <20261230-sc8280xp-pcie-qref-v1-2-82fab6b9f286@radxa.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 08:08:51 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogcWNv
bTogbWlzc2luZyB2ZGRhLXFyZWYtc3VwcGx5IG9uIFNBODI5NVAgYW5kCiAgU0E4NTQwUCBQQ0ll
IFBIWXMKLS0KCmNvbW1pdCA2NjZhODUyOWYyOWZhZTZjOTQxYzdlNGMxZmU4MDQ4OTc1MDZmYjlk
CkF1dGhvcjogWGlsaW4gV3UgPHNvcGhvbkByYWR4YS5jb20+Cgphcm02NDogZHRzOiBxY29tOiBz
YzgyODB4cDogRGVzY3JpYmUgUENJZSBQSFkgUVJFRiBzdXBwbHkKClRoaXMgY29tbWl0IGFkZHMg
dmRkYS1xcmVmLXN1cHBseSByZWZlcmVuY2luZyB2cmVnX2w5ZCB0byB0aGUgZW5hYmxlZCBQQ0ll
ClBIWSBub2RlcyBpbiB0aGUgZml2ZSBTQzgyODBYUCBib2FyZCBkZXZpY2V0cmVlcy4KCj4gZGlm
ZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9zYzgyODB4cC1jcmQuZHRzIGIvYXJj
aC9hcm02NC9ib290L2R0cy9xY29tL3NjODI4MHhwLWNyZC5kdHMKPiBpbmRleCBmMGUxOWUzYTJk
ZmNhLi44MmQzNTdlZTViM2MzIDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNv
bS9zYzgyODB4cC1jcmQuZHRzCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9xY29tL3NjODI4
MHhwLWNyZC5kdHMKPiBAQCAtNjQ0LDYgKzY0NCw3IEBAICZwY2llMmEgewo+ICAmcGNpZTJhX3Bo
eSB7Cj4gIAl2ZGRhLXBoeS1zdXBwbHkgPSA8JnZyZWdfbDZkPjsKPiAgCXZkZGEtcGxsLXN1cHBs
eSA9IDwmdnJlZ19sNGQ+Owo+ICsJdmRkYS1xcmVmLXN1cHBseSA9IDwmdnJlZ19sOWQ+Owo+ICAK
PiAgCXN0YXR1cyA9ICJva2F5IjsKPiAgfTsKCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgc2E4
Mjk1cC1hZHAuZHRzIGFuZCBzYTg1NDBwLXJpZGUuZHRzIGFsc28gZGVzY3JpYmUgdmRkYS1xcmVm
LXN1cHBseQpmb3IgdGhlaXIgUENJZSBQSFlzPwoKc2E4NTQwcC5kdHNpIGluY2x1ZGVzIHNjODI4
MHhwLmR0c2kgYW5kIGluaGVyaXRzIHRoZSBwY2llKl9waHkgbm9kZXMgd2l0aAp0aGVpciBTQzgy
ODBYUCBjb21wYXRpYmxlcyB1bmNoYW5nZWQuICBDb21taXQgInBoeTogcWNvbTogcW1wLXBjaWU6
IEFkZApRUkVGIHN1cHBseSBmb3IgU0M4MjgwWFAgUEhZcyIgYWRkZWQgdmRkYS1xcmVmIHRvIHRo
ZSBub24tb3B0aW9uYWwKcmVndWxhdG9yIGxpc3QgcmVxdWVzdGVkIGJ5IHFtcF9wY2llX3ZyZWdf
aW5pdCgpIGZvciB0aG9zZSBjb21wYXRpYmxlcy4KCldpdGhvdXQgdmRkYS1xcmVmLXN1cHBseSBp
biBzYTgyOTVwLWFkcC5kdHMgYW5kIHNhODU0MHAtcmlkZS5kdHMsIGVhY2gKZW5hYmxlZCBQQ0ll
IFBIWSBsb2dzIGEgZHVtbXktcmVndWxhdG9yIHdhcm5pbmcgZnJvbSBfcmVndWxhdG9yX2dldCgp
IGF0CnByb2JlIGFuZCBsZWF2ZXMgdGhlIFFSRUYgcmFpbCB1bnZvdGVkLCBrZWVwaW5nIHRob3Nl
IGJvYXJkcyBleHBvc2VkIHRvCnRoZSBzYW1lIHNodXRkb3duIFNFcnJvciBpZiB0aGVpciBRUkVG
IHJhaWwgaXMgc2hhcmVkIHdpdGggVVNCMC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMzAtc2M4MjgweHAtcGNpZS1xcmVmLXYx
LTAtODJmYWI2YjlmMjg2QHJhZHhhLmNvbT9wYXJ0PTIKCi0tIApsaW51eC1waHkgbWFpbGluZyBs
aXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
