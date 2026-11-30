Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2237606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 05:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gJhaYRze;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPomhfY4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nQr1XQaQZYWN1SmACieFBd4znOedLpYED1JQdJaP3d4=; b=gJhaYRze98yamEFVLcKql+sKZ1
	0QVFxW28F6yI1oY3ibM5XMMSpW8X/yARWozoNraZV8eRqf2Y2EqHIX9K5EN4OWyci8gO0gtJpkRHl
	vpE4HNgBmJtWk5scHqU/LB3DOMAVuVWTUQXkTVvmme5s7o+/JN/yCpFZCCuaA78fUGRTyh3nI/cA5
	ae2nh3YUb3rxJwGtAQpV2biFpb7jjROe5Jf2vvoXGGpmtcFWqQ7bpcoUyW79hBPL7vXwdpCS2s8wA
	X9ENFJxJTgILLIIpoQyFldG5q3Gqzg8s8yGu7mPyu9RCDP2TPA/oAjyJ5aMzj8IwrfDQmynVYoLcU
	ElcKkYrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtna-00000003G4d-1lT4;
	Mon, 30 Nov 2026 05:19:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtnZ-00000003G4Q-0SHu
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 05:19:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 91A9143BCB;
	Mon, 30 Nov 2026 05:19:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401831F00896;
	Mon, 30 Nov 2026 05:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796015972;
	bh=THqCw4iIPOnBFlTtVCal9PCKpgqrrLZnSYT/yPVNYFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jPomhfY4abu1Dj4gImDAaVAYjAhqZXbcI6grQmH1n7AZCORuHofn+MfKpvCGsrmTu
	 7mhE61B3qt8ZEEVpqQ7gKMHiDSSagM6qBAkPUQQtUFVTEgDfji9u4WhdNA0BEuhY7n
	 hmVzGyAK9lpGyXEbIrmh3IFCyCdPgIc6RbsmXVnURL06WyVzTJkYiVNk2+aFTHWalK
	 U/ab+cbRKuvsmVFZBJiWS3gz7QyHXqH9RuELO1LDggPFOXKtpRGpzTXyk5DfqBg7nO
	 ay8xz5bmMUeB68B0DKOPDp3HRJqJEKjPqk0mwXM7zZivGGEiSCyKUY9yGjKRCFduJN
	 Zb8AAO0xEWO2Q==
