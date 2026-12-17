Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04708606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Ei45MZh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EX9eSpT0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2tTV858D7Eafc10f7+oGtzxmEecCrJOo67Fso/kKDn0=; b=0Ei45MZhQFIuwZU7hms7PDvaxb
	+Ol5mgJ1yXyo+XQ15OujcSZfVIG6/WJnKzBtbruhqxhJEPjGaZBD6AzkN9oGJ6fKA6BPA5WiTIJQQ
	EfJovLbgdqMs49SCZmdMn6asafZudjEEoHxUG+wZ0xQnezg4NKPJsociIyid/LKHtgglmN91VsC1d
	js2qT3cPPdTmTj6NDFEodSjd2kdAr7kZhuRVD2KU+kvnm3EpbvZigCO0chVk7xm+zd3/lysf+Uc8A
	X8aV9U24bIVRomJk52FECcUX9TM3PGdpPGIhD+s9RNU5eXwph/WTGUKcQwxpI8aIu5KMPEevaFUU5
	+BsmCmKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5H8-0000000Fsfi-3CHM;
	Thu, 17 Dec 2026 06:47:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5H7-0000000Fsfb-1Gbf
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:47:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 143B74233F;
	Thu, 17 Dec 2026 06:47:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62431F00936;
	Thu, 17 Dec 2026 06:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490057;
	bh=HidFkXJMN7g9sCA86ulAEsPzs6RTb9OteLiNxo8Nrd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EX9eSpT0F7SrFGidmkWOsnsXo8MWSOsknRVb1hhdSSShBNkfQbQyh845TF9KF7ixi
	 lKxaDM40XBT7BZkPbp9aHrct+8ThsvzXmv/vPWbbdPbGAK5MldQXwz3HbtAYrO00fF
	 1YlYctY5hfruizey7MyB+ZOOI9d5bsXVE2AMzpEsBRHgBGywOah+tmfeHqDPiwfGwT
	 mF/N3D2y4Kryap/Df5zRMsAfLXmiqFu1dw9vMEhygzlkY2fjI81nyLqHcHFq4+4yaA
	 rQVz0lIbV4gEGD7MbOI7hcl2hSa6CSklh7pJwOqllwcV77xVhQTgZ7IkGnq+KBWdNt
	 tV/LEn+3ls6QQ==
Message-ID: <sashiko-outbox-274621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/10] phy: qualcomm: qmp-combo: Add
 hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261217-glymur-phy-v3-v8-5-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-5-404b959b4d03@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:47:36 +0000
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tLXFtcC1jb21i
bzogY29tbWl0IG1lc3NhZ2UgY2xhaW1zIGFsbCBEUCBQSFkgY29uZmlncwogIGFyZSBwb3B1bGF0
ZWQKLS0KCmNvbW1pdCA5NmZkNGVmNmM1NjViMGM4NjkxYjA4Nzc0OTc4NzQ4Y2EwZDkzNjJjCkF1
dGhvcjogUml0ZXNoIEt1bWFyIDxyaXRlc2gua3VtYXJAb3NzLnF1YWxjb21tLmNvbT4KCnBoeTog
cXVhbGNvbW06IHFtcC1jb21ibzogQWRkIGhhcmR3YXJlLXNwZWNpZmljIGRwX2F1eF9jZmcyIGFu
ZCBkcF9waHlfY2ZnMSBmaWVsZHMKClRoaXMgY29tbWl0IGFkZHMgZHBfYXV4X2NmZzIgYW5kIGRw
X3BoeV9jZmcxIGZpZWxkcyB0byBzdHJ1Y3QgcW1wX3BoeV9jZmcKYWxvbmcgd2l0aCBuYW1lZCBy
ZWdpc3Rlci12YWx1ZSBjb25zdGFudHMsIGFuZCBwb3B1bGF0ZXMgdGhlbSBpbiB0aGUKcGxhdGZv
cm0gY29uZmlndXJhdGlvbiB0YWJsZXMuCgo+IFBvcHVsYXRlIHRoZSBuZXcgZmllbGRzIGluIGFs
bCBleGlzdGluZyBEUCBQSFkgY2ZnIHN0cnVjdHVyZXM6Cj4gLSBWNDU2LWJhc2VkIHBsYXRmb3Jt
cyAoc2FyMjEzMHAsIHNjODE4MHgsIHNjODI4MHhwLCB4MWU4MDEwMCwgc204MjUwLAo+ICAgc204
MzUwLCBzbTg0NzUsIHNtODU1MCwgc204NjUwLCBzbTg3NTAsIG5vcmQpIHVzZSBWNDU2IGNvbnN0
YW50cwo+IC0gR2x5bXVyIChWOCkgdXNlcyBWOCBjb25zdGFudHMKCltTZXZlcml0eTogTG93XQpE
b2VzIHRoaXMgYWN0dWFsbHkgcG9wdWxhdGUgYWxsIGV4aXN0aW5nIERQIFBIWSBjZmcgc3RydWN0
dXJlcz8gIFRoZSB0aHJlZQpWMyBEUCBQSFkgY29uZmlncyAoc2M3MTgwX3VzYjNkcHBoeV9jZmcs
IHNkbTg0NV91c2IzZHBwaHlfY2ZnLCBhbmQKc202MzUwX3VzYjNkcHBoeV9jZmcpIGFyZSBsZWZ0
IHdpdGhvdXQgZHBfYXV4X2NmZzIgb3IgZHBfcGh5X2NmZzEuCgpUaGlzIGhhcyBubyBydW50aW1l
IGltcGFjdCBzaW5jZSBWMyBwbGF0Zm9ybXMgdXNlIHFtcF92M19kcF9hdXhfaW5pdCgpIGFuZApx
bXBfdjNfY29uZmlndXJlX2RwX3BoeSgpLCB3aGljaCBkbyBub3QgcmVhZCB0aGVzZSBmaWVsZHMs
IGJ1dCB0aGUgY29tbWl0Cm1lc3NhZ2UgY291bGQgY2xhcmlmeSB0aGF0IG9ubHkgVjQvVjUvVjYg
YW5kIFY4IERQIFBIWSBjb25maWdzIGFyZSB1cGRhdGVkLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNy1nbHltdXItcGh5LXYz
LXY4LTAtNDA0Yjk1OWI0ZDAzQG9zcy5xdWFsY29tbS5jb20/cGFydD01CgotLSAKbGludXgtcGh5
IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
