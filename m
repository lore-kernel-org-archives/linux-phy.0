Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17E9606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 25 Dec 2026 14:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nra8beqQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epqlgom4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1/7ZP8gnLK3+yfmxqYfkdk80DKB8GXdhDbQzndFP2rI=; b=Nra8beqQS9vLOcv1mOUn7FZ2yH
	6nxpx5JKsZQSUG51YtXwDSfpL1tOq2d8q4TR2Jlpb1NMq4g+Yepq0VPrRo0xrVfT/z9KiCJHDibYc
	RGlfciYAGNgwuGlm00yTo5//snlksB8KPMUHrymiyrxCed3FkMFJvKL0vmxTv2GYgE1Six919JqyY
	JzuAPQGX+sS6WHJ9OgnTvreCXwtTjZGCnfaFQs+RNZHTm6Qdv1XhxjgWPnDF9pBMWlkc57e53ExhC
	+VNLkj+ymVNshVVmA4fBuOYl7Bhdfjk/B7jg9U0T/4JATydRgFthxzcS5Qk3k0FthOlUFe2nSwW3e
	5fbPL20w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh6In-0000000GRzH-4BEU;
	Fri, 25 Dec 2026 14:29:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh6Il-0000000GRzB-3UcQ
	for linux-phy@lists.infradead.org;
	Fri, 25 Dec 2026 14:29:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 37B3844415;
	Fri, 25 Dec 2026 14:29:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D128F1F000D9;
	Fri, 25 Dec 2026 14:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208987;
	bh=WO9k20GygvHViKsYqvIF8nPQDObuvV3kDa1Do6TT5kQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=epqlgom4rsCkNuKdjd0rQKv0Mo6ghRDEbycbjseN1bqFY5VrOYNk7SuXGZgma/CTQ
	 upaA1LBOugTlWExxjhoSpTE8vLRYIR2PH+vRtysxvZSFNS84yywS9nC/Kt8B15CVya
	 p7joNlFaScCoNf/nuWrhYs+flHrZvfVg6+AjOL6kr0r8KPASxs0LDDZ1IdYZquwrQL
	 UJE+x5+jOGLbr1ykXl9RbS0onnoi8GDWmjWlFlFOf4aHPcfrCCdcyON2726p2Mi4Qd
	 kb2G5qa3Gcir8v1ypdkhFDwYRLkZfqt+kRSaBXFpC0UFYr6lNNGHYKbTGYSlpU0y7Q
	 DsXhpnYZX1DUg==
Message-ID: <sashiko-outbox-288312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] phy: qcom: qmp-combo: reuse
 qmp_combo_reconfigure_phy() in typec_switch_set()
To: "Liviu Nicoara" <lnicoara@thinkoid.org>
Cc: linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261225141507.27527-3-lnicoara@thinkoid.org>
References: <20261225141507.27527-1-lnicoara@thinkoid.org>
 <20261225141507.27527-3-lnicoara@thinkoid.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 14:29:46 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tLXFtcC1jb21i
