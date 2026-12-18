Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D184606A333
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bn61SgSM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkMguRr2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TmUl+Pz8/BgQIT/+VMJ04X3gAn8dN9RzsQuwtxItk9w=; b=bn61SgSMG02QprFQNpP8p5Cjne
	sTJpmKW4oUiCZatpGIqSV9QxetyNNVJICNxPUYlVRDZF6xB5jPebvKjN85QzGrq1i4cjGVVwjiPuN
	ZmDBYp9j/AGBvEyP0iTrMR0S+BGkPBMCStsD2oL/6b5p1By4wydXuBZh8kBh0UGTEQAc4ZbfY68xl
	902OSIZdoL1PXxUyMlaUvIp1J5Qgzdisiydde0kEJ9EioJlrgcwz6FavD353vVE8LSEieq1cZb9GW
	dII6jW24eeWz3qfYLStVLhV7FKQzb3u/SW5Jgr5w4F4LAs1S7BU1dp+ZAFJND/t6WpFQUKiPeBI5j
	oSQX6GVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXMf-00000002S7x-1kQK;
	Fri, 18 Dec 2026 12:47:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXMe-00000002S7A-1ezq
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:47:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D85442EF8;
	Fri, 18 Dec 2026 12:47:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 077271F000D9;
	Fri, 18 Dec 2026 12:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598031;
	bh=lY7Nm5vq8uUfE+a3icni5dFyRTJOVbB8ehCTljtX5sA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VkMguRr2r4iz/SxrtfcKvvcCI+rAXeje27a0RWJ5RuNA0pbRUIcBHroM8sqs5Mkpq
	 NHokC+kZUyZPwzJWqbJVcBWLmS3ql/5TIrlKHrRsqWCOkZjHhCDOmfpBplPSKgtEMj
	 KFHUKbODUX0bZU/fa9+pxplO3HWjZx1kJHulWQSeQ9nENMXYhBHecPTSSokx2eKl8O
	 Zbi+ZoXumi94nxIsy5GMyY0/kHHyZRA97MSzHN4O3d47IG1k/7ExHOfhqwlhE1qPub
	 0v+cOreuszQaM49lSHluQjnC+cMBJ1jszip3JkujeLzQrpJmdboHo2clErtLrXZr29
	 0zCvo+d+AS97Q==
Message-ID: <sashiko-outbox-277658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:47:10 +0000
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGRpc3Bs
YXkvbXNtOiBpbmFjY3VyYXRlIFNNODc1MCBEUFUgaW50ZXJmYWNlIGRlbHRhCiAgaW4gY29tbWl0
IGxvZwotLQoKY29tbWl0IDk1NjhmODdkM2ZiN2JlYTQ1ZWYzYzFhODUxMzcwNzhmZTI3ZDNjMzkK
QXV0aG9yOiBOYWJpZ2UgQWFsYSA8bmFiaWdlLmFhbGFAb3NzLnF1YWxjb21tLmNvbT4KCmR0LWJp
bmRpbmdzOiBkaXNwbGF5L21zbTogcWNvbSxzbTg2NTAtZHB1OiBBZGQgUXVhbGNvbW0gTm9yZCBT
b2MKClRoaXMgY29tbWl0IGFkZHMgdGhlIHFjb20sbm9yZC1kcHUgY29tcGF0aWJsZSBzdHJpbmcg
dG8gdGhlCnFjb20sc204NjUwLWRwdSBEVCBiaW5kaW5nIHNjaGVtYS4KCj4gQWRkIERQVSAodjEy
LjEpIGZvciBRdWFsY29tbSBOb3JkIFNvQyB3aGljaCBoYXMgbm90aWNlYWJsZQo+IGRpZmZlcmVu
Y2VzIGFnYWluc3QgU004NzUwICh2MTIuMCk6Cj4gIC0gQWRkZWQgYWRkaXRpb25hbCBEU1BQIGJs
b2Nrcwo+ICAtIEFkZGVkIElOVEZfNi1JTlRGXzEwIGFuZCByZW1vdmVkIElOVEZfMSxJTlRGXzIg
YW5kIElOVEZfNQoKW1NldmVyaXR5OiBMb3ddCklzIHRoaXMgaW50ZXJmYWNlIGRlbHRhIGFnYWlu
c3QgU004NzUwIGFjY3VyYXRlPwoKc204NzUwX2ludGZbXSBpbiBkcml2ZXJzL2dwdS9kcm0vbXNt
L2Rpc3AvZHB1MS9jYXRhbG9nL2RwdV8xMl8wX3NtODc1MC5oCmRlZmluZXMgb25seSBJTlRGXzAg
dGhyb3VnaCBJTlRGXzMsIHNvIFNNODc1MCBoYXMgbm8gSU5URl81IHRvIHJlbW92ZS4KTGF0ZXIg
aW4gdGhpcyBzZXJpZXMsIGNvbW1pdCAiZHJtL21zbS9kcHU6IEFkZCBzdXBwb3J0IGZvciBEUFUg
MTIuMSBvbgpOb3JkIiBhbHNvIGFkZHMgSU5URl80IGFsb25nc2lkZSBJTlRGXzYtSU5URl8xMCBp
biBub3JkX2ludGZbXS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgtbm9yZC1kcnYtZHQtdjYtMC1lZTQwMjcyYTljODBAb3Nz
LnF1YWxjb21tLmNvbT9wYXJ0PTMKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBo
eUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXBoeQo=
