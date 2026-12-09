Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A364606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FyZ3dVUA;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GM3TT1Oy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uJ5Fcvq0fQmgPgVvOPeJANBMmFf3jXdKwilMe+ie/L0=; b=FyZ3dVUAxmqG8EqAjsFS+LbhQG
	DxDCrPY3RhyeOWzfs3SuMN7zPZN+rOWhnrAhi4sHky76hhfuu6i9pvb4hWxCcJCE9HXMr7BjaIuOm
	bnFMw1g7+Z3KAnEKqGyuKQyTLA0wOBp+HlDXamc9CQPUQ32pZkCn/IEffHM7ZwKhuPY0vOlbCHckf
	uaUxoXSo8p7lcWpOO1ATyhHMZMA5FYIKuhuUGmKRUMmXkIckP64t9IRCLbqyyTfkej0kOvxw1M8RP
	AiEae3u1ld9SSxno2m3/QJNkN0D6PloP6GpX3q5TBOX/WGkBfhKUXPp2GPRtXjh47/2LD0emH2jJ9
	NigpTrQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGJg-0000000Bvk8-06vN;
	Wed, 09 Dec 2026 11:58:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGJf-0000000Bvjl-03yU
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:58:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5036A60D03;
	Wed,  9 Dec 2026 11:58:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDBBE1F0092B;
	Wed,  9 Dec 2026 11:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817514;
	bh=1Guygofnp+yiprumRkX9FTLHly9Week3uzB0nKZ5xds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GM3TT1OyInZNPGAItmAsny9dZbmBBPDqUSF1NBX2oc5IPVfn2ladLUHZqq/j4G5Uz
	 JrhsiUTPwIa+jpyQ2iWCKL3V08Q2eyJhX60y8onFwuY8A/GhG6AwtDcmz+P0FqTI+8
	 uw51NRc0DLOiQASLXPblcXZbL0jcmD1GrySQ4k/8z20sHqQ6z+Jg+ZPvDy1atorPTS
	 Wpl60xn1Ddy+fdj0IoFfxYcjkryg9TT5/nwzt8OF7w0hRzlnz8J+13la/FVBB4xPDw
	 HXLlsTxx/WjajqAFG7hbjZOznNptH86RLrCZ81rZaRBDGrqS9Jfap+77wY2bC5DmgH
	 D8MxCtUpev/ng==
Message-ID: <sashiko-outbox-258647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] phy: qcom: qmp-combo: Keep the PHY mode when
 changing the orientation