Message-ID: <sashiko-outbox-240395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: mapphone-mdm6600: cancel delayed work on probe
 error
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261130050848.688913-1-congnt264@gmail.com>
References: <20261130050848.688913-1-congnt264@gmail.com>
Date: Mon, 30 Nov 2026 05:19:31 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogbWFwcGhvbmUt
bWRtNjYwMDogd29yayBjYW5jZWxsZWQgYWZ0ZXIgcG93ZXIgb2ZmIGluCiAgcGh5X21kbTY2MDBf
cHJvYmUoKQotIFtNZWRpdW1dIHBoeTogbWFwcGhvbmUtbWRtNjYwMDogc3RhdHVzX3dvcmsgcmUt
cXVldWVkIGFmdGVyIGNhbmNlbCBpbgogIHByb2JlIGVycm9yIHBhdGgKLS0KCmNvbW1pdCBiNDE2
MDYyMzA5MGI0NmM1ZjFjYjViNWFmYzRjNGY3ZDY5NzZlZTE5CkF1dGhvcjogQ29uZyBOZ3V5ZW4g
PGNvbmdudDI2NEBnbWFpbC5jb20+CgpwaHk6IG1hcHBob25lLW1kbTY2MDA6IGNhbmNlbCBkZWxh
eWVkIHdvcmsgb24gcHJvYmUgZXJyb3IKClRoaXMgY29tbWl0IGNhbmNlbHMgbW9kZW1fd2FrZV93
b3JrLCBib290dXBfd29yaywgYW5kIHN0YXR1c193b3JrIGluIHRoZQplcnJvciBwYXRoIG9mIHBo
eV9tZG02NjAwX3Byb2JlKCkuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9tb3Rvcm9sYS9w
aHktbWFwcGhvbmUtbWRtNjYwMC5jIGIvZHJpdmVycy9waHkvbW90b3JvbGEvcGh5LW1hcHBob25l
LW1kbTY2MDAuYwo+IGluZGV4IGZkMGUwY2QxYzFjZmIuLjU1NmQ5ZWQ3Njg2YmIgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9waHkvbW90b3JvbGEvcGh5LW1hcHBob25lLW1kbTY2MDAuYwo+ICsrKyBi
L2RyaXZlcnMvcGh5L21vdG9yb2xhL3BoeS1tYXBwaG9uZS1tZG02NjAwLmMKPiBAQCAtNjI0LDYg
KzYyNCw5IEBAIHN0YXRpYyBpbnQgcGh5X21kbTY2MDBfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2Rl
dmljZSAqcGRldikKPiAgCQlwaHlfbWRtNjYwMF9kZXZpY2VfcG93ZXJfb2ZmKGRkYXRhKTsKPiAg
CQlwbV9ydW50aW1lX2Rpc2FibGUoZGRhdGEtPmRldik7Cj4gIAkJcG1fcnVudGltZV9kb250X3Vz
ZV9hdXRvc3VzcGVuZChkZGF0YS0+ZGV2KTsKPiArCQljYW5jZWxfZGVsYXllZF93b3JrX3N5bmMo
JmRkYXRhLT5tb2RlbV93YWtlX3dvcmspOwo+ICsJCWNhbmNlbF9kZWxheWVkX3dvcmtfc3luYygm
ZGRhdGEtPmJvb3R1cF93b3JrKTsKPiArCQljYW5jZWxfZGVsYXllZF93b3JrX3N5bmMoJmRkYXRh
LT5zdGF0dXNfd29yayk7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHJ1bnRpbWUgUE0gYmUg
ZGlzYWJsZWQgYW5kIG1vZGVtX3dha2Vfd29yayBhbmQgYm9vdHVwX3dvcmsgYmUKY2FuY2VsbGVk
IGJlZm9yZSBwaHlfbWRtNjYwMF9kZXZpY2VfcG93ZXJfb2ZmKCk/CgpwaHlfbWRtNjYwMF9wcm9i
ZSgpIHNjaGVkdWxlcyBib290dXBfd29yayBhbmQgc2xlZXBzIGZvciA0NTAwIG1zIGJlZm9yZQp3
YWtpbmcgdGhlIG1vZGVtIHZpYSBwbV9ydW50aW1lX2dldF9zeW5jKCkgKHdoaWNoIHNjaGVkdWxl
cyB0aGUKc2VsZi1yZWFybWluZyBtb2RlbV93YWtlX3dvcmsgZXZlcnkgNjAwIG1zKS4gIE1lYW53
aGlsZSwgYm9vdHVwX3dvcmsKc2xlZXBzIGZvciA0MjAwIG1zIGluIHBoeV9tZG02NjAwX2Rldmlj
ZV9wb3dlcl9vbigpIGFuZCB0aGVuIHdhaXRzIG9uCmRkYXRhLT5hY2sgZm9yIHVwIHRvIDgwMDAg
bXMuCgpJZiBkZXZtX3BoeV9jcmVhdGUoKSBvciBkZXZtX29mX3BoeV9wcm92aWRlcl9yZWdpc3Rl
cigpIGZhaWxzLApwaHlfbWRtNjYwMF9kZXZpY2VfcG93ZXJfb2ZmKCkgcnVucyB3aGlsZSBib3Ro
IHdvcmtzIGFyZSBzdGlsbCBhY3RpdmU6CgpDUFUwIChwcm9iZSBlcnJvcikgICAgICAgICAgICAg
ICAga3dvcmtlciAoYm9vdHVwX3dvcmspCnBoeV9tZG02NjAwX2RldmljZV9wb3dlcl9vZmYoKSAg
ICBwaHlfbWRtNjYwMF9kZXZpY2VfcG93ZXJfb24oKQogIGRkYXRhLT5lbmFibGVkID0gZmFsc2U7
CiAgcGh5X21kbTY2MDBfY21kKC4uLlNIVVRET1dOX1JFUSkKICB3YWl0X2Zvcl9jb21wbGV0aW9u
X3RpbWVvdXQoJmRkYXRhLT5hY2ssIC4uLikKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgd2FpdF9mb3JfY29tcGxldGlvbl90aW1lb3V0KCZkZGF0YS0+YWNrLCAuLi4pCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC8qIGNvbnN1bWVzIHNodXRkb3duIGFjayAq
LwogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBkZXZtX3JlcXVlc3RfdGhyZWFk
ZWRfaXJxKC4uLiAibWRtNjYwMC13YWtlIiAuLi4pCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIGRkYXRhLT5ydW5uaW5nID0gdHJ1ZTsKICAvKiB0aW1lcyBvdXQgYWZ0ZXIgNTAw
MCBtcyAqLwogIHBpbmN0cmxfcG1fc2VsZWN0X3NsZWVwX3N0YXRlKCkKCkF0IHRoZSBzYW1lIHRp
bWUsIG1vZGVtX3dha2Vfd29yayBjb250aW51ZXMgdG9nZ2xpbmcgbW9kZV9ncGlvMCB0byB3YWtl
CnRoZSBtb2RlbSB3aGlsZSBpdCBpcyBzaHV0dGluZyBkb3duLgoKW1NldmVyaXR5OiBNZWRpdW1d
CkNhbiBwaHlfbWRtNjYwMF9pcnFfdGhyZWFkKCkgcmUtcXVldWUgc3RhdHVzX3dvcmsgYWZ0ZXIK
Y2FuY2VsX2RlbGF5ZWRfd29ya19zeW5jKCZkZGF0YS0+c3RhdHVzX3dvcmspIHJldHVybnM/CgpU
aGUgc3RhdHVzIEdQSU8gSVJRcyBhcmUgcmVnaXN0ZXJlZCB3aXRoIGRldm1fcmVxdWVzdF90aHJl
YWRlZF9pcnEoKSBpbgpwaHlfbWRtNjYwMF9pbml0X2lycSgpLCBzbyB0aGV5IHJlbWFpbiBhY3Rp
dmUgdW50aWwgZGV2cmVzIHRlYXJkb3duIHJ1bnMKYWZ0ZXIgcGh5X21kbTY2MDBfcHJvYmUoKSBy
ZXR1cm5zOgoKQ1BVMCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIENQVTEgKGlycS9tZG02
NjAwKQpwaHlfbWRtNjYwMF9wcm9iZSgpCiAgY2FuY2VsX2RlbGF5ZWRfd29ya19zeW5jKCZkZGF0
YS0+c3RhdHVzX3dvcmspCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwaHlfbWRt
NjYwMF9pcnFfdGhyZWFkKCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2No
ZWR1bGVfZGVsYXllZF93b3JrKCZkZGF0YS0+c3RhdHVzX3dvcmssIC4uLikKICByZXR1cm4gZXJy
b3I7CmRldnJlc19yZWxlYXNlX2FsbCgpCiAgLyogZnJlZXMgSVJRcyBhbmQgZGRhdGEgKi8KICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBoeV9tZG02NjAwX3N0YXR1cygpCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRkYXRhLT5zdGF0dXNfZ3Bpb3MgIDwtLSB1
c2UtYWZ0ZXItZnJlZQoKVXNpbmcgZGlzYWJsZV9kZWxheWVkX3dvcmtfc3luYygpIChvciBkZXZt
X2RlbGF5ZWRfd29ya19hdXRvY2FuY2VsKCkpCndvdWxkIHByZXZlbnQgc3RhdHVzX3dvcmsgZnJv
bSBiZWluZyByZS1zY2hlZHVsZWQgYmVmb3JlIHRoZSBkZXZtIElSUXMgYXJlCmZyZWVkLgoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTEzMDA1MDg0OC42ODg5MTMtMS1jb25nbnQyNjRAZ21haWwuY29tP3BhcnQ9MQoKLS0gCmxpbnV4
LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
