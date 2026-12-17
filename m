Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12161606A321
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2fVLSv/G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrWUZLmS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bAl/0MtdKi3P6k3NnfmtnzQKZ0CYf3wT8RsglPZ/Wx4=; b=2fVLSv/GP88fL6dv7B57YMdpfd
	alzEXqEEf4TVpoa+EHpI1bqXTlqlVLmiGgWJ6NtSoDUYJm1rsDLmOx3OL4wvP2dvgJKSRS+DlUQKY
	7IYYLkrZy0C4croTFXNJgWNwH5qJ1NLJxn76Zxmq3aeeqXCY1VIl5EhY0mr+hH5X9lKKd5/iK8j3H
	JSk/KV24DuqdIkgcjcxPNCfxq7nQEti+gwcDKYDUCtjnYybEI09gR+AV6wh1lVQ09/gmJATmR5FLd
	Gl8BS7YjTzj7OEpRHeuAjYv/0mmnpDGziAsEPL6KpyorUlgfUWJlSgllShStNPGctJ5sy/S03hGIz
	YQupCs+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5HR-0000000FshA-3P4s;
	Thu, 17 Dec 2026 06:47:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5HQ-0000000Fsh2-1vVg
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:47:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFEB140363;
	Thu, 17 Dec 2026 06:47:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E0D1F01565;
	Thu, 17 Dec 2026 06:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490075;
	bh=J35qMj0gH3zNA5AWxPRlq0Ei+XV+bFMCbwjudFyv9nE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RrWUZLmSzGE9N967EpvjkIbx1K31u+R4gMXd4aXgY1xqc8/V4pS1T2dcicTiu/pqa
	 TyJVRg3lgedeXMEBAQHItIzzbNhMOPCjwrBSXBKjfcLIm0eQEGXnLkG68GsQS64tL9
	 EBL67sg8aJWnnTLmHP+9J8RHKW7/4R+fmV8vmSLIC7P/w0Y82tUGThgE0Wq+9ADFRq
	 74KXqV4+JVw23mFvdzeX1ExVAzL6qJzvovWAUEFh4tQuh1/ET+BzmCPyYbxWZBWE3d
	 frkidZCc9QjowQ2MTIMQpWKQ+6Hie/LatjTy5laK36LrtRHzRcpIe5vkC64yQlkZrE
	 9FvrZZWZdI+XA==
Message-ID: <sashiko-outbox-274624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261217-glymur-phy-v3-v8-1-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-1-404b959b4d03@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:47:55 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tOiBjb21taXQg
bWVzc2FnZSBjbGFpbXMgdG8gYWRkIGV4aXN0aW5nIERQIENPTSB2OAogIGhlYWRlcgotLQoKY29t
bWl0IDhjY2ZhYTJkMDNjYjdmZTQ1ZDQ1ZDJhOGU1OWYyYzFjZWVkYzhjOWMKQXV0aG9yOiBSaXRl
c2ggS3VtYXIgPHJpdGVzaC5rdW1hckBvc3MucXVhbGNvbW0uY29tPgoKPiBwaHk6IHF1YWxjb21t
OiBxbXAtY29tYm86IEFkZCBEUCBDT00gdjggaGVhZGVyIGFuZCBmaXggcmVnaXN0ZXIgbGF5b3V0
Cj4KPiBBZGQgdGhlIG5ldyBEUC1zcGVjaWZpYyBRU0VSREVTIENPTSB2OCBoZWFkZXIgZmlsZSBh
bmQgdXBkYXRlIHRoZQo+IHJlZ2lzdGVyIGxheW91dCB0byB1c2UgRFAtc3BlY2lmaWMgc3RhdHVz
IHJlZ2lzdGVyIG9mZnNldHMgZm9yCj4gQ19SRUFEWV9TVEFUVVMgYW5kIENNTl9TVEFUVVMgcmVn
aXN0ZXJzLgo+Cj4gU2lnbmVkLW9mZi1ieTogUml0ZXNoIEt1bWFyIDxyaXRlc2gua3VtYXJAb3Nz
LnF1YWxjb21tLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBNYWhhZGV2YW4gUCA8bWFoYWRldmFuLnBA
b3NzLnF1YWxjb21tLmNvbT4KPiBBY2tlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5p
dmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KPiBGaXhlczogNWIyODk5MTM5NTli
ICgicGh5OiBxdWFsY29tbTogcW1wLWNvbWJvOiBVcGRhdGUgUU1QIFBIWSB3aXRoIEdseW11ciBz
ZXR0aW5ncyIpCj4gUmV2aWV3ZWQtYnk6IEtvbnJhZCBEeWJjaW8gPGtvbnJhZC5keWJjaW9Ab3Nz
LnF1YWxjb21tLmNvbT4KPiBSZXZpZXdlZC1ieTogQWJlbCBWZXNhIDxhYmVsLnZlc2FAb3NzLnF1
YWxjb21tLmNvbT4KPiBUZXN0ZWQtYnk6IEplZmYgUm9hY2ggPGplZmYucm9hY2gwQGdtYWlsLmNv
bT4gIyBIUCBPbW5pQm9vayBYIDE2IChNYWh1YSkKPiBUZXN0ZWQtYnk6IEx1a2UgTWFja2VuIDxs
dWtlQHBob3JleC5vcmc+Cj4gU2lnbmVkLW9mZi1ieTogTmFiaWdlIEFhbGEgPG5hYmlnZS5hYWxh
QG9zcy5xdWFsY29tbS5jb20+CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoZSBzdWJqZWN0IGFu
ZCBjb21taXQgbWVzc2FnZSBiZSB1cGRhdGVkIHRvIHNheSB0aGF0IHRoaXMgcGF0Y2gKaW5jbHVk
ZXMgdGhlIGV4aXN0aW5nIHBoeS1xY29tLXFtcC1xc2VyZGVzLWRwLWNvbS12OC5oIGhlYWRlciBy
YXRoZXIgdGhhbgphZGRpbmcgYSBuZXcgb25lPwoKVGhlIGhlYWRlciBmaWxlIHdhcyBhbHJlYWR5
IGFkZGVkIGluIGNvbW1pdCAyMTJjZGVkY2FjMTEgKCJwaHk6IHFjb20tcW1wOgpxc2VyZGVzLWNv
bTogQWRkIHY4IERQLXNwZWNpZmljIHFzZXJkZXMgcmVnaXN0ZXIgb2Zmc2V0cyIpLCBhbmQgdGhp
cyBwYXRjaApvbmx5IGFkZHMgdGhlICNpbmNsdWRlIGRpcmVjdGl2ZSBpbiBwaHktcWNvbS1xbXAt
Y29tYm8uYyBhbG9uZ3NpZGUgdGhlCnJlZ2lzdGVyIGxheW91dCB1cGRhdGUuCgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE3LWds
eW11ci1waHktdjMtdjgtMC00MDRiOTU5YjRkMDNAb3NzLnF1YWxjb21tLmNvbT9wYXJ0PTEKCi0t
IApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