To: "Abel Vesa" <abel.vesa@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-1-b2df06ac46f1@oss.qualcomm.com>
References: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
 <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-1-b2df06ac46f1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:58:33 +0000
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
bm8gbmV3IGlzc3VlcwppbiB0aGlzIHBhdGNoLCBidXQgbm90aWNlZCAxIHJlbGF0ZWQgcHJlLWV4
aXN0aW5nIGlzc3VlIGl0IGRvZXMgbm90CmludHJvZHVjZToKLSBbSGlnaF0gcGh5OiBxY29tOiBx
bXAtY29tYm86IHN0YWxlIHFtcHBoeV9tb2RlIGluCiAgcW1wX2NvbWJvX3R5cGVjX211eF9zZXQo
KSBbMV0KLS0KCmNvbW1pdCA4ZGFmNzBhNjBmMTk1MDc5MDhkY2I2ZTJkZmMyMDg0NjZmNDFlNTUx
CkF1dGhvcjogQWJlbCBWZXNhIDxhYmVsLnZlc2FAb3NzLnF1YWxjb21tLmNvbT4KCnBoeTogcWNv
bTogcW1wLWNvbWJvOiBLZWVwIHRoZSBQSFkgbW9kZSB3aGVuIGNoYW5naW5nIHRoZSBvcmllbnRh
dGlvbgoKVGhpcyBjb21taXQgdXBkYXRlcyBxbXBfY29tYm9fdHlwZWNfc3dpdGNoX3NldCgpIHRv
IGNhbGwKcW1wX2NvbWJvX3JlY29uZmlndXJlX3BoeSgpIHdpdGggdGhlIGN1cnJlbnQgUEhZIG1v
ZGUgaW5zdGVhZCBvZiBvcGVuLWNvZGluZwp0aGUgcG93ZXItZG93biBhbmQgcG93ZXItdXAgc2Vx
dWVuY2UuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAt
Y29tYm8uYyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCj4gaW5k
ZXggM2FjZjI4YzdkN2IyMS4uOGI0ZGJjNGZmMWRkMSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3Bo
eS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8uYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3F1YWxj
b21tL3BoeS1xY29tLXFtcC1jb21iby5jCgpbIC4uLiBdCgo+IEBAIC01MDk1LDE3ICs1MDk0LDEy
IEBAIHN0YXRpYyBpbnQgcW1wX2NvbWJvX3R5cGVjX3N3aXRjaF9zZXQoc3RydWN0IHR5cGVjX3N3
aXRjaF9kZXYgKnN3LAo+ICAJZ3VhcmQobXV0ZXgpKCZxbXAtPnBoeV9tdXRleCk7Cj4gIAlxbXAt
Pm9yaWVudGF0aW9uID0gb3JpZW50YXRpb247Cj4gIAo+IC0JaWYgKHFtcC0+aW5pdF9jb3VudCkg
ewo+IC0JCWlmIChxbXAtPnVzYl9pbml0X2NvdW50IHx8IHFtcC0+dXNiNF9pbml0X2NvdW50KQo+
IC0JCQlxbXBfY29tYm9fdXNiX3Bvd2VyX29mZihxbXAtPnVzYl9waHkpOwo+IC0JCXFtcF9jb21i
b19jb21fZXhpdChxbXAsIHRydWUpOwo+IC0KPiAtCQlxbXBfY29tYm9fY29tX2luaXQocW1wLCB0
cnVlKTsKPiAtCQlpZiAocW1wLT51c2JfaW5pdF9jb3VudCB8fCBxbXAtPnVzYjRfaW5pdF9jb3Vu
dCkKPiAtCQkJcW1wX2NvbWJvX3VzYl9wb3dlcl9vbihxbXAtPnVzYl9waHkpOwo+IC0JCWlmIChx
bXAtPmRwX2luaXRfY291bnQpCj4gLQkJCWNmZy0+ZHBfYXV4X2luaXQocW1wKTsKPiAtCX0KPiAr
CS8qCj4gKwkgKiBSZXByb2dyYW0gdGhlIFBIWSBpbiBpdHMgY3VycmVudCBtb2RlLCBzbyB0aGF0
IHRoZSBVU0IgUENTIGlzIG5vdAo+ICsJICogYnJvdWdodCB1cCB3aGlsZSBhbGwgdGhlIGxhbmVz
IGFyZSByb3V0ZWQgdG8gRFAuCj4gKwkgKi8KPiArCWlmIChxbXAtPmluaXRfY291bnQpCj4gKwkJ
cW1wX2NvbWJvX3JlY29uZmlndXJlX3BoeShxbXAsIHFtcC0+cW1wcGh5X21vZGUpOwoKW1NldmVy
aXR5OiBIaWdoXQpUaGlzIHByb2JsZW0gd2Fzbid0IGludHJvZHVjZWQgYnkgdGhpcyBwYXRjaCwg
YnV0IGRvZXMKcW1wX2NvbWJvX3R5cGVjX211eF9zZXQoKSBbMV0gbGVhdmUgcW1wLT5xbXBwaHlf
bW9kZSBzdGFsZSB3aGVuCnFtcC0+aW5pdF9jb3VudCBpcyB6ZXJvPwoKVW5saWtlIHFtcF9jb21i
b190eXBlY19zd2l0Y2hfc2V0KCksIHdoaWNoIHVwZGF0ZXMgcW1wLT5vcmllbnRhdGlvbiBiZWZv
cmUKY2hlY2tpbmcgcW1wLT5pbml0X2NvdW50LCBxbXBfY29tYm9fdHlwZWNfbXV4X3NldCgpIHJl
dHVybnMgZWFybHkgYmVmb3JlCmNhbGxpbmcgcW1wX2NvbWJvX3JlY29uZmlndXJlX3BoeSgpOgoK
ZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1wLWNvbWJvLmM6cW1wX2NvbWJvX3R5cGVj
X211eF9zZXQoKSB7CiAgICAuLi4KCS8qIFRoZSBtdXggc3RpbGwgcmVjZWl2ZXMgVHlwZS1DIGV2
ZW50cywgZXZlbiBpZiBhbGwgUEhZcyBhcmUgdW5pbml0aWFsaXplZCAqLwoJaWYgKCFxbXAtPmlu
aXRfY291bnQpCgkJcmV0dXJuIDA7CgoJcmV0dXJuIHFtcF9jb21ib19yZWNvbmZpZ3VyZV9waHko
cW1wLCBuZXdfbW9kZSk7Cn0KCkJlY2F1c2UgY29tbWl0IDg5NTYzYTE1Mjk3MyAoInBoeTogcXVh
bGNvbW06IHFtcC1jb21ibzogQWRkIHByZWxpbWluYXJ5IFVTQjQKc3VwcG9ydCIpIG1vdmVkIHRo
ZSBxbXAtPnFtcHBoeV9tb2RlID0gbmV3X21vZGUgYXNzaWdubWVudCBpbnRvCnFtcF9jb21ib19y
ZWNvbmZpZ3VyZV9waHkoKSwgYW55IFR5cGUtQyBtb2RlIHRyYW5zaXRpb24gdGhhdCBhcnJpdmVz
IGJlZm9yZQppbml0aWFsIHBoeV9pbml0KCkgaXMgZHJvcHBlZC4KClN1YnNlcXVlbnQgcW1wX2Nv
bWJvX3VzYl9pbml0KCkgYW5kIHFtcF9jb21ib19kcF9pbml0KCkgY2FsbHMgdGhlbiBwcm9ncmFt
CnRoZSBoYXJkd2FyZSBmb3IgdGhlIHdyb25nIG1vZGUsIGNhdXNpbmcgUEhZIGluaXRpYWxpemF0
aW9uIHRpbWVvdXRzIHdoZW4KZW50ZXJpbmcgRFAtb25seSBtb2RlIG9yIGxlYXZpbmcgdGhlIFVT
QiBQQ1MgcG93ZXJlZCBvZmYgYWZ0ZXIgZXhpdGluZyBpdC4KClsxXSBodHRwczovL3Nhc2hpa28u
ZGV2LyMvYnVnL2xpbnV4LWNkOGE0ZmZkLTYyZGMtNDJhZi1iMWJiLTU4NzBiYmE4MGUyYQoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTIwOS1waHktcWNvbS1xbXAtY29tYm8tb3JpZW50YXRpb24tbW9kZS13aXRoLWRwLXYxLTAtYjJk
ZjA2YWM0NmYxQG9zcy5xdWFsY29tbS5jb20/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxpbmcg
bGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