bzogaW5hY2N1cmF0ZSBGaXhlcyB0cmFpbGVyIHBvaW50cyB0bwogIDg5NjI3NzEzOGMxMwotLQoK
Y29tbWl0IDg4MWJhMzgwOTJjODdkOWZmYmRjNTc3NzQ3NzVhMmVlZTEyYmI3NDYKQXV0aG9yOiBM
aXZpdSBOaWNvYXJhIDxsbmljb2FyYUB0aGlua29pZC5vcmc+Cgo+IHBoeTogcWNvbTogcW1wLWNv
bWJvOiByZXVzZSBxbXBfY29tYm9fcmVjb25maWd1cmVfcGh5KCkgaW4gdHlwZWNfc3dpdGNoX3Nl
dCgpCj4KPiBxbXBfY29tYm9fdHlwZWNfc3dpdGNoX3NldCgpIGR1cGxpY2F0ZXMgdGhlIHRlYXJk
b3duIGFuZCByZS1pbml0IHNlcXVlbmNlCj4gb2YgcW1wX2NvbWJvX3JlY29uZmlndXJlX3BoeSgp
LCBidXQgdW5jb25kaXRpb25hbGx5IGNhbGxzCj4gcW1wX2NvbWJvX3VzYl9wb3dlcl9vbihxbXAt
PnVzYl9waHkpIHdoZW5ldmVyIHVzYl9pbml0X2NvdW50IG9yCj4gdXNiNF9pbml0X2NvdW50IGlz
IG5vbi16ZXJvLCB3aXRob3V0IGNoZWNraW5nIHFtcC0+cW1wcGh5X21vZGUgIT0KPiBRTVBQSFlf
TU9ERV9EUF9PTkxZLgo+Cj4gV2hlbiBhIFR5cGUtQyBjYWJsZSBpcyBmbGlwcGVkIDE4MCBkZWdy
ZWVzIGFmdGVyIGEgNC1sYW5lIERpc3BsYXlQb3J0Cj4gc2Vzc2lvbiwgcW1wX2NvbWJvX3R5cGVj
X3N3aXRjaF9zZXQoKSBydW5zIGJlZm9yZQo+IHFtcF9jb21ib190eXBlY19tdXhfc2V0KCkgd2hp
bGUgcW1wLT5xbXBwaHlfbW9kZSBpcyBzdGlsbAo+IFFNUFBIWV9NT0RFX0RQX09OTFkuIENhbGxp
bmcgcW1wX2NvbWJvX3VzYl9wb3dlcl9vbigpIG9uIGEgRFAtb25seSBQSFkKPiBhbHdheXMgdGlt
ZXMgb3V0IHBvbGxpbmcgUEhZU1RBVFVTICgicGh5IGluaXRpYWxpemF0aW9uIHRpbWVkLW91dCIp
Lgo+Cj4gUmV1c2UgcW1wX2NvbWJvX3JlY29uZmlndXJlX3BoeShxbXAsIHFtcC0+cW1wcGh5X21v
ZGUpIGluCj4gcW1wX2NvbWJvX3R5cGVjX3N3aXRjaF9zZXQoKSBzbyBvcmllbnRhdGlvbiBjaGFu
Z2VzIGZvbGxvdyB0aGUgc2FtZQo+IERQLW9ubHkgYW5kIERQIHBvd2VyLWRvd24gaGFuZGxpbmcg
YXMgbW9kZSBzd2l0Y2hlcy4KPgo+IEZpeGVzOiA4OTYyNzcxMzhjMTMgKCJwaHk6IHFjb206IHFt
cC1jb21ibzogcmVnaXN0ZXIgYSB0eXBlYyBtdXggdG8gY2hhbmdlIHRoZSBRTVBQSFlfTU9ERSIp
Cj4gQXNzaXN0ZWQtYnk6IExMTQo+IFNpZ25lZC1vZmYtYnk6IExpdml1IE5pY29hcmEgPGxuaWNv
YXJhQHRoaW5rb2lkLm9yZz4KCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhlIEZpeGVzIHRhZyBw
b2ludCB0byA4OTU2M2ExNTI5NzMgKCJwaHk6IHF1YWxjb21tOiBxbXAtY29tYm86IEFkZApwcmVs
aW1pbmFyeSBVU0I0IHN1cHBvcnQiKSBpbnN0ZWFkPwoKQ29tbWl0IDg5NjI3NzEzOGMxMyAoInBo
eTogcWNvbTogcW1wLWNvbWJvOiByZWdpc3RlciBhIHR5cGVjIG11eCB0byBjaGFuZ2UKdGhlIFFN
UFBIWV9NT0RFIikgZGVjcmVtZW50ZWQgcW1wLT51c2JfaW5pdF9jb3VudCBvbiBlbnRlcmluZwpR
TVBQSFlfTU9ERV9EUF9PTkxZIGFuZCBwcmVkYXRlcyBxbXBfY29tYm9fcmVjb25maWd1cmVfcGh5
KCkuCgpDb21taXQgODk1NjNhMTUyOTczICgicGh5OiBxdWFsY29tbTogcW1wLWNvbWJvOiBBZGQg
cHJlbGltaW5hcnkgVVNCNApzdXBwb3J0IikgcmVtb3ZlZCB0aGF0IGRlY3JlbWVudCBhbmQgYWRk
ZWQgdGhlIFFNUFBIWV9NT0RFX0RQX09OTFkgZ3VhcmQKb25seSBpbiBxbXBfY29tYm9fcmVjb25m
aWd1cmVfcGh5KCksIGxlYXZpbmcgcW1wX2NvbWJvX3R5cGVjX3N3aXRjaF9zZXQoKQp1bmd1YXJk
ZWQuCgpQb2ludGluZyB0byB0aGUgZWFybGllciBjb21taXQgYWxzbyBzdGVlcnMgc3RhYmxlIGJh
Y2twb3J0cyB0byBrZXJuZWxzCndpdGhvdXQgcW1wX2NvbWJvX3JlY29uZmlndXJlX3BoeSgpLgoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIyNTE0MTUwNy4yNzUyNy0xLWxuaWNvYXJhQHRoaW5rb2lkLm9yZz9wYXJ0PTIKCi0tIAps
aW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBz
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
